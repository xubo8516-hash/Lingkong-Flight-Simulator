extends RefCounted
# ════════════════════════════════════════════════════════════════════════════
#  Voice.gd  ——  凌空 · 语音提示与文字转语音（TTS）模块
# ────────────────────────────────────────────────────────────────────────────
#  【一、改提示语音的文字】
#    · 游戏内（推荐）：设置 → 声音 → 「编辑提示词文字」，或设置左侧「提示词」页。
#      逐条列出本文件的 PROMPTS，点一条即可修改；保存后立即生效并试听，
#      修改结果保存在 user://voice_prompts.cfg（只记改过的条目），可单项或全部恢复默认。
#    · 留空不播报：编辑器里把某一条清空后保存，这一条就静音（屏幕提示条也不显示）；
#      列表里会标「已留空 · 不播报」，可随时点开重新填写或恢复默认。
#    · 改默认值：本文件里的 PROMPTS 表按流程分组列出了一切会朗读的提示句，每条一行，
#      行尾注释写明「什么时候播这一句」。要改哪一句，直接改它引号里的文字：
#      · 屏幕提示条显示的文字来自这里；
#      · 语音朗读的文字也来自这里（同一个来源，所以文字和语音同步改变）。
#    只改引号里的文字，不要改每行开头的编号（例如 "armed":"..." 的 armed）。
#    文字里的 {name}、{why}、{tip}、{sec}、{hint}、{item} 等是程序自动
#    填入的变量，保留花括号即可；不小心删掉不会报错，只是那一项不显示。
#    什么时候播报、播报的前后顺序由 Exam.gd / Judge.gd 控制，不在此文件里。
#
#  【二、换音色】
#    · 游戏内：设置 → 声音 → 语音音色，点一下立刻切换并试听，自动保存。
#    · 默认音色：改下面的 DEFAULT_TIMBRE（0 起算）。
#    · 增删内置音色：改 TIMBRES 表：
#        name  显示在设置里的音色名称
#        voice 系统音色关键字（本机 Windows 自带 Huihui 女声、Yaoyao 女声、
#              Kangkang 男声；找不到时自动改用其它可用中文音色）
#        pitch 音高，1.0 为原声，范围 0.0 – 2.0
#        rate  语速，1.0 为原速，范围 0.5 – 6.0
#
#  【三、文字转语音接口】
#    Voice.text("编号", {"变量": 值})      取提示句（屏幕和朗读共用）
#    Voice.speak("任意文字", 音色编号, 音量) 用指定音色朗读（音量 0–100）
#    Voice.stop()                           停止朗读
#    Voice.resolve(音色编号)                查看该音色实际用到的系统声音
#    Voice.set_text("编号", "新文字")        游戏内改提示文字并保存（传空字符串＝这一条留空不播报；等于默认值则还原）
#    Voice.reset_text("编号")               恢复该条默认文字
#    Voice.reset_all()                      恢复全部默认文字
#    Voice.is_muted("编号")                 这一条是否被留空（不播报）
#    Voice.SAMPLE                           试听时用来填充 {变量} 的示例值
# ════════════════════════════════════════════════════════════════════════════

# ────────────────────────────────────────────────────────────────────────────
#  内置音色表（三套系统中文声音 × 两种风格，共 6 种）
# ────────────────────────────────────────────────────────────────────────────
const TIMBRES=[
 {"name":"慧慧 · 标准女声","voice":"Huihui","pitch":1.0,"rate":1.06},
 {"name":"慧慧 · 轻柔慢速","voice":"Huihui","pitch":0.93,"rate":0.88},
 {"name":"瑶瑶 · 清亮女声","voice":"Yaoyao","pitch":1.05,"rate":1.06},
 {"name":"瑶瑶 · 轻快播报","voice":"Yaoyao","pitch":1.12,"rate":1.28},
 {"name":"康康 · 沉稳男声","voice":"Kangkang","pitch":0.96,"rate":1.0},
 {"name":"康康 · 低音教练","voice":"Kangkang","pitch":0.82,"rate":1.1},
]
const DEFAULT_TIMBRE=0

