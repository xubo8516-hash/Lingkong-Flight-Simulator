extends Node
# 环境声 + 旋翼声：
# · wind / rain / birds 仍沿用原来的循环 WAV 与环境混音逻辑；
# · 桨叶 / 电机声替换为从 drone-audio-engine.js v1.1.0 原样移植的
#   DroneSynthCore（DroneAudioEngine.gd 封装），不再播放 lift.wav / prop.wav。
const DroneEngine = preload("res://DroneAudioEngine.gd")

var loops = {}
var load_factor = 0.0
var last_speed = 0.0
var filtered_speed = 0.0
var motor = null

func _ready() -> void:
	motor_bus()
	motor = DroneEngine.new({
		"ambience": false,      # 背景风声/雨声/鸟鸣继续由下面的原逻辑负责
		"startupBeeps": true,   # 保留引擎自带的上电三连音
		"harmonics": 18,
		"autoTakeoff": true,
		"autoLandOnGround": true
	})
	add_child(motor)
	for layer_name in ["wind", "rain", "birds"]:
		var path: String = "res://Acoustics/" + str(layer_name) + ".wav.bin"
		if not FileAccess.file_exists(path):
			path = "res://Acoustics/" + str(layer_name) + ".wav"
		var clip = AudioStreamWAV.load_from_file(path)
		if clip == null:
			clip = load("res://Acoustics/" + str(layer_name) + ".wav")
		if clip == null:
			continue
		clip.loop_mode = AudioStreamWAV.LOOP_FORWARD
		clip.loop_end = clip.data.size() / 2 if clip.data.size() > 0 else int(clip.get_length() * clip.mix_rate)
		var player = AudioStreamPlayer.new()
		player.stream = clip
		player.volume_db = -80.0
		add_child(player)
		player.play()
		loops[layer_name] = player

func _exit_tree() -> void:
	if motor != null:
		motor.dispose()

# 电机 / 声学引擎走独立的「Motor」总线：温和低通削掉高频毛刺
func motor_bus() -> void:
	var idx: int = AudioServer.get_bus_index("Motor")
	if idx < 0:
		AudioServer.add_bus()
		idx = AudioServer.bus_count - 1
		AudioServer.set_bus_name(idx, "Motor")
		AudioServer.set_bus_send(idx, "Master")
		var lp := AudioEffectLowPassFilter.new()
		lp.cutoff_hz = 6500.0
		lp.resonance = 0.25
		AudioServer.add_bus_effect(idx, lp)
	else:
		if AudioServer.get_bus_effect_count(idx) == 0:
			var lp2 := AudioEffectLowPassFilter.new()
			lp2.cutoff_hz = 6500.0
			lp2.resonance = 0.25
			AudioServer.add_bus_effect(idx, lp2)

func mix_layer(key: String, level: float, pitch: float, k: float) -> void:
	if not loops.has(key):
		return
	var player: AudioStreamPlayer = loops[key]
	player.pitch_scale = lerpf(player.pitch_scale, clampf(pitch, 0.35, 2.4), k * 0.64)
	var target: float = clampf(level, 0.0, 0.92)
	player.volume_linear = 0.0 if level < 0.00001 and player.volume_linear < 0.0001 else lerpf(player.volume_linear, target, k)

func update(g, dt: float) -> void:
	var k: float = 1.0 - exp(-minf(0.05, dt) * 6.0)
	var master: float = clampf(g.volume * 0.01, 0.0, 1.0)
	var ambient: float = master * g.ambient_level * 0.005
	var moving: bool = g.armed or (g.state == "回放" and g.playing and g.cursor < g.frames.size() - 1)
	filtered_speed = lerpf(filtered_speed, g.velocity.length() if moving else 0.0, k)
	var speed: float = filtered_speed
	var cam_pos: Vector3 = g.cam.global_position if g.cam != null else Vector3.ZERO
	var cam_yaw: float = g.cam.global_rotation.y if g.cam != null else 0.0
	var craft_pos: Vector3 = g.craft.global_position
	if motor == null:
		return
	motor.set_listener_godot(cam_pos, cam_yaw)
	motor.set_ground_height(g.physics.floor_y)
	motor.set_volume(master * clampf(g.motor_level * 0.01, 0.0, 1.0))
	var st: String = motor.state_name()
	if moving:
		if st == "off" or st == "locked" or st == "ready" or st == "landing":
			motor.takeoff()
		motor.update_drone_godot(craft_pos, g.velocity, dt)
	else:
		if st == "spooling":
			motor.stop()
		elif st == "flight" or st == "ready":
			motor.land()
		elif st == "landing" and g.physics.on_ground:
			motor.touchdown()
		motor.update_drone_godot(craft_pos, Vector3.ZERO, dt)
	var wind: float = clampf(g.air.length() / 9.0 + speed * 0.034, 0.0, 1.6)
	mix_layer("wind", ambient * (0.032 + 0.24 * wind), 0.78 + wind * 0.16, k)
	mix_layer("rain", ambient * 0.30 if g.climate == 1 else 0.0, 1.0, k)
	mix_layer("birds", ambient * 0.135 if g.climate == 0 and g.hour > 6 and g.hour < 19 else 0.0, 1.0, k)
