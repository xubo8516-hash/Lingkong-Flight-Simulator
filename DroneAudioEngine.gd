extends Node
# ============================================================================
# DroneAudioEngine —— Godot 4 封装层（对应 drone-audio-engine.js v1.1.0）
# · 纯 DSP 在 DroneSynthCore.gd（原版核心移植）
# · 坐标映射：Godot y 上 / -z 前 → 核心 x 右 / y 前 / z 上
# · 线程：桌面运行时在独立线程渲染 DSP，主线程只负责推送 AudioStreamGenerator，
#   避免 5 ms/帧 的合成开销拖低模拟器帧率（_ready 在 headless 下不启动线程）。
# ============================================================================

const CoreScript = preload("res://DroneSynthCore.gd")
const MIX_RATE := 24000
const BUFFER_LENGTH := 0.12
const CHUNK := 384
const MAX_QUEUE := 4

var core
var coord_system := "y-up-neg-z-forward"
var volume := 1.0
var _player: AudioStreamPlayer = null
var _playback = null
var _mode := "none"
var _level := 0.0
var _state_name := "off"
var _local_state_name := "off"

# 线程与共享状态
var _thread_running := false
var _use_main_render := false
var _worker: Thread = null
var _mutex := Mutex.new()
var _stop := false
var _out_queue: Array = []
var _pending_cmds: Array = []
var _sh_pose := Vector3.ZERO
var _sh_vel := Vector3.ZERO
var _sh_listener := Vector3(0.0, 0.0, 1.5)
var _sh_yaw := 0.0
var _sh_ground := 0.0
var _sh_telemetry: Dictionary = {}

func _init(p_opts: Dictionary = {}) -> void:
    var core_opts := {
        "harmonics": 18,
        "groundY": 0.0,
        "ambience": false,       # 环境风声沿用 Soundscape 原有 wind/rain/birds，不叠加引擎内置风声
        "startupBeeps": true,
        "autoTakeoff": true,
        "autoLandOnGround": true
    }
    for k in p_opts:
        core_opts[k] = p_opts[k]
    if p_opts.has("volume"):
        volume = clampf(float(p_opts["volume"]), 0.0, 2.0)
    core = CoreScript.new(float(MIX_RATE), core_opts)
    core.on_state_change = Callable(self, "_on_core_state")

func _ready() -> void:
    if DisplayServer.get_name() != "headless":
        init_audio()

func init_audio() -> void:
    if _playback != null:
        return
    var gen := AudioStreamGenerator.new()
    gen.mix_rate = float(MIX_RATE)
    gen.buffer_length = BUFFER_LENGTH
    _player = AudioStreamPlayer.new()
    _player.name = "DroneSynthPlayer"
    _player.stream = gen
    _player.bus = "Motor" if AudioServer.get_bus_index("Motor") >= 0 else "Master"
    _player.volume_linear = clampf(volume, 0.0, 2.0)
    add_child(_player)
    _player.play()
    _playback = _player.get_stream_playback()
    if _playback == null:
        _mode = "none"
        return
    # 先填一小段静音，避免首帧欠载
    var silence := PackedVector2Array()
    silence.resize(1536)
    _playback.push_buffer(silence)
    _stop = false
    _worker = Thread.new()
    var err: int = _worker.start(Callable(self, "_audio_loop"))
    if err == OK:
        _thread_running = true
        _mode = "generator-thread"
    else:
        _worker = null
        _use_main_render = true
        _mode = "generator-main"

func _on_core_state(name: String) -> void:
    # 可能由音频线程调用：只写线程私有变量，共享状态由 _audio_loop 统一发布
    _local_state_name = name
    _state_name = name

func state_name() -> String:
    if _thread_running:
        _mutex.lock()
        var s: String = str(_sh_telemetry.get("state", _local_state_name))
        _mutex.unlock()
        return s
    if core == null:
        return "off"
    return core.ST_NAMES[core.state]

func _map_pos(p: Vector3) -> Vector3:
    return Vector3(p.x, -p.z, p.y)

func _map_vel(v: Vector3) -> Vector3:
    return Vector3(v.x, -v.z, v.y)

func set_listener_godot(position: Vector3, camera_yaw: float) -> void:
    if _thread_running:
        _mutex.lock()
        _sh_listener = position
        _sh_yaw = -camera_yaw
        _mutex.unlock()
        return
    var lp: Vector3 = _map_pos(position)
    core.set_listener(lp.x, lp.y, lp.z, -camera_yaw)

func set_ground_height(h: float) -> void:
    if _thread_running:
        _mutex.lock()
        _sh_ground = h
        _mutex.unlock()
        return
    core.opts["groundY"] = h

func update_drone_godot(position: Vector3, velocity: Vector3, delta: float = 0.016, throttle: float = 1.0) -> void:
    if _thread_running:
        _mutex.lock()
        _sh_pose = position
        _sh_vel = velocity
        _mutex.unlock()
        return
    var p: Vector3 = _map_pos(position)
    var v: Vector3 = _map_vel(velocity)
    core.set_pose(p.x, p.y, p.z, v.x, v.y, v.z, true)

func _send_cmd(cmd: String) -> void:
    if _thread_running:
        _mutex.lock()
        _pending_cmds.append(cmd)
        _mutex.unlock()
    elif core != null:
        core.command(cmd)

func start() -> void:
    _send_cmd("start")

func takeoff() -> void:
    _send_cmd("takeoff")