# ────────────────────────────────────────────────────────────────────────────
#  提示文字表：按提示流程分组，每行一句，行尾注释＝触发时机
# ────────────────────────────────────────────────────────────────────────────
const PROMPTS={

 # ══ 1. 解锁、起飞、降落、重置 ═════════════════════════════════════════════
 "lock_no_check":"飞行已锁定，请完成五项检查",                      # 五项检查没通过时按解锁
 "armed":"已解锁，请起飞",                                        # 解锁成功
 "takeoff":"已起飞",                                             # 自由飞行离地
 "landed_pull":"已落地，请将油门拉到底保持 3 秒锁桨",              # 落地后还没开始锁桨
 "landed_hold":"保持最低油门，{sec} 秒后锁桨",                    # 锁桨倒计时（{sec}＝剩余秒数）
 "landed_early":"提前着陆，{hint}",                              # 训练中提前触地（{hint}＝上面两条之一）
 "motors_locked":"电机已上锁",                                    # 锁桨完成
 "land_or_reset":"请降落后上锁，或按 R 重置",                     # 空中按 Enter 想重新开始
 "start_exam":"考试开始，请解锁起飞",                             # 进入考试或重新考试
 "start_train":"训练开始，请解锁起飞",                            # 进入单项训练或重新训练

 # ══ 2. 训练 / 考试流程提示（屏幕下方提示条 + 语音）═══════════════════════
 "tip_to_center":"升至一米五，前往中心筒",                        # 进场：还没到中心筒
 "tip_center_climb":"已到达中心筒，调整至一米五",                  # 自旋前在中心筒等高、对正（每 3 秒提醒）
 "tip_center_hold":"已到达中心筒，保持一米五，机头朝北",            # 正飞八字：在中心筒等待出发（每 3 秒提醒）
 "tip_center_hold_reverse":"已到达中心筒，保持一米五，机头朝北，准备后退入圈", # 倒飞八字：在中心筒等待出发（每 3 秒提醒）
 "tip_hover":"保持位置和高度 10 秒",                              # 悬停单项进行中
 "tip_spin":"任选方向自旋一周",                                   # 自旋进行中
 "tip_ready_forward":"机头朝北，向正前方飞，左右起圈均可",          # 正飞八字：已就位，等待入圈
 "tip_ready_reverse":"机头朝北，向后退，左右起圈均可",             # 倒飞八字：已就位，等待入圈（机头朝北，往后退）
 "tip_cross":"通过中心，换圈",                                    # 第一圈完成、正在穿过中心去另一圈
 "tip_left":"左圈  ·  逆时针，机头沿切线",                        # 正飞八字：正在飞左圈
 "tip_right":"右圈  ·  顺时针，机头沿切线",                       # 正飞八字：正在飞右圈
 "tip_left_reverse":"左圈  ·  顺时针，机尾沿切线",                # 倒飞八字：正在飞左圈（机头朝北后退，左圈顺时针）
 "tip_right_reverse":"右圈  ·  逆时针，机尾沿切线",               # 倒飞八字：正在飞右圈（机头朝北后退，右圈逆时针）
 "airborne_to_center":"起飞完成，升至一米五，飞往中心筒",          # 刚离地
 "spin_next":"自旋通过，下一项，{name}，重新对正中心",             # 考试自旋通过（{name}＝下一项名称）
 "hover_begin":"已到达中心筒，请悬停十秒",                        # 悬停开始
 "phase_begin":"已到达中心筒，{name}开始，{tip}",                 # 自旋 / 八字开始（{tip}＝上面某一条提示）

 # ══ 3. 单项练习打杆建议（接近容差边界时提示）════════════════════════════
 "coach_climb":"加油门，上升",                                    # 高度偏低
 "coach_descend":"收油门，下降",                                  # 高度偏高
 "coach_roll_left":"向左打副翼",                                  # 水平偏右，需要向左回
 "coach_roll_right":"向右打副翼",                                 # 水平偏左，需要向右回
 "coach_forward":"加前进",                                        # 水平偏后，需要向前回
 "coach_backward":"向后退",                                       # 水平偏前，需要向后回
 "coach_yaw_left":"向左打方向",                                   # 机头偏右，需要向左转
 "coach_yaw_right":"向右打方向",                                  # 机头偏左，需要向右转
 "coach_slow":"减速，回收俯仰杆",                                 # 正飞速度太快
 "coach_slow_reverse":"减速，向前推杆",                           # 倒飞后退速度太快
 "coach_more_forward":"加前进",                                   # 正飞速度太慢
 "coach_more_backward":"加后退",                                  # 倒飞速度太慢

 # ══ 4. 结果与事故播报 ════════════════════════════════════════════════════
 "finish_exam_pass":"全部项目通过，考试合格",                     # 考试通过
 "finish_exam_fail":"考试未通过，{why}，可重新考试",              # 考试未通过（{why}＝原因）
 "finish_train_pass":"训练项目通过",                             # 单项训练通过
 "finish_train_fail":"训练未通过，{why}",                        # 单项训练未通过（{why}＝原因）
 "crash_reset":"碰撞炸机，请重置",                                # 撞到障碍或桨叶触地

 # ══ 5. 演示与固定翼模式 ══════════════════════════════════════════════════
 "vtol_low":"垂直起飞到五米以上再转换",                           # 高度不够就按 V 转固定翼
 "vtol_fixed":"切换至固定翼巡航",                                 # 切入固定翼
 "vtol_vertical":"切换至垂直飞行",                                # 切回垂直模式
 "demo_check_failed":"演示检查未通过",                            # 五边演示前五项检查没过
 "demo_circuit":"五边起降演示开始",                              # 开始五边演示
 "demo_eight":"水平八字演示开始",                                # 开始八字演示

 # ══ 6. 地面站联动与遥控输入 ══════════════════════════════════════════════
 "link_need_check":"请先通过全部五项检查",                        # F350 未过检查就点地面站联动
 "link_has_instance":"已有飞控连接，请先关闭外部实例",             # 重复启动虚拟飞控
 "link_exited":"仿真退出，请检查端口和运行日志",                   # 外部仿真进程退出（没有其它状态文字时）
 "link_synced":"飞控已同步，请等地面站确认定位融合再起飞",           # 首次收到飞控遥测
 "link_lost":"遥测中断，正在重连",                                # 与飞控的连接断了
 "dispatch_busy":"请先停止当前仿真",                              # 已有虚拟飞控在跑
 "dispatch_missing":"缺少虚拟飞控或内置 Python",                   # 找不到飞控程序
 "dispatch_folder":"无法创建运行目录",                            # 运行目录建立失败
 "dispatch_failed":"启动失败",                                   # 进程没能起来
 "dispatch_starting":"正在启动地面站并连接虚拟飞控",                # 正常开始启动
 "rc_released":"已释放仿真遥控输入",                              # 切走窗口 / 进设置 / 遥测中断时自动释放
 "rc_keyboard":"键盘输入已开启",                                  # 无手柄时启用遥控输入
 "rc_device":"模拟遥控器已接入",                                  # 用手柄启用遥控输入
 "rc_wait":"请先等待本机虚拟飞控同步",                             # 还没连上就点启用遥控输入

 # ══ 7. 固定翼五项检查（Preflight）════════════════════════════════════════
 "check_start":"开始{item}检查",                                  # 点击某一项检查（{item}＝项目名）
 "preflight_idle":"逐项点击，观察动作与读数",                      # 检查面板默认说明
 "preflight_wind_changed":"来风已变，请重新校验",                  # 逆风项通过后风向变了
 "preflight_surface_aileron":"副翼左右差动",                      # 舵面检查第 1 段
 "preflight_surface_elevator":"升降舵同步摆动",                    # 舵面检查第 2 段
 "preflight_surface_rudder":"方向舵差动",                         # 舵面检查第 3 段
 "preflight_motor":"模拟油门   {percent} %",                      # 电机检查（{percent}＝百分比）
 "preflight_airspeed":"动压 {pressure} Pa   空速 {speed} m/s",     # 空速管检查读数
 "preflight_heading":"航向 {heading}°   校验 {percent}%",          # 航向检查读数
 "preflight_calm":"静风，无方向限制",                              # 逆风检查：风速低于 0.25
 "preflight_wind_angle":"迎风夹角 {angle}°   允许 15°",            # 逆风检查读数
 "preflight_item_pass":"{item}通过",                              # 某项检查通过
 "preflight_item_fail":"{item}失败，起飞已锁定",                   # 某项检查失败
 "preflight_not_headwind":"未迎风，请调整机头后复检",               # 逆风项失败
 "preflight_all_pass":"检查全部通过，可以解锁",                    # 五项全过
 "wind_changed":"风向变化，请重新检查",                          # 已解锁后风向变了
 "wind_changed_lock":"风向变化，请锁桨后重新检查",                 # 落地怠速时风向变了

 # ══ 8. 语音设置本身 ══════════════════════════════════════════════════════
 "voice_on":"已开启中文语音提示",                                 # 打开「中文语音」开关
 "timbre_switched":"已切换语音音色：{name}",                      # 点击某个音色（{name}＝音色名）
 "voice_trial":"凌空飞行模拟器，当前音色：{name}。语音提示已就绪。", # 点击「试听」
}

