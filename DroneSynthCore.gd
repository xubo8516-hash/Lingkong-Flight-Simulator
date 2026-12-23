extends RefCounted
# ============================================================================
# DroneSynthCore —— 从 drone-audio-engine.js v1.1.0 移植的纯 DSP 核心
# 坐标约定（核心内部）：x 右 / y 前 / z 上，单位米、米/秒
# 状态机：off → spooling → ready → flight → landing → spinDown → locked
#
# 实时性优化（音色与原版核心一致）：
#   · 旋翼 18 阶谐波 + 桨叶脉冲调制离线烘焙为波表；
#   · 每旋翼 5 层滤波噪声离线烘焙为无缝循环层（A 常数层 + B 脉冲调制层），
#     其幅度/相位/滤波器系数/RNG 序列均来自原版 DroneSynthCore 的同一套公式；
#   · 运行时只做波表查表、亚谐波、包络、混音与可变延迟空间化。
# 烘焙脚本：E:\mfmnq\audit\bake_drone_tables.mjs
# ============================================================================

enum State { OFF, SPOOLING, READY, FLIGHT, LANDING, SPIN_DOWN, LOCKED }
const ST_NAMES := ["off", "spooling", "ready", "flight", "landing", "spinDown", "locked"]

const F_BASE := [172.0, 179.0, 186.0, 194.0]
const ROTOR_OFF := [-0.012, 0.007, -0.004, 0.015]
const SPOOL_OFF := [0.0, 0.035, 0.06, 0.05]
const BEEP_T := [0.05, 0.22, 0.39]
const PHASE_POW := 0.58
const TWO_PI := 6.283185307179586
const TABLES_PATH := "res://Acoustics/drone_engine_tables.bin"
const SUB_PH_Q := [1.9, 2.7, 3.3, 4.1]
const SUB_PH_H := [0.7, 1.7, 2.5, 3.6]

var sr: float
var opts: Dictionary = {}
var state: int = State.OFF
var pending_takeoff := false
var spool_t := 0.0
var spin_t := 0.0
var u_cut := 0.0
var airborne := false
var time := 0.0
var fine_t := 0.0
var spool_start_at := 0.0
var on_state_change: Callable = Callable()

# 烘焙波表
var wave_tables: Array = []      # 4 × PackedFloat32Array（wave_size + 1，含首尾环绕点）
var pulse_tables: Array = []     # 4 × PackedFloat32Array（pulse_size）
var noise_a: Array = []          # 4 × PackedFloat32Array（noise_n）
var noise_b: Array = []          # 4 × PackedFloat32Array（noise_n）
var wash_table: PackedFloat32Array = PackedFloat32Array()
var noise_n := 0
var noise_mask := 0
var noise_idx := 0
var wave_size := 0
var wave_inv := 0.0
var pulse_size := 0
var pulse_mask := 0
var pulse_inv := 0.0

# 振荡/包络状态
var phase := PackedFloat64Array([0.0, 0.0, 0.0, 0.0])
var w := PackedFloat64Array([0.0, 0.0, 0.0, 0.0])
var env := PackedFloat64Array([0.0, 0.0, 0.0, 0.0])
var am_q := PackedFloat64Array([0.85, 0.85, 0.85, 0.85])
var am_h := PackedFloat64Array([0.42, 0.42, 0.42, 0.42])
var jit := PackedFloat64Array([0.0, 0.0, 0.0, 0.0])
var ur := PackedFloat64Array([0.0, 0.0, 0.0, 0.0])
var wash_cur := 0.0
var c_dark := 0.0
var c_img_lp := 0.0

# 环境风声（默认关闭，保留核心能力；项目自身已有 wind/rain/birds 环境声）
var amb_gain := 0.0
var gust_l := 1.0
var gust_r := 1.0

# 空间音频环形缓冲
var ring_len := 1
var w_mask := 0
var ring := PackedFloat32Array()
var w_ptr := 0