func land() -> void:
    _send_cmd("land")

func touchdown() -> void:
    _send_cmd("touchdown")

func stop() -> void:
    _send_cmd("stop")

func reset() -> void:
    _send_cmd("reset")

func set_volume(v: float) -> void:
    volume = clampf(v, 0.0, 2.0)
    if _player != null:
        _player.volume_linear = volume

func get_level() -> float:
    if _thread_running:
        _mutex.lock()
        var lv: float = float(_sh_telemetry.get("level", _level))
        _mutex.unlock()
        return lv
    return _level

func _build_telemetry() -> Dictionary:
    var st: String = core.ST_NAMES[core.state]
    var dist: float = core.cur_r
    var pan: float = core.cur_pan
    var dx: float = core.sx - core.lx
    var dy: float = core.sy - core.ly
    var dz: float = core.sz - core.lz
    var r: float = sqrt(dx * dx + dy * dy + dz * dz) + 1e-6
    var vr: float = (dx * core.vx + dy * core.vy + dz * core.vz) / r
    var dop_ratio: float = 1.0 / (1.0 + vr / float(core.opts["speedOfSound"]))
    var doppler_cents: float = 1200.0 * (log(maxf(dop_ratio, 0.01)) / log(2.0))
    var gain: float = pow(13.0 / (dist + 1.0), 1.05)
    var speed: float = sqrt(core.vx * core.vx + core.vy * core.vy + core.vz * core.vz)
    var u: float = (core.ur[0] + core.ur[1] + core.ur[2] + core.ur[3]) * 0.25
    if st == "off" or st == "locked":
        u = 0.0
    elif st == "ready" or st == "landing":
        u = 0.52
    return {
        "state": st,
        "distance": dist,
        "pan": pan,
        "dopplerCents": doppler_cents,
        "gain": gain,
        "gainDb": 20.0 * (log(gain + 1e-9) / log(10.0)),
        "speed": speed,
        "u": u,
        "level": _level,
        "mode": _mode
    }

func get_telemetry() -> Dictionary:
    if _thread_running:
        _mutex.lock()
        var t: Dictionary = _sh_telemetry.duplicate()
        _mutex.unlock()
        return t
    return _build_telemetry()

func _fill_buffer(max_frames: int) -> void:
    if _playback == null:
        return
    var avail: int = _playback.get_frames_available()
    if avail <= 0:
        return
    var n: int = mini(avail, max_frames)
    var frames: PackedVector2Array = core.render(n)
    if frames.size() > 0:
        _playback.push_buffer(frames)
        var ss := 0.0
        for fr in frames:
            ss += fr.x * fr.x + fr.y * fr.y
        _level = sqrt(ss / (float(frames.size()) * 2.0))

# 音频线程主循环：只操作 core 与本对象的共享字段；不访问场景树
func _audio_loop() -> void:
    while true:
        var cmds: Array = []
        var pose := Vector3.ZERO
        var vel := Vector3.ZERO
        var listener := Vector3.ZERO
        var yaw_v := 0.0
        var ground := 0.0
        var full := false
        _mutex.lock()
        if _stop:
            _mutex.unlock()
            break
        full = _out_queue.size() >= MAX_QUEUE
        if not full:
            if not _pending_cmds.is_empty():
                cmds = _pending_cmds
                _pending_cmds = []
            pose = _sh_pose
            vel = _sh_vel
            listener = _sh_listener
            yaw_v = _sh_yaw
            ground = _sh_ground
        _mutex.unlock()
        if full:
            OS.delay_msec(2)
            continue
        for c in cmds:
            core.command(str(c))
        var lp: Vector3 = _map_pos(listener)
        core.set_listener(lp.x, lp.y, lp.z, yaw_v)
        core.opts["groundY"] = ground
        var p: Vector3 = _map_pos(pose)
        var v: Vector3 = _map_vel(vel)
        core.set_pose(p.x, p.y, p.z, v.x, v.y, v.z, true)
        var frames: PackedVector2Array = core.render(CHUNK)
        var ss := 0.0
        for fr in frames:
            ss += fr.x * fr.x + fr.y * fr.y
        _level = sqrt(ss / (float(CHUNK) * 2.0))
        var tel: Dictionary = _build_telemetry()
        tel["mode"] = _mode
        _mutex.lock()
        _out_queue.append(frames)
        _sh_telemetry = tel
        _state_name = tel["state"]
        _mutex.unlock()

func _process(_delta: float) -> void:
    if _playback == null:
        return
    if _use_main_render:
        _fill_buffer(1400)
        return
    if not _thread_running:
        return
    var avail: int = _playback.get_frames_available()
    if avail < CHUNK:
        return
    var to_push: Array = []
    _mutex.lock()
    while not _out_queue.is_empty() and avail >= CHUNK:
        var fr: PackedVector2Array = _out_queue.pop_front()
        to_push.append(fr)
        avail -= CHUNK
    _mutex.unlock()
    for fr in to_push:
        _playback.push_buffer(fr)

func dispose() -> void:
    if _thread_running:
        _mutex.lock()
        _stop = true
        _mutex.unlock()
        if _worker != null:
            _worker.wait_to_finish()
            _worker = null
        _thread_running = false
    elif core != null:
        core.command("stop")
    if _player != null:
        _player.stop()
        _player.queue_free()
        _player = null
    _playback = null
    _mode = "none"
    _use_main_render = false