# ────────────────────────────────────────────────────────────────────────────
#  提示词目录（游戏内「提示词」页用）：分组 → [编号, 触发时机]，顺序即显示顺序
#  （改提示文字不需要动这里；只有新增/删除 PROMPTS 条目时才同步调整）
# ────────────────────────────────────────────────────────────────────────────
const GROUPS=[
 {"name":"起降与重置","rows":[
  ["lock_no_check","五项检查没通过时按解锁"],
  ["armed","解锁成功"],
  ["takeoff","自由飞行离地"],
  ["landed_pull","落地后还没开始锁桨"],
  ["landed_hold","锁桨倒计时（{sec}＝剩余秒数）"],
  ["landed_early","训练中提前触地（{hint}＝上面两条之一）"],
  ["motors_locked","锁桨完成"],
  ["land_or_reset","空中按 Enter 想重新开始"],
  ["start_exam","进入考试或重新考试"],
  ["start_train","进入单项训练或重新训练"],
 ]},
 {"name":"流程提示","rows":[
  ["tip_to_center","进场：还没到中心筒"],
  ["tip_center_climb","自旋前在中心筒等高、对正（每 3 秒提醒）"],
  ["tip_center_hold","正飞八字：在中心筒等待出发（每 3 秒提醒）"],
  ["tip_center_hold_reverse","倒飞八字：在中心筒等待出发（每 3 秒提醒）"],
  ["tip_hover","悬停单项进行中"],
  ["tip_spin","自旋进行中"],
  ["tip_ready_forward","正飞八字：已就位，等待入圈"],
  ["tip_ready_reverse","倒飞八字：已就位，等待入圈（机头朝北，往后退）"],
  ["tip_cross","第一圈完成、正在穿过中心去另一圈"],
  ["tip_left","正飞八字：正在飞左圈"],
  ["tip_right","正飞八字：正在飞右圈"],
  ["tip_left_reverse","倒飞八字：正在飞左圈（机头朝北后退，左圈顺时针）"],
  ["tip_right_reverse","倒飞八字：正在飞右圈（机头朝北后退，右圈逆时针）"],
  ["airborne_to_center","刚离地"],
  ["spin_next","考试自旋通过（{name}＝下一项名称）"],
  ["hover_begin","悬停开始"],
  ["phase_begin","自旋 / 八字开始（{tip}＝上面某一条提示）"],
 ]},
 {"name":"打杆建议","rows":[
  ["coach_climb","高度偏低"],
  ["coach_descend","高度偏高"],
  ["coach_roll_left","水平偏右，需要向左回"],
  ["coach_roll_right","水平偏左，需要向右回"],
  ["coach_forward","水平偏后，需要向前回"],
  ["coach_backward","水平偏前，需要向后回"],
  ["coach_yaw_left","机头偏右，需要向左转"],
  ["coach_yaw_right","机头偏左，需要向右转"],
  ["coach_slow","正飞速度太快"],
  ["coach_slow_reverse","倒飞后退速度太快"],
  ["coach_more_forward","正飞速度太慢"],
  ["coach_more_backward","倒飞速度太慢"],
 ]},
 {"name":"结果播报","rows":[
  ["finish_exam_pass","考试通过"],
  ["finish_exam_fail","考试未通过（{why}＝原因）"],
  ["finish_train_pass","单项训练通过"],
  ["finish_train_fail","单项训练未通过（{why}＝原因）"],
  ["crash_reset","撞到障碍或桨叶触地"],
 ]},
 {"name":"演示与固定翼","rows":[
  ["vtol_low","高度不够就按 V 转固定翼"],
  ["vtol_fixed","切入固定翼"],
  ["vtol_vertical","切回垂直模式"],
  ["demo_check_failed","五边演示前五项检查没过"],
  ["demo_circuit","开始五边演示"],
  ["demo_eight","开始八字演示"],
 ]},
 {"name":"联动与遥控","rows":[
  ["link_need_check","F350 未过检查就点地面站联动"],
  ["link_has_instance","重复启动虚拟飞控"],
  ["link_exited","外部仿真进程退出（没有其它状态文字时）"],
  ["link_synced","首次收到飞控遥测"],
  ["link_lost","与飞控的连接断了"],
  ["dispatch_busy","已有虚拟飞控在跑"],
  ["dispatch_missing","找不到飞控程序"],
  ["dispatch_folder","运行目录建立失败"],
  ["dispatch_failed","进程没能起来"],
  ["dispatch_starting","正常开始启动"],
  ["rc_released","切走窗口 / 进设置 / 遥测中断时自动释放"],
  ["rc_keyboard","无手柄时启用遥控输入"],
  ["rc_device","用手柄启用遥控输入"],
  ["rc_wait","还没连上就点启用遥控输入"],
 ]},
 {"name":"五项检查","rows":[
  ["check_start","点击某一项检查（{item}＝项目名）"],
  ["preflight_idle","检查面板默认说明"],
  ["preflight_wind_changed","逆风项通过后风向变了"],
  ["preflight_surface_aileron","舵面检查第 1 段"],
  ["preflight_surface_elevator","舵面检查第 2 段"],
  ["preflight_surface_rudder","舵面检查第 3 段"],
  ["preflight_motor","电机检查（{percent}＝百分比）"],
  ["preflight_airspeed","空速管检查读数"],
  ["preflight_heading","航向检查读数"],
  ["preflight_calm","逆风检查：风速低于 0.25"],
  ["preflight_wind_angle","逆风检查读数"],
  ["preflight_item_pass","某项检查通过"],
  ["preflight_item_fail","某项检查失败"],
  ["preflight_not_headwind","逆风项失败"],
  ["preflight_all_pass","五项全过"],
  ["wind_changed","已解锁后风向变了"],
  ["wind_changed_lock","落地怠速时风向变了"],
 ]},
 {"name":"语音设置","rows":[
  ["voice_on","打开「中文语音」开关"],
  ["timbre_switched","点击某个音色（{name}＝音色名）"],
  ["voice_trial","点击「试听」"],
 ]},
]