# 位姿 / 听者
var lx := 0.0
var ly := 0.0
var lz := 1.5
var yaw := 0.0
var tx := 0.0
var ty := 6.0
var tz := 0.15
var sx := 0.0
var sy := 6.0
var sz := 0.15
var ptx := 0.0
var pty := 6.0
var ptz := 0.15
var ivx := 0.0
var ivy := 0.0
var ivz := 0.0
var has_vel := false
var vx := 0.0
var vy := 0.0
var vz := 0.0
var a_hs := 0.0
var pose_ever_set := false

# 平滑后的空间参数
var c_dl := 0.0
var c_dr := 0.0
var c_dil := 0.0
var c_dir := 0.0
var c_gain_d := 0.0
var c_gain_i := 0.0
var c_gl := 0.7071
var c_gr := 0.7071
var c_abs := 0.0
var n_dl := 0.0
var n_dr := 0.0
var n_dil := 0.0
var n_dir := 0.0
var n_gain_d := 0.0
var n_gain_i := 0.0
var n_gl := 0.7071
var n_gr := 0.7071
var n_abs := 0.0
var dark_d := 0.0
var dark_r := 0.0
var img_dark_l := 0.0
var img_dark_r := 0.0
var out_gain := 0.0
var cur_r := 0.0
var cur_pan := 0.0

func _init(p_sr: float = 48000.0, p_opts: Dictionary = {}) -> void:
    sr = p_sr
    var defaults := {
        "harmonics": 18,
        "groundY": 0.0,
        "refDistance": 13.0,
        "nearField": 1.0,
        "rolloffExp": 1.05,
        "speedOfSound": 343.0,
        "ambience": false,
        "startupBeeps": true,
        "autoTakeoff": true,
        "autoLandOnGround": true,
        "touchHeight": 0.18,
        "liftoffHeight": 0.45,
        "airborneHeight": 0.65,
        "spoolStart": 0.55,
        "spoolDuration": 1.6,
        "cutTau": 0.70,
        "absStart": 6.0,
        "absEnd": 66.0,
        "panLimit": 0.96,
        "itd": 0.00035,
        "outScale": 0.0280,
        "ambLevel": 0.011,
        "beepLevel": 1.0
    }
    for k in defaults:
        opts[k] = defaults[k]
    for k in p_opts:
        if p_opts[k] != null:
            opts[k] = p_opts[k]
    _load_tables()
    var mk_c := func(fc: float) -> float: return exp(-TWO_PI * fc / sr)
    c_dark = mk_c.call(1700.0)
    c_img_lp = mk_c.call(2400.0)

    var need: int = int(ceil(sr * 1.25))
    ring_len = 1
    while ring_len < need:
        ring_len <<= 1
    w_mask = ring_len - 1
    ring.resize(ring_len)
    w_ptr = 0

    var o_ground: float = float(opts["groundY"])
    lx = 0.0
    ly = 0.0
    lz = 1.5
    yaw = 0.0
    tx = 0.0
    ty = 6.0
    tz = o_ground + 0.15
    sx = tx
    sy = ty
    sz = tz
    ptx = tx
    pty = ty
    ptz = tz
    _update_geometry()
    c_dl = n_dl
    c_dr = n_dr
    c_dil = n_dil
    c_dir = n_dir
    c_gain_d = n_gain_d
    c_gain_i = n_gain_i
    c_gl = n_gl
    c_gr = n_gr
    c_abs = n_abs

func _load_tables() -> void:
    var f := FileAccess.open(TABLES_PATH, FileAccess.READ)
    if f == null:
        push_error("DroneSynthCore: 无法打开波表文件 " + TABLES_PATH)
        return
    var magic: String = f.get_buffer(4).get_string_from_ascii()
    var ver: int = f.get_32()
    var table_sr: float = f.get_float()
    noise_n = f.get_32()
    wave_size = f.get_32()
    pulse_size = f.get_32()
    if magic != "DENG" or ver != 2:
        push_error("DroneSynthCore: 波表文件版本不匹配")
        return
    if absf(table_sr - sr) > 1.0:
        push_warning("DroneSynthCore: 波表采样率 %.0f 与运行采样率 %.0f 不一致" % [table_sr, sr])
    noise_mask = noise_n - 1
    wave_inv = float(wave_size) / TWO_PI
    pulse_mask = pulse_size - 1
    pulse_inv = float(pulse_size) / TWO_PI
    wave_tables.clear()
    pulse_tables.clear()
    noise_a.clear()
    noise_b.clear()
    for i in 4:
        var wt: PackedFloat32Array = f.get_buffer(wave_size * 4).to_float32_array()
        wt.append(wt[0])
        wave_tables.append(wt)
        var pt: PackedFloat32Array = f.get_buffer(pulse_size * 4).to_float32_array()
        pulse_tables.append(pt)
        var na: PackedFloat32Array = f.get_buffer(noise_n * 4).to_float32_array()
        noise_a.append(na)
        var nb: PackedFloat32Array = f.get_buffer(noise_n * 4).to_float32_array()
        noise_b.append(nb)
    wash_table = f.get_buffer(noise_n * 4).to_float32_array()
    f.close()

func _set_state(st: int) -> void:
    if state == st:
        return
    state = st
    if on_state_change.is_valid():
        on_state_change.call(ST_NAMES[state])

func set_listener(x: float, y: float, z: float, p_yaw: float) -> void:
    lx = x
    ly = y
    lz = z
    yaw = p_yaw

func set_pose(x: float, y: float, z: float, p_vx: float, p_vy: float, p_vz: float, p_has_vel: bool) -> void:
    if not pose_ever_set:
        sx = x
        sy = y
        sz = z
        tx = x
        ty = y
        tz = z
        ptx = x
        pty = y
        ptz = z
        pose_ever_set = true
        _update_geometry()
        c_dl = n_dl
        c_dr = n_dr
        c_dil = n_dil
        c_dir = n_dir
        c_gain_d = n_gain_d
        c_gain_i = n_gain_i
        c_gl = n_gl
        c_gr = n_gr
        c_abs = n_abs
    tx = x
    ty = y
    tz = z
    if p_has_vel:
        ivx = p_vx
        ivy = p_vy
        ivz = p_vz
        has_vel = true
    else:
        has_vel = false

func command(cmd: String) -> void:
    match cmd:
        "start":
            if state == State.OFF or state == State.LOCKED:
                spool_t = 0.0
                pending_takeoff = false
                airborne = false
                spool_start_at = fine_t
                _set_state(State.SPOOLING)
        "takeoff":
            if state == State.OFF or state == State.LOCKED:
                spool_t = 0.0
                pending_takeoff = true
                airborne = false
                spool_start_at = fine_t
                _set_state(State.SPOOLING)
            elif state == State.SPOOLING:
                pending_takeoff = true
            elif state == State.READY:
                pending_takeoff = false
                _set_state(State.FLIGHT)
            elif state == State.LANDING:
                _set_state(State.FLIGHT)
        "ready":
            if state == State.SPOOLING:
                pending_takeoff = false
        "land":
            if state == State.READY:
                _spin_down()
            elif state == State.FLIGHT:
                _set_state(State.LANDING)
            elif state == State.SPOOLING:
                pending_takeoff = false
        "touchdown":
            if state == State.SPOOLING or state == State.READY or state == State.FLIGHT or state == State.LANDING:
                _spin_down()
        "stop":
            pending_takeoff = false
            _set_state(State.OFF)
        "reset":
            phase.fill(0.0)
            ur.fill(0.0)
            airborne = false
            pending_takeoff = false
            spool_t = 0.0
            spin_t = 0.0
            _set_state(State.OFF)

func _spin_down() -> void:
    var sum := 0.0
    for i in 4:
        sum += ur[i]
    u_cut = maxf(0.25, sum * 0.25)
    spin_t = 0.0
    _set_state(State.SPIN_DOWN)