static var scanned=false
static var voices=[]

# 读取系统可用中文音色（只读一次；refresh() 可重新扫描）
static func scan():
 if scanned:return
 scanned=true
 voices.clear()
 if DisplayServer.get_name()=="headless":return
 for v in DisplayServer.tts_get_voices():
  if String(v.get("language","")).begins_with("zh"):voices.append(v)

static func refresh():
 scanned=false
 scan()

static func count():
 scan()
 return voices.size()

static func available():
 return count()>0

static func timbre_name(index):
 return String(TIMBRES[posmod(index,TIMBRES.size())].name)

# 音色 → 实际系统声音（按关键字匹配；没有对应声音时回落到第一个中文音色）
static func resolve(index):
 scan()
 var entry=TIMBRES[posmod(index,TIMBRES.size())]
 var token=String(entry.voice).to_lower()
 var found={}
 var matched=false
 for v in voices:
  if String(v.get("name","")).to_lower().contains(token) or String(v.get("id","")).to_lower().contains(token):
   found=v
   matched=true
   break
 if not matched and not voices.is_empty():found=voices[0]
 return {"id":String(found.get("id","")),"voice":String(found.get("name","")),"pitch":float(entry.pitch),"rate":float(entry.rate),"name":String(entry.name),"matched":matched}