func _update_geometry() -> void:
    var ground: float = float(opts["groundY"])
    var ref_d: float = float(opts["refDistance"])
    var near: float = float(opts["nearField"])
    var roll: float = float(opts["rolloffExp"])
    var speed_sound: float = float(opts["speedOfSound"])
    var pan_limit: float = float(opts["panLimit"])
    var itd_s: float = float(opts["itd"])
    var abs_start: float = float(opts["absStart"])
    var abs_end: float = float(opts["absEnd"])
    var dx: float = sx - lx
    var dy: float = sy - ly
    var dz: float = sz - lz
    var cy: float = cos(yaw)
    var syy: float = sin(yaw)
    var rx: float = dx * cy - dy * syy
    var ry: float = dx * syy + dy * cy
    var rh2: float = rx * rx + ry * ry
    var r: float = sqrt(rh2 + dz * dz)
    var zi: float = 2.0 * ground - sz
    var ri: float = sqrt(rh2 + (lz - zi) * (lz - zi))
    var gain_d: float = pow(ref_d / (r + near), roll)
    var gain_i: float = -0.52 * pow(ref_d / (ri + near), roll)
    var pan: float = rx / sqrt(rh2 + 2.25)
    var g_l: float = sqrt(0.5 * (1.0 - pan_limit * pan))
    var g_r: float = sqrt(0.5 * (1.0 + pan_limit * pan))
    var absorp: float = (r - abs_start) / (abs_end - abs_start)
    absorp = clampf(absorp, 0.0, 1.0)
    absorp = absorp * absorp * (3.0 - 2.0 * absorp)
    var d_d: float = r / speed_sound * sr
    var d_i: float = ri / speed_sound * sr
    var itd: float = pan * itd_s * sr
    var max_d: float = float(ring_len - 8)
    n_dl = clampf(d_d + itd, 0.5, max_d)
    n_dr = clampf(d_d - itd, 0.5, max_d)
    n_dil = clampf(d_i + itd, 0.5, max_d)
    n_dir = clampf(d_i - itd, 0.5, max_d)
    n_gain_d = gain_d
    n_gain_i = gain_i
    n_gl = g_l
    n_gr = g_r
    n_abs = absorp
    cur_r = r
    cur_pan = pan

func _ctrl(n: int) -> void:
    var dt: float = float(n) / sr
    var o: Dictionary = opts
    time += dt
    var t: float = time
    var ground: float = float(o["groundY"])

    # 位姿平滑（约 30 ms）
    var kp: float = 1.0 - exp(-dt / 0.03)
    sx += (tx - sx) * kp
    sy += (ty - sy) * kp
    sz += (tz - sz) * kp
    var rvx := 0.0
    var rvy := 0.0
    var rvz := 0.0
    if has_vel:
        rvx = ivx
        rvy = ivy
        rvz = ivz
    else:
        rvx = clampf((tx - ptx) / dt, -60.0, 60.0)
        rvy = clampf((ty - pty) / dt, -60.0, 60.0)
        rvz = clampf((tz - ptz) / dt, -60.0, 60.0)
    ptx = tx
    pty = ty
    ptz = tz
    var kv: float = 1.0 - exp(-dt / 0.06)
    var pvx: float = vx
    var pvy: float = vy
    vx += (rvx - vx) * kv
    vy += (rvy - vy) * kv
    vz += (rvz - vz) * kv
    var ax: float = (vx - pvx) / dt
    var ay: float = (vy - pvy) / dt
    var a_raw: float = minf(28.0, sqrt(ax * ax + ay * ay))
    a_hs += (a_raw - a_hs) * (1.0 - exp(-dt / 0.11))

    # 状态机
    var spool_total: float = float(o["spoolStart"]) + float(o["spoolDuration"])
    if state == State.SPOOLING:
        spool_t += dt
        if spool_t >= spool_total:
            if pending_takeoff:
                pending_takeoff = false
                _set_state(State.FLIGHT)
            else:
                _set_state(State.READY)
        elif bool(o["autoTakeoff"]) and sz > ground + float(o["liftoffHeight"]):
            pending_takeoff = true
    elif state == State.READY:
        if bool(o["autoTakeoff"]) and sz > ground + float(o["liftoffHeight"]):
            _set_state(State.FLIGHT)
    elif state == State.FLIGHT:
        if sz > ground + float(o["airborneHeight"]):
            airborne = true
        if bool(o["autoLandOnGround"]) and airborne and sz <= ground + float(o["touchHeight"]):
            _spin_down()
    elif state == State.LANDING:
        if sz <= ground + float(o["touchHeight"]):
            _spin_down()
    elif state == State.SPIN_DOWN:
        spin_t += dt
        if spin_t > 7.0:
            _set_state(State.LOCKED)

    # 油门 / 转速目标
    var v_h: float = sqrt(vx * vx + vy * vy)
    var u_base := 0.0
    if state == State.READY:
        u_base = 0.52
    elif state == State.FLIGHT:
        u_base = 0.52 + 0.011 * vz + 0.022 * a_hs + 0.020 * pow(minf(v_h, 30.0) / 12.0, 1.5)
        u_base = clampf(u_base, 0.34, 0.94)
    elif state == State.LANDING:
        u_base = 0.52 + 0.006 * vz + 0.010 * a_hs
        u_base = clampf(u_base, 0.49, 0.58)
    elif state == State.SPIN_DOWN:
        u_base = u_cut * exp(-spin_t / float(o["cutTau"]))
        if u_base < 0.012:
            u_base = 0.0
            _set_state(State.LOCKED)
    var ku: float = 1.0 - exp(-dt / 0.05)
    var spool_dur: float = float(o["spoolDuration"])
    var spool_start: float = float(o["spoolStart"])
    for i in 4:
        var u_t := 0.0
        if state == State.SPOOLING:
            var sp: float = (spool_t - spool_start - float(SPOOL_OFF[i])) / spool_dur
            sp = clampf(sp, 0.0, 1.0)
            u_t = 0.52 * pow(sp, 1.65) * (1.0 + 0.035 * sin(TWO_PI * (1.2 + 0.23 * float(i)) * t + float(i)))
        else:
            u_t = u_base * (1.0 + float(ROTOR_OFF[i]))
        ur[i] += (u_t - ur[i]) * ku
        if ur[i] < 0.0015 and u_t <= 0.0:
            ur[i] = 0.0

    # 各旋翼发声参数
    var active: bool = state != State.OFF and state != State.LOCKED
    var ge := 1.0
    if active:
        var h: float = sz - ground
        if h > 0.14:
            ge = 1.0 + 0.42 * exp(-maxf(h - 0.15, 0.0) / 0.85)
    for i in 4:
        var u: float = ur[i]
        var u_rel: float = u / 0.52
        if u > 0.004:
            env[i] = pow(u_rel, 1.38) * ge
            jit[i] = 0.5 * sin(TWO_PI * (0.31 + 0.07 * float(i)) * t + float(i) * 1.7)
            var f: float = float(F_BASE[i]) * pow(u_rel, PHASE_POW) * (1.0 + 0.006 * jit[i])
            w[i] = TWO_PI * f / sr
        else:
            env[i] = 0.0
            jit[i] = 0.0
            w[i] = 0.0
        am_q[i] = 0.82 + 0.16 * sin(TWO_PI * 1.9 * t + 0.4 + float(i) * 2.1)
        am_h[i] = 0.42 + 0.10 * sin(TWO_PI * 2.7 * t + 1.3 * float(i))
    var u_mean: float = (ur[0] + ur[1] + ur[2] + ur[3]) * 0.25
    var wash_t := 0.0
    if active and u_mean > 0.004:
        wash_t = 0.20 * pow(u_mean / 0.52, 2.0) * ge \
            * (1.0 + 0.18 * sin(TWO_PI * 0.31 * t)) \
            * (1.0 + 0.25 * minf(v_h, 30.0) / 14.0)
    wash_cur += (wash_t - wash_cur) * (1.0 - exp(-dt / 0.16))

    _update_geometry()

    var amb_t: float = 1.0 if bool(o["ambience"]) and state != State.OFF else 0.0
    amb_gain += (amb_t - amb_gain) * (1.0 - exp(-dt / 0.30))
    gust_l = clampf(0.62 + 0.25 * sin(TWO_PI * 0.07 * t + 0.3) + 0.12 * sin(TWO_PI * 0.22 * t + 1.1), 0.2, 1.4)
    gust_r = clampf(0.62 + 0.25 * sin(TWO_PI * 0.061 * t + 2.1) + 0.12 * sin(TWO_PI * 0.27 * t + 0.4), 0.2, 1.4)

    var out_t: float = 0.0 if state == State.OFF else 1.0
    out_gain += (out_t - out_gain) * (1.0 - exp(-dt / 0.02))