# 用指定音色朗读一句话（音色编号、音量 0–100）
static func speak(message,index=0,level=50):
 if String(message)=="" or level<=0:return false
 scan()
 if voices.is_empty():return false
 var v=resolve(index)
 if v.id=="":return false
 DisplayServer.tts_speak(String(message),v.id,clampi(int(level),0,100),float(v.pitch),float(v.rate),0,true)
 return true

static func stop():
 if DisplayServer.get_name()=="headless":return
 DisplayServer.tts_stop()

# ────────────────────────────────────────────────────────────────────────────
#  自定义提示文字（游戏内编辑后保存在 user://voice_prompts.cfg，默认值仍是 PROMPTS）
# ────────────────────────────────────────────────────────────────────────────
const OVERRIDE_PATH="user://voice_prompts.cfg"
const SAMPLE={"name":"倒飞八字","why":"未在规定时间内完成","tip":"机头朝北，向后退，左右起圈均可","sec":"3","hint":"请将油门拉到底保持 3 秒锁桨","item":"电机","percent":"60","pressure":"12.0","speed":"0.0","heading":"000","angle":"8"}
static var loaded=false
static var overrides={}

static func load_overrides():
 if loaded:return
 loaded=true
 overrides.clear()
 var cfg=ConfigFile.new()
 if cfg.load(OVERRIDE_PATH)!=OK:return
 for key in PROMPTS:
  if cfg.has_section_key("prompts",key):
   # 空字符串＝用户把这一条留空（不播报），必须保留，不能当成没改
   var raw=String(cfg.get_value("prompts",key,"")).strip_edges()
   if raw=="" or raw!=String(PROMPTS[key]):overrides[key]=raw