func render(frames: int) -> PackedVector2Array:
    var out := PackedVector2Array()
    out.resize(frames)
    if frames <= 0:
        return out
    # 空闲 / 已锁桨且淡出完成：直接输出静音，避免无意义的延迟线运算
    if (state == State.OFF and out_gain < 0.001) or state == State.LOCKED:
        return out
    var o: Dictionary = opts
    var BLOCK := 32
    var off := 0
    var inv_sr: float = 1.0 / sr
    var out_scale: float = float(o["outScale"])
    var c_dark_l: float = 1.0 - c_dark
    var c_img_l: float = 1.0 - c_img_lp
    var nmask: int = noise_mask
    var ni: int = noise_idx
    var w_size: int = wave_size
    var w_inv: float = wave_inv
    var p_size: int = pulse_size
    var p_inv: float = pulse_inv
    var mtables: Array = wave_tables
    var ptables: Array = pulse_tables
    var na_tables: Array = noise_a
    var nb_tables: Array = noise_b
    var wash_tbl: PackedFloat32Array = wash_table
    while off < frames:
        var n: int = mini(BLOCK, frames - off)
        _ctrl(n)
        var inv: float = 1.0 / float(n)
        var sdl: float = c_dl
        var sdr: float = c_dr
        var sdil: float = c_dil
        var sdir: float = c_dir
        var sgd: float = c_gain_d
        var sgi: float = c_gain_i
        var sgl: float = c_gl
        var sgr: float = c_gr
        var sabs: float = c_abs
        var edl: float = n_dl
        var edr: float = n_dr
        var edil: float = n_dil
        var edir: float = n_dir
        var egd: float = n_gain_d
        var egi: float = n_gain_i
        var egl: float = n_gl
        var egr: float = n_gr
        var eabs: float = n_abs
        var beeps_on: bool = bool(o["startupBeeps"]) and state == State.SPOOLING
        var beep_level: float = float(o["beepLevel"])
        var ring_local: PackedFloat32Array = ring
        var mask: int = w_mask
        var length: int = ring_len
        var ph_local: PackedFloat64Array = phase
        var w_local: PackedFloat64Array = w
        var env_local: PackedFloat64Array = env
        var amq: PackedFloat64Array = am_q
        var amh: PackedFloat64Array = am_h
        var ur_local: PackedFloat64Array = ur
        var wc: float = wash_cur
        var beep_base: float = fine_t
        var sp_at: float = spool_start_at
        var wptr: int = w_ptr
        for j in n:
            var a: float = float(j + 1) * inv
            var dl: float = sdl + (edl - sdl) * a
            var dr: float = sdr + (edr - sdr) * a
            var dil: float = sdil + (edil - sdil) * a
            var dir_: float = sdir + (edir - sdir) * a
            var gain_d: float = sgd + (egd - sgd) * a
            var gain_i: float = sgi + (egi - sgi) * a
            var gl: float = sgl + (egl - sgl) * a
            var gr: float = sgr + (egr - sgr) * a
            var absorp: float = sabs + (eabs - sabs) * a

            # ===== 声源合成（波表 + 烘焙噪声层） =====
            ni = (ni + 1) & nmask
            var src := 0.0
            var i0 := 0
            var fr := 0.0
            for i in 4:
                var e: float = env_local[i]
                if e <= 0.0 and w_local[i] == 0.0 and ur_local[i] == 0.0:
                    continue
                var p: float = ph_local[i]
                var pm: float = fposmod(p, TWO_PI)
                var x: float = pm * w_inv
                i0 = int(x)
                if i0 >= w_size:
                    i0 = w_size - 1
                fr = x - float(i0)
                var mt: PackedFloat32Array = mtables[i]
                var ton: float = mt[i0] * (1.0 - fr) + mt[i0 + 1] * fr
                ton += 0.62 * amq[i] * sin(0.25 * p + float(SUB_PH_Q[i])) \
                    + 0.10 * amh[i] * sin(0.50 * p + float(SUB_PH_H[i]))
                var pidx: int = int(pm * p_inv)
                if pidx > p_size - 1:
                    pidx = 0
                var pt: PackedFloat32Array = ptables[i]
                var pulse_v: float = pt[pidx]
                var na: PackedFloat32Array = na_tables[i]
                var nb: PackedFloat32Array = nb_tables[i]
                src += e * (ton + na[ni] + pulse_v * nb[ni])
                ph_local[i] = p + w_local[i]

            if wc > 0.0001:
                src += wash_tbl[ni] * wc

            # 写环形缓冲
            wptr = (wptr + 1) & mask
            ring_local[wptr] = src

            # 读取直达声与地面镜像（可变延迟 → 自然多普勒）
            var rp_l: float = float(wptr) - dl
            if rp_l < 0.0:
                rp_l += float(length)
            i0 = int(rp_l)
            fr = rp_l - float(i0)
            var tap_dl: float = ring_local[i0 & mask] * (1.0 - fr) + ring_local[(i0 + 1) & mask] * fr

            var rp_r: float = float(wptr) - dr
            if rp_r < 0.0:
                rp_r += float(length)
            i0 = int(rp_r)
            fr = rp_r - float(i0)
            var tap_dr: float = ring_local[i0 & mask] * (1.0 - fr) + ring_local[(i0 + 1) & mask] * fr

            var rp_il: float = float(wptr) - dil
            if rp_il < 0.0:
                rp_il += float(length)
            i0 = int(rp_il)
            fr = rp_il - float(i0)
            var tap_il: float = ring_local[i0 & mask] * (1.0 - fr) + ring_local[(i0 + 1) & mask] * fr

            var rp_ir: float = float(wptr) - dir_
            if rp_ir < 0.0:
                rp_ir += float(length)
            i0 = int(rp_ir)
            fr = rp_ir - float(i0)
            var tap_ir: float = ring_local[i0 & mask] * (1.0 - fr) + ring_local[(i0 + 1) & mask] * fr

            dark_d += c_dark_l * (tap_dl - dark_d)
            var air_dl: float = (1.0 - absorp) * tap_dl + absorp * dark_d
            dark_r += c_dark_l * (tap_dr - dark_r)
            var air_dr: float = (1.0 - absorp) * tap_dr + absorp * dark_r
            img_dark_l += c_img_l * (tap_il - img_dark_l)
            img_dark_r += c_img_l * (tap_ir - img_dark_r)

            var left_v: float = gl * (gain_d * air_dl + gain_i * img_dark_l)
            var right_v: float = gr * (gain_d * air_dr + gain_i * img_dark_r)
            left_v *= out_scale
            right_v *= out_scale

            # 电调上电三连提示音
            if beeps_on:
                var bt: float = beep_base + float(j) * inv_sr - sp_at
                var beep := 0.0
                for b in 3:
                    var d: float = bt - float(BEEP_T[b])
                    if d > 0.0 and d < 0.085:
                        var envb: float = (1.0 - exp(-d / 0.002)) * exp(-d / 0.032)
                        beep += envb * (0.085 * sin(TWO_PI * 2260.0 * d) + 0.026 * sin(TWO_PI * 4520.0 * d))
                var bv: float = beep * 0.55 * beep_level
                left_v += bv
                right_v += bv

            fine_t += inv_sr
            var g_out: float = out_gain
            out[off + j] = Vector2(clampf(left_v * g_out, -0.98, 0.98), clampf(right_v * g_out, -0.98, 0.98))

        c_dl = n_dl
        c_dr = n_dr
        c_dil = n_dil
        c_dir = n_dir
        c_gain_d = n_gain_d
        c_gain_i = n_gain_i
        c_gl = n_gl
        c_gr = n_gr
        c_abs = n_abs
        w_ptr = wptr
        off += n
    noise_idx = ni
    return out