static func save_overrides():
 var cfg=ConfigFile.new()
 for key in overrides:cfg.set_value("prompts",key,overrides[key])
 cfg.save(OVERRIDE_PATH)

static func default_text(key):
 return String(PROMPTS.get(key,key))

static func is_custom(key):
 load_overrides()
 return overrides.has(key)

# 留空（空字符串覆盖）＝这一条不播报：不显示提示条，也不朗读
static func is_muted(key):
 load_overrides()
 return overrides.has(key) and String(overrides[key])==""

# 修改一条提示文字：留空（value 为空白）＝这一条不播报，保存为空字符串覆盖；
# 等于默认值时自动去掉覆盖。key 不存在时返回 false。
static func set_text(key,value,persist=true):
 load_overrides()
 if not PROMPTS.has(key):return false
 var raw=String(value).strip_edges()
 if raw==String(PROMPTS[key]):overrides.erase(key)
 else:overrides[key]=raw
 if persist:save_overrides()
 return true

static func reset_text(key,persist=true):
 load_overrides()
 if not PROMPTS.has(key):return
 overrides.erase(key)
 if persist:save_overrides()

static func reset_all():
 load_overrides()
 overrides.clear()
 save_overrides()

# 某条提示的触发时机说明（来自 GROUPS 表，供游戏内编辑页显示）
static func note(key):
 for g in GROUPS:
  for row in g.rows:
   if row[0]==key:return String(row[1])
 return ""

# 把 {变量} 替换成实际值（不用格式化符号，改文字时不担心 % 写错）
static func fill(template,values={}):
 var s=String(template)
 for key in values:
  s=s.replace("{"+str(key)+"}",str(values[key]))
 # 某个变量被留空（例如 {hint}、{tip}）时，去掉句尾多出来的逗号顿号
 s=s.strip_edges()
 while s.length()>0 and s.substr(s.length()-1,1) in ["，",",","、","；",";"]:
  s=s.substr(0,s.length()-1).strip_edges()
 return s

static func text(key,values={}):
 load_overrides()
 var raw=overrides.get(key,PROMPTS.get(key,key))
 var s=String(raw)
 if s=="":return ""
 if values.is_empty():return s
 return fill(s,values)

# 八字 / 自旋 / 悬停的提示条文字（屏幕下方 + 语音共用）
# step 为 Judge.Step 的枚举名：INIT / ALTITUDE / CENTER_ENTRY / TAIL / READY /
# ROTATE / LOOP1 / CROSS / LOOP2 / HOLD / END
static func tip(reverse,phase,step,moving,side,next):
 if phase==0:
  if step=="TAIL":
   if next==2:return text("tip_center_climb")
   return text("tip_center_hold_reverse" if reverse else "tip_center_hold")
  return text("tip_to_center")
 if phase==1:return text("tip_hover")
 if phase==2:return text("tip_spin")
 if not moving:return text("tip_ready_reverse" if reverse else "tip_ready_forward")
 if step=="CROSS":return text("tip_cross")
 if side<0:return text("tip_left_reverse" if reverse else "tip_left")
 return text("tip_right_reverse" if reverse else "tip_right")