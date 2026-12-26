extends Node3D
var craft=Node3D.new()
var cam:Camera3D
var hud=Control.new()
var trail=MeshInstance3D.new()
var rotors=[]
var state="准备"
var menu=""
var frames=[]
var velocity=Vector3.ZERO
var yaw=0.0
var rate=0.0
var clock=0.
var practice=preload("res://TrainingTime.gd").new()
var progress=0
var errors=[0.,0.,0.,0.]
var sums=[0.,0.,0.,0.]
var bad=[false,false,false,false]
var scores=[]
var total=0
var reason=""
var cursor=0.
var playing=true
var speed=1.
var view=0
var angle=0.
var zoom=28.
var gps=true
var response=1
var sticks=[0.,0.,0.,0.]
var axes=[0,1,2,3]
var signs=[1,-1,1,-1]
var centers=[0.,0.,0.,0.]
var mode=0
var device=0
var wind=0
var direction=0
var random_dir=false
var hour=14
var dark=false
var motor_level=70
var ambient_level=50
var white_logo
var volume=40
var sound=AudioStreamPlayer.new()
var ambience=preload("res://Soundscape.gd").new()
var cfg=ConfigFile.new()
const PREFS=["axes","signs","centers","mode","wind","direction","random_dir","hour","volume","gps","view","response","custom","voice","climate","dark","motor_level","ambient_level","timbre"]
const LABELS=["高度","水平","航向","速度"]
const MODES=["美国手","日本手","中国手"]
var buttons=[]
var font=SystemFont.new()
func palette():
 INK=Color("0d1c2be6") if dark else Color("f3f8fcdf")
 TEXT=Color("edf6ff") if dark else Color("122c42")
 CYAN=Color("adc3d8") if dark else Color("405f79")
 GREEN=Color("5ee4cf") if dark else Color("006c73")
 RED=Color("ff8680") if dark else Color("b42028")
 BTN_NORMAL=Color("1c3249f7") if dark else Color("ffffffef")
 BTN_HOVER=Color("2c4a68") if dark else Color("d9ecff")
 BTN_ON=Color("146ac4")
 BTN_ON_HOVER=Color("0b579f")
 BOX_BORDER=Color("daeaff22")
 BOX_BORDER_LIGHT=Color("688caa35")
 BOX_SHADOW=Color("081e341a")
 if dark and not white_logo:
  var mark=preload("res://Wordmark.png").get_image()
  if mark.is_compressed():mark.decompress()
  mark.resize(480,144,Image.INTERPOLATE_LANCZOS)
  mark.convert(Image.FORMAT_RGBA8)
  for y in mark.get_height():
   for x in mark.get_width():
    var a=clampf((1.-mark.get_pixel(x,y).r)*1.33,0.,1.)
    mark.set_pixel(x,y,Color(1.,1.,1.,a))
  white_logo=ImageTexture.create_from_image(mark)
var rear_lights=[]
var rear_blue=null
func bind_tail(model):
 for child in model.get_children():
  if not child is MeshInstance3D:continue
  var source=child.material_override
  if source is StandardMaterial3D and source.resource_name.begins_with("后向 LED"):
   var led=source.duplicate()
   child.material_override=led
   rear_lights.append(led)
 update_tail()
func attitude_active():
 if task==12 or external:return live and mirror.flight_mode==2
 if state=="回放" and not frames.is_empty():
  var row=frames[clampi(int(cursor),0,frames.size()-1)]
  if row.size()>12:return row[12]
 return not gps and not demo and task in [1,2,3,4,5,6,7,8,9]
func update_tail():
 var blue=attitude_active()
 if rear_blue==blue:return
 rear_blue=blue
 for led in rear_lights:
  led.albedo_color=Color("0c32ff") if blue else Color("03ff12")
  led.emission=Color("0317ff") if blue else Color("02ff09")
func tune_render():
 # 渲染开销优化（只调运行参数，不改动任何模型 / 场景文件）：
 # · 方向光阴影改为单张 4096 正交图，覆盖飞机周围 60 m：阴影通道从两遍降到一遍，
 #   近处（起降、悬停）的阴影精度与原两分区方案相当，远处本来也看不清投影。
 # · 保留 2× MSAA 与 1080p 原生分辨率，不对 3D 画面降采样。
 if DisplayServer.get_name()=="headless":return
 var viewport=get_viewport()
 if viewport:viewport.msaa_3d=Viewport.MSAA_2X
 var sun=get_node_or_null("Sun")
 if sun is DirectionalLight3D:
  sun.directional_shadow_mode=DirectionalLight3D.SHADOW_ORTHOGONAL
  sun.directional_shadow_max_distance=42.0
 # 42 m 已经覆盖起降/悬停/穿场时能看清的投影范围（38 m 起自动淡出），
  # 阴影图从 4096 降到 2048 仍保持每米约 49 像素，但每帧少采样一半阴影纹素。
 RenderingServer.directional_shadow_atlas_set_size(2048,true)
func _ready():
 if DisplayServer.get_name()!="headless":
  DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
  Engine.max_fps=0
  var icon_tex=load("res://Icon.png")
  if icon_tex!=null:DisplayServer.set_icon(icon_tex)
  tune_render()
 if DisplayServer.get_name()!="headless" and not "--preview" in OS.get_cmdline_user_args() and not "--pv" in OS.get_cmdline_user_args():
  practice.open(ProjectSettings.globalize_path("res://").path_join("../Records").simplify_path())
 font.font_names=["Microsoft YaHei UI","Microsoft YaHei","SimHei"]
 if cfg.load("user://trainer.cfg")==OK:
  for key in PREFS:set(key,cfg.get_value("input","flight_rules_v2" if key=="custom" else key,get(key)))
  if not cfg.has_section_key("input","flight_rules_v2"):
   var old_rules=cfg.get_value("input","kanyun_custom",[])
   for i in [0,1,2,4,5,8,10,11,12,13]:
    if i<old_rules.size():custom[i]=old_rules[i]
 while custom.size()<DEFAULTS.size():custom.append(DEFAULTS[custom.size()])
 custom[10]=maxf(.1,custom[10])
 custom[11]=maxf(custom[10]+.1,custom[11])
 palette()
 add_child(craft)
 craft.physics_interpolation_mode=Node.PHYSICS_INTERPOLATION_MODE_ON
 rig()
 links[1].v2=true
 var model=preload("res://TrainerBody.scn").instantiate()
 craft.add_child(model)
 bind_tail(model)
 model.position.y=-0.32
 model.rotation.y=PI
 rotors=model.find_children("*旋翼轴*","Node3D",true,false)
 print("Rotor count ",rotors.size()," devices ",Input.get_connected_joypads())
 cam=$View
 cam.physics_interpolation_mode=Node.PHYSICS_INTERPOLATION_MODE_OFF
 cam.current=true
 add_child(trail)
 corridor()
 var mat=StandardMaterial3D.new()
 mat.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
 mat.vertex_color_use_as_albedo=true
 mat.cull_mode=BaseMaterial3D.CULL_DISABLED
 trail.material_override=mat
 var layer=CanvasLayer.new()
 add_child(layer)
 layer.add_child(hud)
 hud.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 hud.draw.connect(paint)
 prompt_input.visible=false
 prompt_input.max_length=200
 prompt_input.add_theme_font_override("font",font)
 prompt_input.add_theme_font_size_override("font_size",22)
 prompt_input.text_submitted.connect(save_prompt_text)
 prompt_input.placeholder_text="留空则不播报（不显示、不朗读）"
 prompt_input.text_changed.connect(prompt_text_changed)
 hud.add_child(prompt_input)
 add_child(sound)
 add_child(ambience)
 var wav=AudioStreamWAV.new()
 wav.mix_rate=48000
 wav.format=AudioStreamWAV.FORMAT_16_BITS
 var bytes=PackedByteArray()
 bytes.resize(11520)
 for i in 5760:bytes.encode_s16(i*2,roundi(5400*sin(TAU*660.*i/48000.)*pow(sin(PI*i/5760.),2)))
 wav.data=bytes
 sound.stream=wav
 init_extra()
 reset()
 if "--test" in OS.get_cmdline_user_args():test()
 if "--preview" in OS.get_cmdline_user_args():preview()
const Flight=preload("res://Flight.gd")
const Judge=preload("res://Judge.gd")
const Voice=preload("res://Voice.gd")
const Link=preload("res://Telemetry.gd")
const TASKS=["主页","悬停训练","自旋训练","八字训练","视距内考试","超视距考试","教员考试","自定义考试","倒飞八字","自由飞行","垂起固定翼","人物漫游","地面站联动"]
const VIEWS=["围栏窗口","跟随视角","俯视全场","机载视角"]
var task=0
var physics=Flight.new()
var judge=Judge.new()
var links=[Link.new(),Link.new()]
var ports=[14550,14551]
var arm_hold=0.
const LOCK_SECONDS=3.
const LOW_THROTTLE=-.90
var landed_idle=false
var lock_hold=0.
var released=false
var rpm=0.
var wind_time=0.
var air=Vector3.ZERO
var wind_angle=0.
var sock=Node3D.new()
var cloth=Node3D.new()
var look=Vector3.ZERO
var prev_view=-1
var last_cam_yaw=0.
var phase=0
var armed=false
var lab
const WIND_SPEED=[0.,2.,5.,9.]
var samples=0
var peak_errors=[0.,0.,0.,0.]
const Airframe=preload("res://Plane.gd")
const Mirror=preload("res://NativeView.gd")
var dispatch=preload("res://Dispatch.gd").new()
var check=preload("res://Preflight.gd").new()
var field=preload("res://Field.gd").new()
var impact=preload("res://Impact.gd").new()
var crashed=false
var pilot=preload("res://Pilot.gd").new()
var chart=preload("res://Chart.gd").new()
var climate=0
var warnings=[false,false,false,false]
var cooldown=0.

var external=false

var live=false
func _exit_tree():
 practice.flush()
 dispatch.close()
func begin_link(kind):
 if demo:return
 if kind=="wing" and not check.ready(air,craft.rotation.y):
  prompt(Voice.text("link_need_check"))
  return
 if armed or dispatch.pid>0 or crashed:return
 if task==12 and live:
  prompt(Voice.text("link_has_instance"))
  return
 for l in links:
  if l.enabled:l.toggle(l.port)
 mirror=Mirror.new()
 if kind=="wing":dispatch.training=false
 var msg=dispatch.start(kind,-rad_to_deg(wind_angle),WIND_SPEED[wind],-rad_to_deg(craft.rotation.y))
 external=dispatch.pid>0
 live=false
 prompt(msg)
func fpv():
 return not crashed and view==3 and task>0 and task!=11 and state!="回放"
func coach(i):
 var local=judge.correction.rotated(Vector3.UP,-craft.rotation.y)
 if i==0:return Voice.text("coach_climb" if local.y>0 else "coach_descend")
 if i==1:
  if absf(local.x)>=absf(local.z):return Voice.text("coach_roll_left" if local.x<0 else "coach_roll_right")
  return Voice.text("coach_forward" if local.z<0 else "coach_backward")
 if i==2:return Voice.text("coach_yaw_left" if judge.yaw_delta>0 else "coach_yaw_right")
 if Vector2(velocity.x,velocity.z).length()>judge.max_speed-.3:return Voice.text("coach_slow_reverse" if judge.reverse else "coach_slow")
 return Voice.text("coach_more_backward" if judge.reverse else "coach_more_forward")
func speech_guard(dt):
 cooldown=maxf(0.,cooldown-dt)
 if judge.exam() or demo or not phase in [1,2,3] or state!="飞行" or judge.done!="":return
 for i in [0,2,1,3]:
  if i>=2 and phase!=3:continue
  if i==1 and phase==2 and not judge.spin_locked:continue
  var left=judge.limit(i)-judge.errors[i]
  if i==3:
   if not judge.moving:continue
   var speed_now=Vector2(velocity.x,velocity.z).length()
   left=minf(judge.max_speed-speed_now,speed_now-judge.min_speed)
  var edge=[.2,.3,5.,.22][i]
  if left>edge*1.5:warnings[i]=false
  if left<=edge and not warnings[i] and cooldown<=0:
   warnings[i]=true
   cooldown=1.65
   prompt(coach(i))
   break
var plane=Airframe.new()
var mirror=Mirror.new()
var fixed
var drone
var voice=true
var timbre=0
var notice=""
var until=0.
# Preserve old indices during settings migration. Slots 7 and 9 are unused.
const DEFAULTS=[1.,2.,30.,1.,5.,30.,1.,0.,0.,0.,.3,3.,180.,2.]
var custom=DEFAULTS.duplicate()
const FIELDS=["高度容差  m","水平容差  m","航向容差  °","角速度检查","自旋最短  s","自旋最长  s","回拉检查","","八字方向","","最低速度  m/s","最高速度  m/s","八字限时  s","灵敏度  0–5"]

var multi=[]
func init_extra():
 drone=craft.get_child(0)
 multi=rotors
 fixed=preload("res://White.glb").instantiate()
 craft.add_child(fixed)
 fixed.rotation.y=PI
 var bottom=INF
 for piece in fixed.find_children("*","MeshInstance3D",true,false):
  var bb=(craft.global_transform.affine_inverse()*piece.global_transform)*piece.get_aabb()
  bottom=minf(bottom,bb.position.y)
 fixed.position.y=-.35-bottom
 print("F350 base ",bottom)
 plane.bind(fixed)
 add_child(field)
 field.setup($Map,fixed)
 for body in $Map.find_children("*","StaticBody3D",true,false):body.collision_layer=0
 add_child(impact)
 pilot.world=impact
 add_child(pilot)
 pilot.hide()
 if DisplayServer.get_name()!="headless":chart.build(self)
 if DisplayServer.get_name()!="headless":
  Voice.scan()
  timbre=posmod(int(timbre),Voice.TIMBRES.size())
  print("Chinese TTS ",Voice.count()," voices, timbre ",Voice.timbre_name(timbre))
 get_viewport().size_changed.connect(layout_ui)
 layout_ui()
func layout_ui():
 var size=get_viewport().get_visible_rect().size
 var k=minf(size.x/1600.,size.y/900.)
 hud.scale=Vector2.ONE*k
 hud.position=(size-Vector2(1600,900)*k)*.5
func prompt(message):
 message=String(message)
 if message=="":return
 notice=message
 until=4.
 ui_dirty=true
 if voice and volume>0 and not "--preview" in OS.get_cmdline_user_args():Voice.speak(message,timbre,volume)
func mode_change():
 if demo:return
 if not armed or craft.position.y-Airframe.BASE.y<5 and not plane.cruise:
  prompt(Voice.text("vtol_low"))
  return
 plane.cruise=not plane.cruise
 prompt(Voice.text("vtol_fixed" if plane.cruise else "vtol_vertical"))
func origin():
 return Airframe.BASE if task==10 else Judge.BASE
func restart_vehicle():
 dispatch.close()
 external=false
 live=false
 check.clear()
 warnings.fill(false)
 cooldown=0
 pilot.visible=task==11 and not pilot.first
 if chart.is_inside_tree():chart.hide()
 craft.visible=task!=11
 fixed.visible=task==10
 drone.visible=task!=10
 rotors=[] if task==10 else multi
 if task==10:
  plane.motor_thrust=[]
  plane.cruise=false
  plane.blend=0.
  plane.speed=0.
  plane.throttle=.68
  plane.roll=0.
  plane.pitch=0.
  craft.position=Airframe.BASE
  yaw=-PI*.5
  craft.rotation.y=yaw
  physics.yaw=yaw
  plane.animate(0,Vector4.ZERO,0)

 mirror.tcp.disconnect_from_host()
 if task==12:mirror=Mirror.new()
 for l in links:l.set_vehicle(task==10,[30.,120.,10.])
 notice=""
 until=0.
 Voice.stop()
func switch_extra():
 if task==11:pilot.first=not pilot.first
 elif external:reset()
 elif task==12:
  var new_port=5763 if mirror.port==5762 else 5762
  mirror.tcp.disconnect_from_host()
  mirror=Mirror.new()
  mirror.port=new_port
  armed=false
  live=false
 elif armed and not physics.on_ground:
  prompt(Voice.text("land_or_reset"))
 elif landed_idle:prompt(landing_hint())
 elif armed:reset()
 else:arm()
func native_step(dt):
 if not dispatch.tick():
  live=false
  mirror.tcp.disconnect_from_host()
  external=false
  armed=false
  prompt(dispatch.info.get("text",Voice.text("link_exited")))

  return
 mirror.poll()
 if Time.get_ticks_msec()-mirror.last<2800:
  var goal=mirror.target(dt,origin())
  var manual=dispatch.rc_active and task==12
  var f=1.-exp(-dt*(29. if manual else 11.))
  if mirror.started:
   craft.position=craft.position.lerp(goal,f)
   craft.quaternion=craft.quaternion.slerp(Quaternion.from_euler(mirror.rot).normalized(),1.-exp(-dt*56.) if manual else f)
   velocity=velocity.lerp(mirror.vel,f)
   rate=lerpf(rate,mirror.rate,f)
  armed=mirror.armed
  physics.on_ground=not mirror.airborne
  if not live:craft.reset_physics_interpolation()
  if armed:clock+=dt
  if task==10:
   plane.speed=Vector2(velocity.x,velocity.z).length()
   plane.blend=move_toward(plane.blend,float(armed and (mirror.wing or plane.speed>14.)),dt*.45)
   plane.animate(dt,Vector4.ZERO,rpm)
  if not live:prompt(Voice.text("link_synced"))
  live=true
 elif live:
  prompt(Voice.text("link_lost"))
  live=false
  armed=false
  velocity=Vector3.ZERO
func free_step(dt,raw):
 if task==10:plane.tick(craft,physics,raw,air,dt)
 else:physics.step(craft,raw,gps,air,dt)
 velocity=physics.velocity
 yaw=physics.yaw
 rate=physics.rate
 if not physics.on_ground:
  clock+=dt
  if not judge.started:
   judge.started=true
   prompt(Voice.text("takeoff"))
 elif judge.started:
  judge.started=false
 if task==10:plane.animate(dt,raw,rpm)
func landing_hint():
 if lock_hold<=0.:return Voice.text("landed_pull")
 return Voice.text("landed_hold",{"sec":"%.1f"%(ceilf((LOCK_SECONDS-lock_hold)*10.)*.1)})
func landing_step(was_air,dt):
 if not armed or not physics.on_ground:
  landed_idle=false
  lock_hold=0.
  return
 if was_air:
  landed_idle=true
  lock_hold=0.
  if not demo:prompt(Voice.text("landed_early",{"hint":landing_hint()}) if task<9 else landing_hint())
  return
 if not landed_idle:return
 if not demo and DisplayServer.get_name()!="headless" and not get_window().has_focus():
  lock_hold=0.
  return
 lock_hold=lock_hold+dt if channels().y<=LOW_THROTTLE else 0.
 if lock_hold<LOCK_SECONDS-.000001:return
 landed_idle=false
 lock_hold=0.
 armed=false
 rpm=0.
 if task==10:
  plane.animate(0.,Vector4.ZERO,0.)
  check.clear()
 if demo:
  demo.finished=true
  demo.caption="五边飞行完成  ·  已落地锁桨"
  state="演示完成"
 elif task<9:
  finish(judge.done)
 else:
  state="准备"
  prompt(Voice.text("motors_locked"))
func rig():
 var mouth=$Map.find_child("MouthRim",true,false)
 var group=mouth.get_parent()
 add_child(sock)
 sock.position=Vector3(17.8,5.467,-36.5)
 sock.add_child(cloth)
 cloth.position=Vector3(-.62,0,0)
 for n in group.get_children():
  var label=str(n.name)
  if label.begins_with("Boom") or label.begins_with("Swivel"):n.reparent(sock)
  elif label in ["Windsock","MouthRim","TailRim"] or label.begins_with("Bridle"):n.reparent(cloth)
func weather(dt):
 wind_time+=dt
 var wanted=-direction*PI/4.
 if random_dir and wind>0:wanted+=sin(wind_time*.24)*1.8+sin(wind_time*.51)*.5
 wind_angle=lerp_angle(wind_angle,wanted,1-exp(-dt*2)) if wind else wanted
 air=Vector3.BACK.rotated(Vector3.UP,wind_angle)*WIND_SPEED[wind]*(1+.08*sin(wind_time*1.34))
 sock.rotation.y=PI/2+wind_angle
 cloth.rotation.z=lerpf(cloth.rotation.z,[1.27,.64,.24,.015][wind]+.018*wind*sin(wind_time*3.8),1-exp(-dt*3)) if wind else 1.27
func select_task(n):
 task=n
 if n==11:
  pilot.reset_motion()
  capture_walk(true)
 else:capture_walk(false)
 view=1 if n in [10,11,12] else 0
 if task==10:random_dir=false
 reset()

func arm():
 if crashed:return
 if state!="准备" or not task or external or task>=11:return
 if task==10 and not check.ready(air,craft.rotation.y):
  if arm_hold<.88:prompt(Voice.text("lock_no_check"))
  return
 armed=true
 state="飞行"
 prompt(Voice.text("armed"))
 released=false
 beep()
var demo
func demonstrate(wing,first=1.):
 select_task(10 if wing else 3)
 demo=preload("res://Demo.gd").new()
 demo.first=first
 air=Vector3.ZERO
 cloth.rotation.z=1.27
 view=1 if wing else 2
 if wing:
  air=Vector3.ZERO
  for k in 5:
   check.begin(k,craft.rotation.y)
   for i in 250:check.step(craft,plane,air,.02)
  if not check.ready(air,craft.rotation.y):
   demo=null
   prompt(Voice.text("demo_check_failed"))
   return
 arm()
 released=true
 prompt(Voice.text("demo_circuit" if wing else "demo_eight"))
func reset():
 practice.reset()
 var attempt=judge.attempt+1 if judge.task==task and judge.started and judge.done!="完成" else 1
 demo=null
 crashed=false
 impact.burst.hide()
 impact.timer=0.
 state="准备"
 menu=""
 close_prompt_editor()
 quit_armed=false
 frames=[]
 progress=0
 clock=0.
 sums=[0.,0.,0.,0.]
 bad=[false,false,false,false]
 reason=""
 craft.position=Judge.BASE
 velocity=Vector3.ZERO
 yaw=0.
 rate=0.
 craft.rotation=Vector3.ZERO
 trail.mesh=null
 physics=Flight.new()
 judge=Judge.new()
 tail_prompt=0
 judge.configure(task,custom,attempt)
 armed=false
 landed_idle=false
 lock_hold=0.
 arm_hold=0.
 phase=0
 rpm=0.
 prev_view=-1
 errors=[0.,0.,0.,0.]
 samples=0
 peak_errors=[0.,0.,0.,0.]
 wind_angle=-direction*PI/4.
 weather(0.)
 cloth.rotation.z=[1.27,.64,.24,.015][wind]
 sock.reset_physics_interpolation()
 restart_vehicle()
 craft.reset_physics_interpolation()
 if task>0 and task<=8:prompt(Voice.text("start_exam" if judge.exam() else "start_train"))
 ui_dirty=true
func unlock(dt):
 var inner=sticks[0]>.78 and sticks[1]<-.78 and sticks[2]<-.78 and sticks[3]<-.78
 arm_hold=arm_hold+dt if inner else 0.
 if arm_hold>=.85 and arm_hold-dt<.85:arm()
func channels():
 var a=[[0,1,2,3],[0,3,2,1],[2,3,0,1]][mode]
 return Vector4(sticks[a[0]],sticks[a[1]],sticks[a[2]],sticks[a[3]])
func fly(dt):
 var raw=channels()
 if not released:
  if raw.length()<.28 or (absf(raw.x)<.2 and absf(raw.z)<.2 and absf(raw.w)<.2 and raw.y<.1):released=true
  return
 physics.profile=response
 if task>=9:
  free_step(dt,raw)
  return
 physics.step(craft,raw,gps,air,dt)
 velocity=physics.velocity
 yaw=physics.yaw
 rate=physics.rate
 assess(dt)
var tail_prompt=0
func assess(dt):
 if physics.on_ground and not judge.started:return
 clock+=dt
 if not judge.started and not physics.on_ground:prompt(Voice.text("airborne_to_center"))
 var before=judge.phase
 var previous=judge.step
 var flag=judge.tick(craft.position,yaw,velocity,rate,physics.on_ground,physics.touchdown_speed,dt)
 if judge.done=="" and before!=judge.phase:
  beep()
  if judge.phase==0:prompt(Voice.text("spin_next",{"name":judge.title(judge.next)}))
  elif judge.phase==1:prompt(Voice.text("hover_begin"))
  else:prompt(Voice.text("phase_begin",{"name":judge.title(judge.phase),"tip":judge.tip()}))
  cooldown=2.
  warnings.fill(false)
 elif judge.done=="" and previous!=judge.step and judge.step in [Judge.Step.CROSS,Judge.Step.LOOP2]:prompt(judge.tip())
 elif not demo and judge.step in [Judge.Step.TAIL,Judge.Step.ALTITUDE] and judge.last_ms-tail_prompt>=1000*judge.cfg.hover_reminder_interval_s:
  prompt(judge.tip())
  tail_prompt=judge.last_ms
 else:speech_guard(dt)
 phase=judge.phase
 progress=judge.percent()
 errors=judge.errors
 bad=judge.bad
 if before in [1,2,3] and previous!=Judge.Step.END:
  samples+=1
  for i in 4:
   sums[i]+=errors[i]
   peak_errors[i]=maxf(peak_errors[i],errors[i])
 if flag and judge.code in ["20103","20104","20107","20202","20203","20204","20205","20206","20208"]:
  for k in range(1,mini(judge.window,frames.size()+1)):
   if frames[-k][8]!=phase or not judge.bad.has(true):break
   frames[-k][4]=true
 frames.append([craft.transform,velocity,rate,errors,flag,progress,clock,sticks.duplicate(),phase,wind_angle,cloth.rotation.z,judge.spin_locked,attitude_active()])
 if judge.done!="":
  if demo and judge.done=="完成" and demo.t<demo.ENTRY_TIME+8.*TAU:return
  if physics.on_ground and judge.done=="提前着陆":state="着陆"
  else:finish(judge.done)
 elif craft.position.y>18 or craft.position.distance_to(Judge.CENTER)>22:finish("离场")
 elif clock>=900:finish("训练时长上限")
func beep():
 if volume>0:
  sound.volume_db=linear_to_db(volume/100.)
  sound.play()
var sm6=preload("res://UAVLab/RcCalibration.gd").new()
func axis(i):
 if pads.is_empty():return 0.
 return Input.get_joy_axis(pads[device%pads.size()],axes[i])
var calibration_text=""
var calibration_samples=[]
var calibration_id=-1
var calibration_time=0.
func start_calibration():
 calibration_samples.clear()
 calibration_time=0.
 var ids=Input.get_connected_joypads()
 if ids.is_empty():
  calibration_id=-1
  calibration_text="请先连接遥控器，键盘可预览杆量"
  return
 if axes.duplicate().size()!=4 or axes.any(func(a):return axes.count(a)>1):
  calibration_text="通道重复，请先选择四个不同的轴"
  calibration_id=-1
  return
 calibration_id=ids[device%ids.size()]
 calibration_text="采集中，请保持双杆居中"
func sample_calibration(dt):
 if calibration_id<0:return
 var ids=Input.get_connected_joypads()
 if menu!="遥控" or ids.is_empty() or ids[device%ids.size()]!=calibration_id:
  calibration_text="已取消校准"
  calibration_id=-1
  return
 calibration_time+=dt
 calibration_samples.append(Vector4(axis(0),axis(1),axis(2),axis(3)))
 if calibration_time<.8:return
 calibration_id=-1
 var avg=Vector4.ZERO
 for s in calibration_samples:avg+=s
 avg/=calibration_samples.size()
 for s in calibration_samples:
  if (s-avg).length()>.07:
   calibration_text="摇杆未稳定，请回中后重试"
   return
 for i in 4:
  if absf(avg[i])>.6:
   calibration_text="偏离中位过大，请检查油门和通道映射"
   return
 for i in 4:centers[i]=avg[i]
 calibration_text="校准完成，四轴中位已保存"
 cfg.set_value("input","centers",centers)
 cfg.set_value("input","axes",axes)
 cfg.save("user://trainer.cfg")
func controls():
 var keys=[[KEY_A,KEY_D],[KEY_S,KEY_W],[KEY_LEFT,KEY_RIGHT],[KEY_DOWN,KEY_UP]]
 for i in 4:
  var v=(axis(i)-centers[i])*signs[i] if not pads.is_empty() else 0.
  if not sm6.profile.is_empty() and not sm6.raw.is_empty():v=sm6.read(i,mode)
  var key=int(Input.is_key_pressed(keys[i][1]))-int(Input.is_key_pressed(keys[i][0]))
  var scale=.53 if Input.is_key_pressed(KEY_SHIFT) else 1.
  sticks[i]=clampf(sign(v)*maxf(abs(v)-.06,0)/.94+scale*key,-1,1)
func finish(why):
 practice.flush()
 if frames.is_empty():
  reset()
  return
 armed=false
 state="成绩"
 ui_dirty=true
 judge.interrupt(why)
 reason=why
 if judge.exam():prompt(Voice.text("finish_exam_pass") if why=="完成" else Voice.text("finish_exam_fail",{"why":why}))
 else:prompt(Voice.text("finish_train_pass") if why=="完成" else Voice.text("finish_train_fail",{"why":why}))
 scores=[]
 for i in 4:scores.append("超限" if bad[i] else "正常")
 total=judge.total_score()
 beep()
func replay():
 corridor()
 state="回放"
 cursor=0
 playing=true
 if frames.size()<2:return
 var mesh=ImmediateMesh.new()
 mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
 for i in range(1,frames.size()):
  var p=frames[i-1][0].origin
  var q=frames[i][0].origin
  mesh.surface_set_color(Color("ff533c") if frames[i][4] else Color("8affcf"))
  for v in [Vector3.UP,(q-p).cross(Vector3.UP).normalized()]:
   var w=v*.038
   for point in [p-w,p+w,q+w,p-w,q+w,q-w]:mesh.surface_add_vertex(point)
 mesh.surface_end()
 trail.mesh=mesh
func crash():
 practice.flush()
 if crashed:return
 crashed=true
 ui_dirty=true
 impact.blast(craft.position)
 if external:
  dispatch.close()
  external=false
 if task<9 and not frames.is_empty():
  finish("碰撞炸机")
 else:state="炸机"
 velocity=Vector3.ZERO
 armed=false
 rpm=0
 prompt(Voice.text("crash_reset"))
func unsafe_contact(before,remote,was_air,was_wing):
 var wing=task==10
 var pose=craft.transform
 # Body, wing, rotor and obstacle strikes keep priority. Grounded flight
 # dynamics level the model, so also test the last airborne orientation.
 if impact.contact(before,pose,wing):return true
 if not was_air:return false
 var clearance=.35 if wing else .32
 var surface=impact.ground(pose.origin) if remote else physics.floor_y-clearance
 var touches=pose.origin.y<=surface+clearance+.001
 if not physics.on_ground and not touches:return false
 if was_wing:return true
 if impact.contact(before,Transform3D(before.basis,pose.origin),wing):return true
 if remote and touches:
  craft.position.y=surface+clearance
  physics.on_ground=true
 return false
func _physics_process(dt):
 pad_poll-=dt
 if pad_poll<=0.:
  pad_poll=.5
  pads=Input.get_connected_joypads()
 if sm6.step>=0 and menu!="遥控":sm6.action("smexit")
 sm6.poll(-1 if pads.is_empty() else pads[device%pads.size()],dt)
 if sm6.step>=0 or menu=="遥控":ui_dirty=true
 if crashed and state!="回放":return
 var before=craft.transform
 var was_air=not physics.on_ground
 var was_wing=task==10 and (mirror.wing if external else (plane.cruise or plane.blend>.001))
 var was_live=live
 var was_armed=armed
 if armed and not external and task!=12:
  var surface=impact.ground(craft.position)
  physics.floor_y=surface+(.35 if task==10 else .32)

 if lab:
  if lab.mode==6:
   controls()
   lab.station_ui.tuning.pilot=channels() if get_window().has_focus() and not get_viewport().gui_get_focus_owner() is LineEdit else Vector4.ZERO
  return
 if state!="回放" and not demo:controls()
 sample_calibration(dt)
 if external:
  if dispatch.rc_active:
   var pads=Input.get_connected_joypads()
   var current=-1 if pads.is_empty() else pads[device%pads.size()]
   if menu!="" or not live or not get_window().has_focus() or current!=dispatch.rc_id or Time.get_ticks_msec()-mirror.last>500:
    dispatch.release()
    prompt(Voice.text("rc_released"))
   else:dispatch.rc_send(channels())
  native_step(dt)
  if not external:return
 elif menu!="" or not task:
  practice.flush()
  lock_hold=0.
  return
 elif task==11:
  pilot.tick(dt)
  return
 elif demo and state!="回放":
  if not demo.finished:
   if task==10:demo.circuit(self,dt)
   else:demo.eight(self,dt)
 elif task==12:native_step(dt)
 else:
  if task==10 and physics.on_ground and not landed_idle:
   var msg=check.step(craft,plane,air,dt)
   if msg!="":prompt(msg)
   if armed and not check.ready(air,craft.rotation.y):
    armed=false
    state="准备"
    prompt(Voice.text("wind_changed"))
  if state=="准备":unlock(dt)
  if state=="飞行":
   if landed_idle and task==10 and channels().y>.08 and not check.ready(air,craft.rotation.y):
    lock_hold=0.
    if until<=0:prompt(Voice.text("wind_changed_lock"))
    plane.animate(dt,Vector4.ZERO,rpm)
   else:fly(dt)
 var remote=external or task==12
 var active=(was_live and live and mirror.started) if remote else (was_armed or armed)
 if state!="回放" and not crashed and active and task!=11:
  if unsafe_contact(before,remote,was_air,was_wing):
   crash()
   return
  if not remote:landing_step(was_air,dt)
 practice.tick(self,dt)
 if state=="回放":
  if playing:cursor=minf(cursor+speed,frames.size()-1)
  var f=frames[int(cursor)]
  craft.transform=f[0]
  velocity=f[1]
  rate=f[2]
  errors=f[3]
  progress=f[5]
  clock=f[6]
  sticks=f[7]
  phase=f[8]
  sock.rotation.y=PI/2+f[9]
  cloth.rotation.z=f[10]
 var lift_rpm=clampf(82.+velocity.y*5.5+minf(velocity.length(),9.)*1.2+absf(rate)*4.,60.,114.)
 if task==10:lift_rpm=lerpf(lift_rpm,54.+plane.throttle*46.,plane.blend)
 if not armed and state!="回放":lift_rpm=0.
 elif physics.on_ground and state!="回放":lift_rpm=22.
 rpm=lerpf(rpm,lift_rpm,1.-exp(-dt*5.))
 if state!="成绩" and (state!="回放" or playing and cursor<frames.size()-1):
  for i in rotors.size():rotors[i].rotate_object_local(Vector3.UP,dt*rpm*(1 if i%2 else -1))
func camera(dt):
 craft.visible=task!=11 and not fpv() and (not crashed or state=="回放")
 if task==11:
  pilot.frame(cam)
  return
 if fpv():
  cam.global_transform=craft.get_global_transform_interpolated()*Transform3D(Basis.IDENTITY,Vector3(0,.14,-1.05 if task==10 else -.55))
  cam.fov=82
  prev_view=-1
  return
 var v=3 if task==0 else 2 if state=="回放" else 1 if crashed else view
 var pose=craft.get_global_transform_interpolated()
 var p=pose.origin
 var desired=p
 var eye=Vector3(460,1.75,8) if task==10 else Vector3(0,1.68,-6.06)
 if v==0:
  if task in [9,12,10]:
   if p.distance_to(eye)<.45:desired.y+=.7
  else:
   desired.y=clampf(p.y+.14,.55,6.5)
   desired.z=minf(-8.5,p.z)
 elif v==1:
  last_cam_yaw=lerp_angle(last_cam_yaw,pose.basis.get_euler().y,1. if prev_view!=v else 1-exp(-dt*(20. if dispatch.rc_active else 10.)))
  eye=p+Vector3.BACK.rotated(Vector3.UP,last_cam_yaw)*5+Vector3.UP*2.1
  if task!=10 and p.z< -6.6 and p.y<5:
   eye.z=lerpf(minf(-6.76,eye.z),eye.z,smoothstep(2.2,5.,p.y))
  if task==10:
   eye=p+Vector3.BACK.rotated(Vector3.UP,last_cam_yaw)*(4.5+plane.blend*1.55)+Vector3.UP*(1.42+plane.blend*.4)
   if not armed and not external:
    eye=p+Vector3(1.35,1.83,3.5).rotated(Vector3.UP,last_cam_yaw)
    desired+=Vector3.LEFT.rotated(Vector3.UP,last_cam_yaw)*.32
   desired+=Vector3.FORWARD.rotated(Vector3.UP,last_cam_yaw)*plane.blend*1.85
  eye.y+=1.5*(1.-smoothstep(0.,2.5,Vector2(eye.x-p.x,eye.z-p.z).length()))
 elif v==2:
  desired=p if task>=9 else Vector3(0,1,-16.5)
  eye=desired+Vector3(0,.78,.72).rotated(Vector3.UP,angle)*zoom
 else:
  eye=Vector3(2.8,1.22,-8.55)
  desired=Vector3(-.53,.52,-9.26)
 var blend=1. if prev_view!=v else 1-exp(-dt*(20. if dispatch.rc_active else 7.))
 prev_view=v
 cam.fov=[40,59,49,43][v]
 if task==10 and v==0:cam.fov=clampf(rad_to_deg(2*atan(3.15/maxf(2,p.distance_to(eye)))),8.,50.)
 cam.position=eye if v in [0,1] else cam.position.lerp(eye,blend)
 look=desired if v==1 else look.lerp(desired,blend)
 if cam.position.distance_squared_to(look)>.01:
  var up=Vector3.UP if absf((look-cam.position).normalized().y)<.9999 else Vector3.FORWARD
  cam.look_at(look,up)
var lit_hour=-1
func _process(dt):
 update_tail()
 if quit_armed:
  quit_timer-=dt
  if quit_timer<=0.:quit_armed=false
 ambience.update(self,dt)
 if lab:return
 if lit_hour!=hour:
  lit_hour=hour
  $Sun.rotation_degrees.x=-maxf(3,65*sin((hour-6)*PI/12))
  $Environment.environment.tonemap_exposure=.18+.72*maxf(0,sin((hour-6)*PI/12))
 if state!="回放" and menu=="" and not external and not demo:weather(dt)
 until=maxf(0.,until-dt)
 field.update(cam,$Sun,$Environment.environment,climate,air)
 if chart.is_inside_tree() and chart.visible:chart.refresh()
 if not demo and not crashed and state!="回放" and task and task<11 and not external:
  for i in 2:
   if i==1 and task==10:continue
   links[i].wing=task==10 and plane.blend>.95
   links[i].tick(craft.position-origin(),craft.rotation,velocity,rate,gps,armed)
 camera(dt)
 $Tolerance.visible=state=="回放" and phase==3
 redraw_hud(dt)
func redraw_hud(dt):
 # 飞行 HUD 以约 60 Hz 重绘（数据本身来自 60 Hz 物理步）；菜单、主页、成绩页等静态页面
 # 只在按钮悬停状态变化、操作或 10 Hz 定时刷新。以前鼠标每动一点就整屏重画，
 # 快速划鼠/操作频繁时会额外吃掉 1 ms 以上主线程时间。
 var m=hud.get_local_mouse_position()
 var hover_changed=false
 if m.distance_squared_to(hud_mouse)>.04:
  hud_mouse=m
  var h=hover_signature_at(m)
  if h!=painted_hover:
   painted_hover=h
   hover_changed=true
 var live_hud=menu=="" and task!=0 and task!=11 and state!="成绩" and not (crashed and state=="炸机")
 if live_hud:
  hud_clock+=dt
  if ui_dirty or hover_changed or hud_clock>=.0155:
   ui_dirty=false
   hud_clock=0.
   hud.queue_redraw()
 else:
  ui_tick+=dt
  if ui_dirty or hover_changed or ui_tick>=.1:
   ui_dirty=false
   ui_tick=0.
   hud.queue_redraw()
func open_lab():
 field.hide()
 lab=load("res://UAVLab/Lab.tscn").instantiate()
 lab.mode=5
 hud.hide()
 $Map.hide()
 craft.hide()
 lab.exit_requested.connect(close_lab)
 hud.get_parent().add_child(lab)
func close_lab():
 ui_dirty=true
 lab.queue_free()
 lab=null
 field.show()
 $Map.show()
 craft.show()
 hud.show()
var INK=Color("f2f4f7da")
var TEXT=Color("33475b")
var GREEN=Color("115c9e")
var CYAN=Color("42647b")
var RED=Color("b42028")
var BTN_NORMAL=Color("1c3249f7")
var BTN_HOVER=Color("2c4a68")
var BTN_ON=Color("146ac4")
var BTN_ON_HOVER=Color("0b579f")
var BOX_BORDER=Color("daeaff22")
var BOX_BORDER_LIGHT=Color("688caa35")
var BOX_SHADOW=Color("081e341a")
var styles={}
var btn_font={}
var ui_dirty=true
var ui_tick=0.
var hud_clock=0.
var hud_mouse=Vector2(-9999.,-9999.)
var paint_mouse=Vector2.ZERO
var painted_hover=0
func hover_signature_at(point):
 # 记录所有命中的按钮（弹层按钮会叠在底层列表按钮之上）；集合变化才重绘。
 var sig=0
 for i in buttons.size():
  if buttons[i][0].has_point(point):sig=sig*31+i+1
 return sig
var pads=[]
var pad_poll=0.
func box(x,y,w,h,c=null):
 if c==null:c=INK
 var token=Vector2i(c.to_rgba32(),2 if h>=70 else 1 if h>=38 else 0)
 if not styles.has(token):
  var style=StyleBoxFlat.new()
  style.bg_color=c
  style.set_corner_radius_all(12 if h>70 else 9)
  if h>=38:
   style.border_color=BOX_BORDER if c.get_luminance()<.44 else BOX_BORDER_LIGHT
   style.set_border_width_all(1)
  if h>=70:
   style.shadow_color=BOX_SHADOW
   style.shadow_size=5
   style.shadow_offset=Vector2(0,2)
  style.corner_detail=4
  styles[token]=style
 var style=styles[token]
 hud.draw_style_box(style,Rect2(x,y,w,h))
func txt(x,y,s,size=19,c=null):
 if c==null:c=TEXT
 hud.draw_string(font,Vector2(x,y),str(s),0,-1,size,c)
func btn(x,y,w,s,id,active=false):
 var rect=Rect2(x,y,w,44)
 buttons.append([rect,id])
 var hovering=rect.has_point(paint_mouse)
 var bg=BTN_NORMAL
 if hovering:bg=BTN_HOVER
 if active:bg=BTN_ON if not hovering else BTN_ON_HOVER
 box(x,y,w,44,bg)
 # 按钮文字宽度只算一次：以前每帧给每个按钮反复排版，操作多时容易掉帧
 var cache_key=s+"#"+str(int(w))
 var fs=int(btn_font.get(cache_key,0))
 if fs==0:
  fs=18
  while fs>13 and font.get_string_size(s,HORIZONTAL_ALIGNMENT_LEFT,-1,fs).x>w-18:fs-=1
  btn_font[cache_key]=fs
 hud.draw_string(font,Vector2(x+7,y+28),s,HORIZONTAL_ALIGNMENT_CENTER,w-14,fs,Color.WHITE if active else TEXT)
func instrument(x,y,w,title_text,reading,unit):
 txt(x,y+38,title_text,17,CYAN)
 var digit=str(reading)
 txt(x,y+87,digit,32)
 var offset=font.get_string_size(digit,HORIZONTAL_ALIGNMENT_LEFT,-1,32).x
 txt(x+minf(w-30,offset+9),y+85,unit,16,CYAN)
func map_plot(x,y,k,target=hud):
 var center=Vector2(x,y)
 var spin_display=phase==2 or (phase==0 and judge.next==2)
 if spin_display:
  var locked=judge.spin_locked
  if state=="回放" and not frames.is_empty():locked=frames[mini(int(cursor),frames.size()-1)][11]
  var pivot=center+Vector2(judge.spin_x,-judge.spin_y)*k if locked else center
  if locked:target.draw_arc(center,judge.cfg.center_radius_m*k,0,TAU,96,Color(CYAN,.31),1.5,true)
  target.draw_circle(pivot,3.,GREEN)
  var radius=judge.cfg.spin_horizontal_tolerance_m if locked else judge.cfg.center_radius_m
  if locked and radius>1.:target.draw_arc(pivot,k,0,TAU,96,Color(GREEN,.65),1.5,true)
  target.draw_arc(pivot,radius*k,0,TAU,96,GREEN,2.,true)
 for side in ([] if spin_display else [-1,1]):
  for r in [6.-judge.limit(1),6,6.+judge.limit(1)]:
   target.draw_arc(center+Vector2(side*6*k,0),r*k,0,TAU,60,TEXT if r==6 else CYAN,1.4,true)
 var end=mini(frames.size(),int(cursor)+1) if state=="回放" else frames.size()
 var stride=maxi(1,ceili(end/850.))
 var line=PackedVector2Array()
 var points=[]
 for i in range(0,end,stride):
  var p=frames[i][0].origin
  var q=center+Vector2(p.x,p.z+18)*k
  line.append(q)
  if frames[i][4]:points.append(q)
 var loc=center+Vector2(craft.position.x,craft.position.z+18)*k
 line.append(loc)
 if line.size()>1:target.draw_polyline(line,Color("168867"),2.6,true)
 if end and frames[end-1][4]:points.append(loc)
 for point in points:target.draw_circle(point,4,RED)
 var nose=Vector2.UP.rotated(-craft.rotation.y)
 var side=nose.orthogonal()
 target.draw_circle(loc,11,Color.WHITE)
 target.draw_colored_polygon(PackedVector2Array([loc+14*nose,loc-8*nose+side*8,loc-4*nose,loc-8*nose-side*8]),Color("e5781d"))
func home():
 var margin=hud.position/hud.scale
 var right=1600+margin.x
 var left=-margin.x
 var panel_end=566-margin.x*.28
 var start=(panel_end+left)*.5-232
 hud.draw_rect(Rect2(left,-margin.y,panel_end-left,900+2*margin.y),Color("091422") if dark else Color("eff5fb"))
 hud.draw_rect(Rect2(left,-margin.y,panel_end-left,135+margin.y),Color("0d1d30") if dark else Color.WHITE)
 hud.draw_texture_rect(white_logo if dark else preload("res://Wordmark.png"),Rect2(start,40,184,55),false)
 hud.draw_line(Vector2(start+227,42),Vector2(start+227,93),Color(CYAN,.34),1.5)
 txt(start+260,63,"无人机飞行模拟器",22)
 txt(start+260,91,"FLIGHT  SIMULATOR",15,CYAN)
 for row in [[181,"01","自由飞行"],[348,"02","单项训练"],[525,"03","模拟考试"],[710,"04","探索与联动"]]:
  box(start,row[0]-24,38,31,Color("133556") if dark else Color("daeafa"))
  txt(start+9,row[0]-3,row[1],16,Color("82d5ff") if dark else Color("135ea4"))
  txt(start+54,row[0],row[2],22)
  hud.draw_line(Vector2(start+173,row[0]-7),Vector2(start+462,row[0]-7),(Color("283a52") if dark else Color("d6e1ed")),1.5)
 for i in 2:
  var x=start+238*i
  var rect=Rect2(x,205,226,100)
  buttons.append([rect,"t9" if i==0 else "t10"])
  box(x,205,226,100,Color("147bcf") if rect.has_point(paint_mouse) else Color("2069b5") if i==0 else Color("29435f"))
  txt(x+19,246,"T1600S" if i==0 else "F350",26,Color.WHITE)
  txt(x+19,279,"六旋翼" if i==0 else "垂起固定翼",17,Color("c6e6ff"))
  var c=Vector2(x+177,255)
  var tint=Color("b7e3ff")
  if i==0:
   for j in 6:
    var v=c+Vector2.RIGHT.rotated(PI*j/3)*23
    hud.draw_line(c,v,tint,2,true)
    hud.draw_arc(v,8,0,TAU,24,tint,1.6,true)
   hud.draw_circle(c,7,tint)
  else:
   for a in [[0,-32,0,30],[-31,-10,31,-10],[-15,22,15,22],[-18,-21,-18,10],[18,-21,18,10]]:
    hud.draw_line(c+Vector2(a[0],a[1]),c+Vector2(a[2],a[3]),tint,3,true)
 for i in 4:
  var x=start+238*(i%2)
  var y=54*floori(i/2.)
  btn(x,371+y,226,["定点悬停","360° 自旋","水平八字","倒飞八字"][i],"t"+str([1,2,3,8][i]))
  btn(x,549+y,226,TASKS[4+i],"t"+str(4+i))
 btn(start+337,491,126,"考试标准","考试标准")
 btn(start,736,226,"人物漫游","t11")
 btn(start+238,736,226,"F450    装调实验室","lab")
 btn(start,791,464,"地面站联动      /      WKDES   ·   Mission Planner","t12")
 btn(right-520,34,145,"浅色界面" if dark else "深色界面","theme")
 btn(right-362,34,151,"设备与环境","menu")
 btn(right-198,34,151,"地面站设置","地面站")
 var x=panel_end+42
 var bar_width=right-x-42
 box(x,740,bar_width,115,Color("0c2036ed") if dark else Color("f5faffeb"))
 hud.draw_circle(Vector2(x+30,776),5,GREEN)
 txt(x+47,782,"本机有效训练时长" if practice.saved else "本机有效训练时长 · 未能保存",17,CYAN if practice.saved else RED)
 txt(x+24,829,practice.display(practice.total),32)
 txt(x+220,827,"仅计空中操纵",16,CYAN)
 var control_x=right-510
 hud.draw_line(Vector2(control_x-34,763),Vector2(control_x-34,833),Color(CYAN,.38),1.5)
 txt(control_x,779,"飞行演示",18,CYAN)
 btn(control_x,792,134,"左起八字","demo8",true)
 btn(control_x+144,792,134,"右起八字","demoR",true)
 btn(control_x+288,792,156,"五边起降","demo5",true)
func square_horizon(c,bank,rise):
 var bounds=PackedVector2Array([Vector2(-96,-74),Vector2(96,-74),Vector2(96,74),Vector2(-96,74)])
 var lower=PackedVector2Array()
 for p in [Vector2(-180,rise),Vector2(180,rise),Vector2(180,200),Vector2(-180,200)]:lower.append(p.rotated(bank))
 box(c.x-102,c.y-80,204,160,Color("132335"))
 hud.draw_rect(Rect2(c-Vector2(96,74),Vector2(192,148)),Color("387ba8"))
 for poly in Geometry2D.intersect_polygons(bounds,lower):
  var points=PackedVector2Array()
  for p in poly:points.append(c+p)
  hud.draw_colored_polygon(points,Color("986746"))
 for degree in range(-40,41,5):
  var y=rise+degree*2.35
  var w=160 if degree==0 else 27 if degree%10==0 else 13
  var line=PackedVector2Array([Vector2(-w,y).rotated(bank),Vector2(w,y).rotated(bank)])
  for pair in Geometry2D.intersect_polyline_with_polygon(line,bounds):
   hud.draw_line(c+pair[0],c+pair[1],Color.WHITE,2 if degree==0 else 1,true)
  var pos=Vector2(33,y).rotated(bank)
  if degree and degree%10==0 and absf(pos.y)<48 and absf(pos.x)<65:txt(c.x+pos.x,c.y+pos.y+4,str(abs(degree)),12,Color.WHITE)
 for i in range(-60,61,15):
  var dir=Vector2.UP.rotated(deg_to_rad(i))
  hud.draw_line(c+dir*55,c+dir*(65 if i%30==0 else 60),Color.WHITE,2,true)
 var pointer=Vector2.UP.rotated(bank)
 hud.draw_line(c+pointer*48,c+pointer*55,Color.YELLOW,4,true)
 box(c.x-35,c.y+48,70,24,Color("112133e8"))
 txt(c.x-23,c.y+66,"%03d°"%(posmod(roundi(-rad_to_deg(craft.rotation.y)),360)),16,Color.WHITE)
func horizon(x,y):
 var c=Vector2(x,y)
 var bank=craft.rotation.z
 var rise=clampf(craft.rotation.x*135.,-68.,68.)
 if task==10:square_horizon(c,bank,rise)
 else:
  var r=52.
  hud.draw_circle(c,77,Color("0c1c2cf7"))
  hud.draw_circle(c,r,Color("398bc1"))
  var arc=PackedVector2Array()
  var cut=asin(clampf(rise/r,-.999,.999))
  for i in 65:arc.append(c+Vector2.RIGHT.rotated(bank+lerpf(cut,PI-cut,i/64.))*r)
  hud.draw_colored_polygon(arc,Color("976747"))
  for deg in range(-30,31,10):
   var h=rise+deg*2.
   if absf(h)>=r:continue
   var w=minf(sqrt(r*r-h*h),52 if deg==0 else 16)
   hud.draw_line(c+Vector2(-w,h).rotated(bank),c+Vector2(w,h).rotated(bank),Color.WHITE,1.6,true)
  for i in 36:
   var dir=Vector2.UP.rotated(i*TAU/36.)
   if i%9==0:txt(c.x+dir.x*65-6,c.y+dir.y*65+5,["N","E","S","W"][int(i/9)],14,Color.WHITE)
   else:hud.draw_line(c+dir*70,c+dir*(60 if i%3==0 else 66),Color("c1e0ed"),1.6,true)
  var dir=Vector2.UP.rotated(-craft.rotation.y)
  hud.draw_colored_polygon(PackedVector2Array([c+dir*61,c+dir*41+dir.orthogonal()*7,c+dir*41-dir.orthogonal()*7]),Color("ffbf33"))
 for sign_x in [-1,1]:
  hud.draw_line(c+Vector2(12*sign_x,0),c+Vector2(48*sign_x,0),Color.YELLOW,4)
  hud.draw_line(c+Vector2(12*sign_x,0),c+Vector2(12*sign_x,9),Color.YELLOW,4)
 hud.draw_circle(c,3,Color.YELLOW)
func flight_panel():
 box(20,20,363,148)
 txt(42,57,"F350    /    09 跑道" if task==10 else "T1600S    /    "+TASKS[task],21,CYAN)
 var label="GPS 定点" if gps else "姿态模式"
 if task==10:label="垂直飞行" if plane.blend<=0 else "固定翼巡航" if plane.blend>=1 else "过渡   %d%%"%int(100*plane.blend)
 if task==12 or external:label=mirror.status()
 var extra="外部飞控" if task==12 or external else "风速 %.1f m/s"%air.length()
 txt(42,101,label,19 if label.length()>14 else 23,GREEN)

 txt(42,143,("已解锁" if armed else "已锁定")+"     %05.1f s     "%clock+extra,17)
 btn(1005,20,125,["跑道地面" if task==10 else "围栏窗口","跟随视角","空中俯视","机载视角"][view],"view")
 btn(1140,20,110,"设置","menu")
 btn(1260,20,105,"重置 R","reset")
 btn(1375,20,186,"返回主页","home")
 var line=""
 if external or task==12:
  if external:
   btn(410,20,185,"停止仿真","enter",true)
   if task==12:
    btn(607,20,198,"释放遥控输入" if dispatch.rc_active else "启用遥控输入","rc",dispatch.rc_active)
   line=("WKDES  ·  UDP 8810" if dispatch.mode=="wk" else "MP  ·  UDP 14550")+"    /    在地面站规划、写入并执行任务。设置不会暂停飞控。"
  else:
   btn(408,20,185,"WKDES  /  华科尔","wk",true)
   btn(603,20,169,"MP   /   自动连接","mp",true)
   btn(782,20,193,"监听 TCP "+str(mirror.port),"enter")
   line="多旋翼   /   选择地面站启动。已有仿真可直接监听，MP 固定翼请从 F350 进入。"
  if task==12 and not external and not live:
   btn(20,318,363,"起点   /   "+("训练场   36.55166, 104.16" if dispatch.training else "默认   22.89102, 113.39449"),"site",dispatch.training)
   box(20,372,363,49)
   txt(36,402,"点击上方起点切换，再启动虚拟飞控",16)
  if external:
   box(20,320,363,122)
   if dispatch.rc_active:
    box(20,455,363,83)
    var u=channels()*100
    txt(40,486,"偏航  %4d      油门  %4d"%[u.x,u.y],17)
    txt(40,520,"横滚  %4d      俯仰  %4d"%[u.z,u.w],17)
    line="遥控输入已启用    /    在地面站选择定点或定高并解锁。自动航线由飞控执行，切走窗口会释放输入。"
   var info=dispatch.info
   txt(40,350,info.get("text","等待客户端启动"),17,CYAN)
   var sat=int(info.get("sat",-1))
   txt(40,386,"模拟卫星  %s     参数消息  %d"%[str(sat) if sat>=0 and sat!=255 else "—",info.get("params",0)],17)
   txt(40,421,"任务交互  %d     参数写入  %d"%[info.get("mission",0),info.get("writes",0)],17)
  box(20,188,363,118)
  txt(40,220,"外部任务     航段 "+str(mirror.seq_wp),18)
  txt(40,248,"位置与姿态   /   "+("已同步" if live else "等待数据"),17,CYAN)
  txt(40,283,"飞控已报告定位融合" if live and mirror.nav else "起飞前请在地面站确认定位融合",17,GREEN if mirror.nav else RED)
 else:
  var locked=task==10 and not armed and not check.ready(air,craft.rotation.y)
  btn(570,20,180,"结束演示" if demo else "检查未完成" if locked else "解锁   Enter" if not armed else "等待锁桨" if landed_idle else "地面上锁" if physics.on_ground else "飞行中","enter",not locked)
  if task==10:
   if not demo:btn(760,20,210,"转垂直模式  V" if plane.cruise else "转固定翼  V","vtol",plane.cruise)
   if plane.speed<10 and plane.blend>.95:line="低空速，请加油门或转回垂直模式"
  else:
   btn(760,20,210,"切至姿态" if gps else "切至 GPS","gps")
 if landed_idle and not demo:line=landing_hint()
 if line!="":
  box(325,653,950,47)
  txt(350,684,line,18)
 box(20,759,622,118)
 box(958,759,622,118)
 for i in 4:
  var x=[55,354,990,1295][i]
  var value=[maxf(0,craft.position.y-origin().y),Vector2(velocity.x,velocity.z).length(),fposmod(-rad_to_deg(craft.rotation.y),360),velocity.y][i]
  instrument(x,759,234,["相对高度","地速","航向","垂直速度"][i],"%.2f"%(0. if absf(value)<.005 else value),["m","m/s","°","m/s"][i])
  if i%2==1:hud.draw_line(Vector2(x-34,784),Vector2(x-34,853),Color(CYAN,.35),1.5)
 horizon(800,814)
 if task==10 and not demo and not external and not armed and not crashed:check_panel()
 if task==10 and not external:
  box(20,183,363,65)
  txt(42,224,"空速 %.1f m/s     推进油门 %d%%"%[plane.speed,int(plane.throttle*plane.blend*100)],19)
func check_panel():
 box(20,259,363,404)
 txt(39,290,"起飞前检查     %d / 5"%check.ok.count(true),20)
 for k in 5:
  var tag="通过" if check.ok[k] else "检查中" if check.active==k else "失败" if check.failed==k else "待检"
  btn(36,303+k*49,330,"0%d     %-8s    %s"%[k+1,check.ITEMS[k],tag],"check"+str(k),check.ok[k])
 txt(40,570,check.detail,16,RED if check.failed>=0 else TEXT)
 btn(36,584,150,"机头朝来风","align")
 btn(196,584,170,"MP 固定翼","wing",check.ready(air,craft.rotation.y))
 txt(40,649,"来风 %03d°   /   航向 %03d°"%[fposmod(-rad_to_deg(wind_angle),360),fposmod(-rad_to_deg(craft.rotation.y),360)],16)
func limits_panel():
 txt(390,188,"自定义考试",22)
 txt(550,188,"更改将在下一场生效",17,CYAN)
 for j in 12:
  var i=[0,1,2,8,4,5,10,11,12,13,3,6][j]
  var x=390+555*(j%2)
  var y=232+82*floori(j/2.)
  txt(x,y+29,FIELDS[i],19)
  btn(x+173,y,55,"−","dec"+str(i))
  var value=str(snappedf(custom[i],.01)) if i in [0,1,6,10,11] else str(int(custom[i]))
  if i in [3,6]:value="开" if custom[i]==1 else "关"
  if i==8:value="后退" if custom[8]==1 else "正飞"
  txt(x+261,y+30,value,21,GREEN)
  btn(x+360,y,55,"+","inc"+str(i))
 btn(390,760,220,"恢复默认","defaults")
 txt(390,850,"连续超限点数为灵敏度加一。八字最低速度检查始终开启。",17,CYAN)
func tune(i,step):
 var lo=[.1,.5,10,0,1,2,0,0,0,0,.1,.2,10,0]
 var hi=[5,3,60,1,10,60,1,100,1,1,4.9,5,360,5]
 var inc=[.1,.1,1,1,1,1,1,1,1,1,.1,.1,5,1]
 custom[i]=snappedf(clampf(custom[i]+step*inc[i],lo[i],hi[i]),.01)
 custom[11]=snappedf(maxf(custom[10]+.1,custom[11]),.01)
 custom[5]=maxf(custom[4]+1,custom[5])
func paint():
 buttons.clear()
 paint_mouse=hud.get_local_mouse_position()
 var size=get_viewport().get_visible_rect().size
 if menu!="" or state=="成绩":hud.draw_rect(Rect2(-hud.position/hud.scale,size/hud.scale),(Color("060a11ec") if dark else Color("f2f4f7c2")))
 draw_page()
 if demo and not crashed and state not in ["成绩","回放"] and menu=="":
  box(519,93,562,48,Color("0d243ce8"))
  txt(545,124,"自动演示     /     "+demo.caption,19,Color.WHITE)
 elif until>0 and notice!="" and menu=="" and state!="成绩" and state!="回放":
  box(417,92,768,48,Color("33475bf2"))
  txt(438,124,notice.left(36),19,Color.WHITE)
 painted_hover=hover_signature_at(paint_mouse)
func draw_page():
 if menu!="":
  settings()
  return
 if crashed and state=="炸机":
  box(527,666,546,192,(Color("101824f5") if dark else Color("f2f4f7ee")))
  txt(566,723,"碰撞炸机",33,RED)
  txt(567,764,"飞行已停止。检查高度与障碍物后重新起飞。",18)
  btn(565,789,220,"重置飞机   R","reset",true)
  btn(802,789,220,"返回主页","home")
  return
 if task==0:
  home()
  return
 if task==11:
  box(25,24,489,89)
  txt(44,60,"凌空   /   人物漫游",22)
  txt(44,94,("第一人称" if pilot.first else "第三人称")+"    ·    "+("鼠标转视角    右键释放" if walking_look else "点击场地继续观察"),17,CYAN)
  btn(944,24,151,"第一人称" if not pilot.first else "第三人称","view")
  btn(1105,24,151,"切换场地","warp")
  btn(1266,24,128,"环境","环境")
  btn(1404,24,153,"返回主页","home")
  return
 if task>=9:
  flight_panel()
  return
 if state=="成绩":
  report()
  return
 var review=state=="回放"
 box(20,20,315,144)
 txt(40,54,"T1600S    /    "+TASKS[task],20,CYAN)
 txt(40,105,"%d%%"%int(progress),39,GREEN)
 txt(174,98,"%05.1f s"%clock,23)
 txt(40,143,judge.title(phase)+"    ·    "+("姿态" if attitude_active() else "GPS"),17)
 if review:
  btn(625,20,164,"返回成绩","enter",true)
  box(20,176,315,375)
  txt(40,215,"复盘   /   %.2f 分"%total,26)
  for i in 4:
   txt(40,265+i*57,"%s    %.2f    %s"%[LABELS[i],errors[i],scores[i]],19,RED if bad[i] else GREEN)
  var event=judge.results.back() if judge.results else {}
  var note=judge.code if judge.code!="" else "未触发扣分"
  if event.get("points",0):note+="  "+event.reason
  txt(40,492,note,16,RED if judge.code!="" else GREEN)
  txt(40,519,"拖动旋转   滚轮缩放",16)
  btn(1130,20,115,"播放 / 停","pause")
  btn(1255,20,110,"%.1f ×"%speed,"speed")
  box(165,725,1270,38)
  hud.draw_line(Vector2(180,744),Vector2(1420,744),Color("64778c"),4)
  hud.draw_circle(Vector2(180+1240*cursor/maxi(1,frames.size()-1),744),9,GREEN)
 else:
  btn(978,20,127,VIEWS[view],"view")
  btn(1115,20,91,"设置","menu")
  btn(1216,20,101,"重置 R","reset")
  btn(1327,20,134,("姿态" if attitude_active() else "GPS")+(" · 演示" if demo else " · 切换"),"gps",gps)
  btn(1471,20,109,"主页","home")
  btn(689,20,209,"结束演示" if demo else "解锁   /   Enter" if not armed else "等待锁桨" if landed_idle else "上锁" if physics.on_ground else "结束本次飞行","enter",true)
  var hint=""
  if armed:
   hint=judge.tip() if released else "请将双杆回中"
   if hint!="":
    if phase==1:hint+="    %.1f s"%judge.elapsed
    elif phase==2:
     if judge.spin_locked:hint+="    %d°    %.1f s    距起转点 %.2f m"%[absf(judge.turn),judge.elapsed,errors[1]]
     else:hint+="    已进入中心筒范围，可在当前位置起转"
    elif phase==3:hint+="    %.1f – %.1f m/s     剩余 %d s"%[judge.min_speed,judge.max_speed,ceili(maxf(0,judge.time_cap-judge.elapsed))]
    elif phase==0:hint+="    ·    距交点 %.1f m"%Vector2(craft.position.x,craft.position.z+18).length()
  if landed_idle:hint=landing_hint()
  if armed and not demo and hint!="":
   box(387,652,826,49)
   txt(415,684,hint,18,TEXT)
  box(20,176,315,87)
  txt(40,207,"风从 %03d°    %.1f m/s    %s"%[int(fposmod(-rad_to_deg(wind_angle),360)),air.length(),"已解锁" if armed else "已锁定"],16)
  if task in practice.SUBJECTS and not demo:
   box(20,271,315,41)
   txt(40,298,"本次有效训练     "+practice.display(practice.current),17,GREEN)
  txt(40,241,"容差   ±%.2f m    ±%.2f m    %.1f°"%[judge.limit(0),judge.limit(1),judge.limit(2)],16,CYAN)
 box(20,778,354,104)
 txt(35,813,MODES[mode],17,GREEN)
 txt(35,848,"左 / 右杆",16)
 for i in 2:
  var p=Vector2(185+120*i,829)
  hud.draw_arc(p,38,0,TAU,48,CYAN,2)
  hud.draw_circle(p+Vector2(sticks[2*i],-sticks[2*i+1])*31,9,GREEN)
 box(390,778,729,104)
 for i in 4:
  var value=[maxf(0,craft.position.y-Judge.BASE.y),Vector2(velocity.x,velocity.z).length(),fposmod(-rad_to_deg(craft.rotation.y),360),-rad_to_deg(rate)][i]
  instrument([412,553,840,976][i],774,137,["高度","地速","航向","角速率"][i],"%.1f"%value if i==2 else "%.2f"%(0. if absf(value)<.005 else value),["m","m/s","°","°/s"][i])
 horizon(749,817)
 box(1134,778,446,104)
 btn(1149,807,165,"航迹窗口   M","chart",chart.visible)
 for i in 4:txt(1331+i%2*119,816+41*floori(i/2.),"%s %.2f"%[LABELS[i],errors[i]],16,RED if errors[i]>judge.limit(i) else GREEN)
func report():
 box(0,0,1600,900,Color("030710b0"))
 box(292,66,1016,768,(Color("101824fb") if dark else Color("f3f9fff4")))
 var passed=reason=="完成" and not bad.has(true)
 txt(350,154,"通过" if passed else "未通过",38,GREEN if passed else RED)
 txt(350,199,TASKS[task]+" · "+reason,16)
 txt(645,155,"%.2f"%total,42)
 txt(645,199,"悬停训练得分" if task==1 else "项目均分",17,CYAN)
 map_plot(1090,165,10)
 txt(350,310,"项目记录    /    第 %d 次"%judge.attempt,23)
 for j in judge.logs.size():txt(350,355+j*36,judge.logs[j],18)
 if judge.logs.is_empty():txt(350,355,"暂无已完成项目",18,CYAN)
 if not judge.results.is_empty():
  var result=judge.results.back()
  var verdict="通过" if passed else reason
  txt(780,334,verdict,22,GREEN if passed else RED)
  var detail="本项用时 %.2f s"%(result.ms*.001)
  if result.points:detail+="    扣分码 %s    −%d 分"%[result.code,result.points]
  elif not result.completed:detail+="    未完成，不计通过"
  txt(780,363,detail,17,CYAN)
 txt(780,393,"进度  %d%%    记录  %.1f 秒"%[frames[-1][5],frames[-1][6]])
 txt(780,432,"超限项目   "+"  ".join(violations()),18,RED if bad.has(true) else GREEN)
 for i in 4:
  var x=330+480*(i%2)
  var y=535+91*floori(i/2.)
  box(x,y,460,79)
  txt(x+18,y+32,LABELS[i]+"   平均误差 %.2f"% (sums[i]/maxi(samples,1)),18)
  txt(x+261,y+32,"峰值 %.2f"%peak_errors[i],16,CYAN)
  txt(x+18,y+60,scores[i],18,RED if bad[i] else GREEN)
 btn(330,747,460,"三维轨迹回放","replay",true)
 btn(810,747,216,"重新考试" if judge.exam() else "重新训练","reset")
 btn(1042,747,228,"返回主页","home")
func violations():
 var out=[]
 for i in 4:
  if bad[i]:out.append(LABELS[i])
 return out if out else ["无"]
func stick_scope(c,k):
 var u=Vector2(sticks[2*k],-sticks[2*k+1])
 var i=2*k
 var layout=[[0,1,2,3],[0,3,2,1],[2,3,0,1]][mode]
 var up="上升" if layout[i+1]==1 else "前进"
 var down="下降" if layout[i+1]==1 else "后退"
 var left="左转" if layout[i]==0 else "左滚"
 var right="右转" if layout[i]==0 else "右滚"
 var ink=Color("68cfff") if dark else Color("196abb")
 hud.draw_circle(c,100,Color("0c1829") if dark else Color("edf5fd"))
 for r in [30,60,90]:
  hud.draw_arc(c,r,0,TAU,96,Color(CYAN,.34),1.5,true)
 for j in 24:
  var dir=Vector2.RIGHT.rotated(j*PI/12.)
  hud.draw_line(c+dir*91,c+dir*(100 if j%6==0 else 96),Color(CYAN,.72),2,true)
 for dir in [Vector2.RIGHT,Vector2.UP]:
  hud.draw_line(c-dir*90,c+dir*90,Color(CYAN,.44),1.5,true)
 if calibration_id>=0:hud.draw_arc(c,104,-PI/2,TAU*calibration_time/.8-PI/2,72,GREEN,4,true)
 var knob=c+u.limit_length(1.)*83.
 hud.draw_line(c,knob,ink,6,true)
 hud.draw_circle(knob,15,ink)
 hud.draw_circle(knob,7,Color.WHITE)
 txt(c.x-17,c.y-114,up,17)
 txt(c.x-17,c.y+134,down,17)
 txt(c.x-154,c.y+6,left,17)
 txt(c.x+117,c.y+6,right,17)
 txt(c.x-98,c.y+177,("左杆" if k==0 else "右杆")+"    X %+4d   Y %+4d"%[roundi(u.x*100),roundi(-u.y*100)],17,GREEN)
func remote_panel():
 for i in 3:btn(382+i*172,168,161,MODES[i],"m"+str(i),mode==i)
 var ids=Input.get_connected_joypads()
 btn(920,168,568,"键盘预览    /    未连接遥控器" if ids.is_empty() else "切换设备    "+Input.get_joy_name(ids[device%ids.size()]),"device")
 box(382,241,1106,362)
 stick_scope(Vector2(663,399),0)
 stick_scope(Vector2(1203,399),1)
 hud.draw_line(Vector2(935,267),Vector2(935,576),Color(CYAN,.3),1.5)
 if sm6.step>=0 or not sm6.profile.is_empty():
  var rows=sm6.working if sm6.step>=0 else sm6.profile
  for k in 4:
   var x=385+276*k
   var bound=k<rows.size()
   txt(x,652,sm6.NAMES[k]+("    轴 "+str(rows[k][0]) if bound else "   待识别"),20,CYAN)
   if bound and not sm6.raw.is_empty():
    var v=sm6.raw[rows[k][0]]
    txt(x,710,"%+.2f"%v,19,GREEN)
    hud.draw_line(Vector2(x+70,705),Vector2(x+244,705),Color(CYAN,.25),5.)
    hud.draw_circle(Vector2(x+157+84*v,705),6,GREEN)
  btn(382,761,425,"停止当前采样" if sm6.running else sm6.prompt(),"smstep",true)
  btn(821,761,261,"取消绑定" if sm6.step>=0 else "恢复手动映射","smexit" if sm6.step>=0 else "smmanual")
  btn(1094,761,271,"操纵响应    "+["柔和","标准","灵敏"][response],"response")
  txt(386,852,sm6.info if sm6.info!="" else "已启用当前设备的四轴校准",17,CYAN)
  return
 for i in 4:
  var y=623+floori(i%2)*58
  var x=384+floori(i/2.)*552
  txt(x+6,y+28,["左横","左纵","右横","右纵"][i]+"   "+[["偏航","油门","滚转","俯仰"],["偏航","俯仰","滚转","油门"],["滚转","俯仰","偏航","油门"]][mode][i],18)
  btn(x+142,y,126,"轴  "+str(axes[i]),"a"+str(i))
  btn(x+280,y,114,"反向","s"+str(i),signs[i]<0)
  txt(x+419,y+28,"%+d"%roundi(sticks[i]*100),18,GREEN)
 btn(382,761,260,"正在采样…" if calibration_id>=0 else "双杆居中校准","cal",true)
 btn(944,761,481,sm6.prompt(),"smstep")
 btn(661,761,265,"操纵响应    "+["柔和","标准","灵敏"][response],"response")
 txt(388,852,calibration_text if calibration_text!="" else "将两根摇杆置于中位，保持稳定后开始校准。",17,CYAN)
func environment_panel():
 txt(390,205,"时间",22)
 btn(390,242,126,"提前一小时","earlier")
 txt(552,273,"%02d:00"%hour,24)
 btn(667,242,126,"推后一小时","later")
 txt(390,367,"天气",22)
 for i in 3:btn(390+i*160,401,150,["晴天","降雨","降雪"][i],"sky"+str(i),climate==i)
 txt(390,527,"平均风速",22)
 for i in 4:btn(390+i%2*210,570+floori(i/2.)*62,197,"%d m/s"%WIND_SPEED[i],"w"+str(i),wind==i)
 txt(966,205,"来风方向",22)
 box(962,241,548,465)
 var c=Vector2(1236,474)
 hud.draw_arc(c,142,0,TAU,128,Color(CYAN,.4),1.6,true)
 for i in 8:
  var ray=Vector2.UP.rotated(i*PI/4.)
  var p=c+ray*178
  hud.draw_line(c+ray*110,c+ray*136,CYAN,1.7,true)
  btn(p.x-46,p.y-22,92,["北","东北","东","东南","南","西南","西","西北"][i],"d"+str(i),direction==i)
 var v=Vector2.DOWN.rotated(direction*PI/4.)
 var b=v.orthogonal()
 hud.draw_line(c-v*60,c+v*49,GREEN,5,true)
 hud.draw_colored_polygon(PackedVector2Array([c+v*72,c+v*40+b*14,c+v*40-b*14]),GREEN)
 btn(963,748,245,"随机风向    "+("开" if random_dir else "关"),"random",random_dir)
 txt(1235,777,"箭头指向下风侧",17,CYAN)
func settings():
 box(0,0,1600,900,(Color("0d141ffa") if dark else Color("ffffffea")))
 box(0,0,310,900)
 txt(40,60,"飞行设置",25)
 var quit_label="确认退出？再点一次" if quit_armed else "退出游戏   Ctrl+Q"
 for i in 8:
  var name=["机型","环境","遥控","显示","声音","提示词","地面站","考试标准"][i]
  btn(34,96+76*i,240,name,name,name==menu)
  if name==menu:box(15,105+76*i,5,26,GREEN)
 btn(34,698,240,quit_label,"quit",quit_armed)
 btn(34,764,240,"返回   Esc","menu")
 txt(390,100,menu,30)
 txt(1280,96,"凌空    /    "+TASKS[task],17,CYAN)
 hud.draw_line(Vector2(390,137),Vector2(1500,137),Color("394656"))
 match menu:
  "提示词":prompts_panel()
  "考试标准":limits_panel()
  "机型":
   if task==10:
    txt(390,230,"F350    /    垂直起降固定翼",30,CYAN)
    txt(390,305,"机场 09 跑道出发，V 转换飞行模式，支持 MP 本机遥测。")
    return
   txt(390,230,"Walkera    T1600S   /   V3 六旋翼",32,CYAN)
   txt(390,305,"林湾训练场     双圆半径 6 m     起考高度 1.5 m")
   txt(390,365,"一级容差    高度 ±%.1f m    水平 ±%.1f m    航向 ±%.0f°    自旋 %.0f 至 %.0f 秒"%[judge.vertical,judge.lateral,judge.heading_max,judge.spin_min,judge.spin_max])
   txt(390,426,"考试先自旋，再飞八字。只有悬停单项要求悬停 10 秒。",18)
   txt(390,550,"以当前圆环为准，每圈累计转角至少 270° 后回中心。默认连续 3 点同向超限扣分。",18)
   txt(390,480,"可在飞行界面切换 GPS 与姿态模式。每项完成且未触发扣分即通过。",18)
  "地面站":
   txt(390,219,"外部地面站   /   本机软件在环仿真",26)
   txt(390,300,"多旋翼从主页进入 WKDES / MP，选择启动对应虚拟飞控。",19)
   txt(390,352,"WKDES 监听 UDP 8810，MP 监听 UDP 14550。航线的规划、写入和启动都在地面站完成。",18)
   txt(390,403,"F350 从跑道完成五项检查后，点击 MP 固定翼。",18)
   txt(390,460,"已有地面站仿真可直接读取本机 TCP 5762 或 5763，无需再启动。",18)
   txt(390,520,"切勿重复开启仿真实例。风向、风速以启动时为准。",18,CYAN)
   if task>0 and task<11 and not external:
    btn(390,630,310,"手飞遥测   UDP 14550","link0",links[0].enabled)
    txt(390,727,"只读手飞遥测   /   "+links[0].status()+"     如需航线请启动外部地面站联动。",18)
  "环境":environment_panel()
  "遥控":remote_panel()
  "显示":
   btn(390,205,260,"跑道地面" if view==0 and task==10 else VIEWS[view],"view")
   btn(710,205,260,"切换全屏","full")
   var exclusive=DisplayServer.window_get_mode()==DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
   btn(1030,205,260,"独占全屏   "+("开" if exclusive else "关"),"exclusive",exclusive)
   txt(390,415,"显示器出现横线时可尝试独占全屏。使用独立航迹窗口时建议使用普通全屏。",18,CYAN)
   btn(390,280,260,"切换浅色界面" if dark else "切换深色界面","theme")
  "声音":
   for i in 3:
    var y=196+i*143
    var amount=[volume,motor_level,ambient_level][i]
    box(390,y,1030,110)
    txt(418,y+46,["主音量","电机与桨叶","自然环境"][i],22)
    txt(418,y+79,["整体混音和提示音","跟随桨速和负载","风声、雨声、鸟鸣"][i],16,CYAN)
    btn(666,y+34,54,"−","quieter"+str(i))
    var start=753.
    var reach=440.*amount*.01
    box(start,y+52,440,7,Color("45596f") if dark else Color("cddaea"))
    if reach>1:box(start,y+52,reach,7,GREEN)
    hud.draw_circle(Vector2(start+reach,y+55),10,GREEN)
    buttons.append([Rect2(start-9,y+30,458,50),"mix"+str(i)])
    btn(1225,y+34,54,"+","louder"+str(i))
    txt(1310,y+62,str(amount)+"%",21)
   box(390,612,1030,258)
   txt(418,648,"语音提示",22)
   btn(418,664,232,"中文语音   "+("开" if voice else "关"),"voice",voice)
   btn(662,664,120,"试听","voice_try")
   btn(794,664,330,"编辑提示词文字","提示词")
   if Voice.available():txt(418,744,"语音音色    点击即切换并试听    系统中文音色 %d 个 · 当前：%s"%[Voice.count(),Voice.timbre_name(timbre)],18,CYAN)
   else:txt(418,744,"语音音色    点击即切换并试听    未检测到中文语音，保留文字提示",18,CYAN)
   for i in Voice.TIMBRES.size():btn(418+(i%3)*330,756+floori(i/3.)*52,318,Voice.timbre_name(i),"timbre"+str(i),i==timbre)
var mix_drag=-1
var quit_armed=false
var quit_timer=0.
var prompt_group=0
var prompt_page=0
var prompt_edit=""
var prompt_msg=""
var prompt_vars=[]
var prompt_blank=true
var prompt_input=LineEdit.new()
func set_mix(i,value):
 set(["volume","motor_level","ambient_level"][i],clampi(roundi(value),0,100))
func audition(key):
 var line=Voice.text(key,{"name":Voice.timbre_name(timbre)})
 if line=="":
  notice=""
  until=0.
  return
 notice=line
 until=4.
 if volume>0 and not "--preview" in OS.get_cmdline_user_args():Voice.speak(line,timbre,volume)
func pick_timbre(i):
 timbre=posmod(i,Voice.TIMBRES.size())
 audition("timbre_switched")
 cfg.set_value("input","timbre",timbre)
 cfg.save("user://trainer.cfg")
func quit_game():
 if quit_armed and quit_timer>0.:
  Voice.stop()
  get_tree().quit()
  return
 quit_armed=true
 quit_timer=3.
func close_prompt_editor():
 prompt_edit=""
 prompt_vars=[]
 prompt_blank=true
 if prompt_input.visible:
  prompt_input.release_focus()
  prompt_input.hide()
func prompt_style():
 var field=StyleBoxFlat.new()
 field.bg_color=Color("0a1728") if dark else Color("ffffff")
 field.border_color=Color("3d8fdc")
 field.set_border_width_all(2)
 field.set_corner_radius_all(8)
 field.content_margin_left=16.
 field.content_margin_right=16.
 field.content_margin_top=8.
 field.content_margin_bottom=8.
 var focused=field.duplicate()
 focused.border_color=Color("63c8ff")
 focused.set_border_width_all(3)
 prompt_input.add_theme_stylebox_override("normal",field)
 prompt_input.add_theme_stylebox_override("focus",focused)
 prompt_input.add_theme_stylebox_override("read_only",field)
 prompt_input.add_theme_color_override("font_color",Color("edf6ff") if dark else Color("122c42"))
 prompt_input.add_theme_color_override("font_uneditable_color",Color("8aa0b8"))
 prompt_input.add_theme_color_override("font_selected_color",Color.WHITE)
 prompt_input.add_theme_color_override("selection_color",Color("2a6cb8"))
 prompt_input.add_theme_color_override("caret_color",Color("64c8ff"))
 prompt_input.add_theme_font_override("font",font)
 prompt_input.add_theme_font_size_override("font_size",22)
func find_prompt_vars(value):
 var out=[]
 var rx=RegEx.new()
 rx.compile("\\{[A-Za-z_]+\\}")
 for m in rx.search_all(value):
  var token=m.get_string()
  if not out.has(token):out.append(token)
 return out
func open_prompt_editor(key):
 if not Voice.PROMPTS.has(key):return
 prompt_edit=key
 prompt_msg=""
 quit_armed=false
 prompt_input.text=Voice.text(key)
 prompt_blank=prompt_input.text.strip_edges()==""
 prompt_vars=find_prompt_vars(Voice.default_text(key) if prompt_blank else prompt_input.text)
 prompt_style()
 prompt_input.position=Vector2(418,300)
 prompt_input.size=Vector2(1074,58)
 prompt_input.show()
 prompt_input.grab_focus()
 prompt_input.caret_column=prompt_input.text.length()
 hud.queue_redraw()
func prompt_text_changed(_value=null):
 # 打字时输入框由 LineEdit 自己即时重画；整屏 HUD 只在“留空状态”或“变量列表”变化时才重画，
 # 否则每敲一个字都要重画整页列表与弹层，会出现 15–20 ms 的掉帧。
 var raw=prompt_input.text
 var blank=raw.strip_edges()==""
 var vars=find_prompt_vars(Voice.default_text(prompt_edit) if blank else raw)
 if blank==prompt_blank and vars==prompt_vars:return
 prompt_blank=blank
 prompt_vars=vars
 ui_dirty=true
 hud.queue_redraw()
func save_prompt_text(value):
 if prompt_edit=="":return
 var key=prompt_edit
 var raw=String(value).strip_edges()
 if raw=="":
  # 留空 = 这一条不播报：不显示提示条，也不朗读；空字符串写入覆盖文件以便下次启动仍然静音
  Voice.set_text(key,"")
  Voice.stop()
  close_prompt_editor()
  prompt_msg="已保存：这一条留空，不播报"
  ui_dirty=true
  hud.queue_redraw()
  return
 Voice.set_text(key,raw)
 var line=Voice.text(key,Voice.SAMPLE)
 if volume>0 and not "--preview" in OS.get_cmdline_user_args():Voice.speak(line,timbre,volume)
 close_prompt_editor()
 prompt_msg="已保存并试听：屏幕文字与语音同步生效"
 ui_dirty=true
 hud.queue_redraw()
func default_prompt_text():
 if prompt_edit=="":return
 Voice.reset_text(prompt_edit)
 prompt_input.text=Voice.default_text(prompt_edit)
 prompt_blank=false
 prompt_vars=find_prompt_vars(prompt_input.text)
 prompt_input.caret_column=prompt_input.text.length()
 prompt_msg="已恢复默认文字并试听"
 var line=Voice.text(prompt_edit,Voice.SAMPLE)
 if volume>0 and not "--preview" in OS.get_cmdline_user_args():Voice.speak(line,timbre,volume)
 prompt_input.grab_focus()
func txt_right(x,y,w,s,size,c):
 hud.draw_string(font,Vector2(x,y),str(s),HORIZONTAL_ALIGNMENT_RIGHT,w,size,c)
func prompt_overlay():
 var key=prompt_edit
 box(378,146,1152,540,Color("0c1828") if dark else Color("f6faff"))
 txt(406,192,"修改提示语音文字",25)
 txt(406,230,"触发时机    "+Voice.note(key),17,CYAN)
 txt(406,260,"编号    "+key+"    ·    屏幕提示条与语音朗读共用同一句文字",15,CYAN)
 if prompt_vars.is_empty():txt(406,396,"本句没有变量，直接修改文字即可。",16)
 else:
  var vlist=""
  for v in prompt_vars:vlist+=v+"  "
  txt(406,396,"可用变量（保留花括号，程序自动填入）："+vlist,16)
 txt(406,430,"留空保存 = 这一条不播报（不显示提示条、不朗读）；填写文字后保存并试听。",16,CYAN)
 var fallback=Voice.default_text(key)
 txt(406,461,"默认文字："+fallback.left(52)+("…" if fallback.length()>52 else ""),15,CYAN)
 if prompt_msg!="":txt(406,492,prompt_msg,17,GREEN)
 var blank=prompt_input.text.strip_edges()==""
 btn(406,516,236,"保存为留空（不播报）" if blank else "保存并试听","psave",true)
 btn(652,516,172,"恢复默认","pdefault")
 btn(834,516,160,"取消   Esc","pcancel")
 txt(406,618,"默认值仍保存在 Voice.gd 的 PROMPTS 里；留空表示这一条不播报，随时可恢复默认。",15,CYAN)
func prompts_panel():
 prompt_group=clampi(prompt_group,0,Voice.GROUPS.size()-1)
 var rows=Voice.GROUPS[prompt_group].rows
 var pages=maxi(1,ceili(rows.size()/10.))
 prompt_page=clampi(prompt_page,0,pages-1)
 var x=390.
 var w=1030.
 for i in Voice.GROUPS.size():btn(390+i*130,156,124,str(i+1)+" "+Voice.GROUPS[i].name,"pg"+str(i),i==prompt_group)
 for i in 10:
  var idx=prompt_page*10+i
  if idx>=rows.size():break
  var key=rows[idx][0]
  var y=212+i*60
  var rect=Rect2(x,y,w,54)
  buttons.append([rect,"pe_"+key])
  var hot=prompt_edit=="" and rect.has_point(paint_mouse)
  box(x,y,w,54,(Color("234a70") if dark else Color("dceeff")) if hot else (Color("122438") if dark else Color("f4f9ff")))
  var custom=Voice.is_custom(key)
  var muted=Voice.is_muted(key)
  var note_label=String(rows[idx][1])
  if muted:note_label+="    ● 已留空 · 不播报"
  elif custom:note_label+="    ● 已自定义"
  var mark_color=Color("ffb454") if dark else Color("9a5a00")
  txt(x+16,y+21,note_label.left(44),14,mark_color if muted else GREEN if custom else CYAN)
  txt_right(x+16,y+21,w-32,key,13,Color(CYAN,.72))
  var shown=Voice.text(key)
  if muted:txt(x+16,y+44,"（已留空 · 不播报）",18,CYAN)
  else:txt(x+16,y+44,(shown.left(54)+("…" if shown.length()>54 else "")),18,TEXT)
 if prompt_msg=="":txt(670,850,"第 %d / %d 页    本组 %d 条 / 共 %d 条"%[prompt_page+1,pages,rows.size(),Voice.PROMPTS.size()],16,CYAN)
 else:txt(670,850,prompt_msg.left(28),16,GREEN)
 btn(x,822,126,"上一页","pprev")
 btn(x+134,822,126,"下一页","pnext")
 btn(x+w-256,822,256,"全部恢复默认","preset_all")
 if prompt_edit!="":prompt_overlay()
func act(id):
 _act(id)
 ui_dirty=true
 hud.queue_redraw()
func _act(id):
 if id in ["smstep","smexit","smmanual"]:
  if sm6.device<0:calibration_text="请先接入 USB 模拟遥控器。"
  else:
   calibration_id=-1
   sm6.action(id)
  return
 if crashed and state=="炸机" and id not in ["home","reset","full"]:return
 var i=int(id.substr(3)) if id.begins_with("inc") or id.begins_with("dec") else int(id.right(1)) if id.right(1).is_valid_int() else 0
 if id.begins_with("quieter") or id.begins_with("louder"):
  set_mix(i,[volume,motor_level,ambient_level][i]+(-5 if id.begins_with("quieter") else 5))
  return
 if id.begins_with("mix"):
  mix_drag=i
  set_mix(i,(hud.get_local_mouse_position().x-753.)/4.4)
  return
 match id:
  "demo8","demoR","demo5":demonstrate(id=="demo5",-1. if id=="demoR" else 1.)
  "theme":
   dark=not dark
   palette()
   cfg.set_value("input","dark",dark)
   cfg.save("user://trainer.cfg")
  "motor":motor_level=(motor_level+10)%110
  "ambient":ambient_level=(ambient_level+10)%110
  "考试标准":menu=id
  "defaults":custom=DEFAULTS.duplicate()
  "voice":
   voice=not voice
   if not voice:Voice.stop()
   else:prompt(Voice.text("voice_on"))
  "voice_try":audition("voice_trial")
  "rc":
   if dispatch.rc_active:dispatch.release()
   elif task==12 and external and live and dispatch.info.get("sim",false):
    var pads=Input.get_connected_joypads()
    dispatch.rc_id=-1 if pads.is_empty() else pads[device%pads.size()]
    dispatch.rc_active=true
    prompt(Voice.text("rc_keyboard" if pads.is_empty() else "rc_device"))
   else:prompt(Voice.text("rc_wait"))
  "site":
   if not external and not live:dispatch.training=not dispatch.training
  "wk","mp","wing":begin_link(id)
  "chart":
   if DisplayServer.window_get_mode()==DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:act("exclusive")
   if task in [1,2,3,4,5,6,7,8] and chart.is_inside_tree():chart.toggle()
  "align":
   if check.active<0 and not armed:
    yaw=wind_angle
    physics.yaw=yaw
    craft.rotation.y=yaw
    check.ok[3]=false
    check.ok[4]=false
    check.detail="机头已调整，请复检航向与逆风"
  "warp":
   pilot.position=Vector3(470,.05,0) if pilot.position.x<200 else Vector3(3,.08,-12)
   pilot.reset_motion()
   pilot.reset_physics_interpolation()
  "sky0","sky1","sky2":climate=i
  "check0","check1","check2","check3","check4":
   if task==10 and not armed and not external and check.active<0:
    check.begin(i,craft.rotation.y)
    prompt(Voice.text("check_start",{"item":check.ITEMS[i]}))
  "vtol":mode_change()
  "home":select_task(0)
  "lab":open_lab()
  "port0","port1":
   if not links[i].enabled:ports[i]=14550+(ports[i]-14549)%10
  "link0","link1":
   if links[i].enabled or not (links[1-i].enabled and ports[i]==ports[1-i]):links[i].toggle(ports[i])
  "enter":
   if demo and state not in ["成绩","回放"]:
    select_task(0)
    return
   if not task:return
   if landed_idle:
    prompt(landing_hint())
    return
   if task>=9:
    switch_extra()
    return
   match state:
    "准备":arm()
    "飞行":finish("提前结束")
    "成绩":replay()
    "回放":
     state="成绩"
     trail.mesh=null
     craft.transform=frames[-1][0]
  "reset":reset()
  "replay":replay()
  "gps":
   if not demo and task in [1,2,3,4,5,6,7,8,9] and state not in ["成绩","回放"]:
    gps=not gps
    update_tail()
  "pause":
   if state!="回放":return
   if cursor>=frames.size()-1:
    cursor=0
    playing=true
   else:playing=not playing
  "speed":speed=speed*2 if speed<4 else .5
  "view":
   if task==11:pilot.first=not pilot.first
   else:view=(view+1)%4
  "menu":
   close_prompt_editor()
   menu="遥控" if menu=="" else ""
   if task==11:capture_walk(menu=="")
   if menu=="":
    for key in PREFS:cfg.set_value("input","flight_rules_v2" if key=="custom" else key,get(key))
    cfg.save("user://trainer.cfg")
  "quit":quit_game()
  "提示词":
   close_prompt_editor()
   menu=id
   prompt_msg=""
  "psave":save_prompt_text(prompt_input.text)
  "pdefault":default_prompt_text()
  "pcancel":close_prompt_editor()
  "preset_all":
   Voice.reset_all()
   prompt_msg="已恢复全部默认文字"
   if prompt_edit!="":
    prompt_input.text=Voice.default_text(prompt_edit)
    prompt_vars=find_prompt_vars(prompt_input.text)
  "机型","环境","遥控","显示","声音","地面站":
   close_prompt_editor()
   menu=id
   if task==11:capture_walk(false)
  "volume":
   volume=(volume+20)%120
   beep()
  "full","exclusive":
   var current=DisplayServer.window_get_mode()
   var target=DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN if id=="exclusive" else DisplayServer.WINDOW_MODE_FULLSCREEN
   if id=="full" and current in [DisplayServer.WINDOW_MODE_FULLSCREEN,DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN]:target=DisplayServer.WINDOW_MODE_WINDOWED
   elif current==target:target=DisplayServer.WINDOW_MODE_FULLSCREEN
   DisplayServer.window_set_mode(target)
   DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
  "random":
   if not external and (not judge.exam() or not armed):random_dir=not random_dir
  "earlier":hour=(hour+23)%24
  "later":hour=(hour+1)%24
  "response":response=(response+1)%3
  "device":
   device+=1
   calibration_text=""
  "cal":start_calibration()
  _:
   match id.left(1):
    "t":
     if id.begins_with("timbre"):pick_timbre(i)
     else:select_task(int(id.substr(1)))
    "p":
     if id.begins_with("pe_"):open_prompt_editor(id.substr(3))
     elif id.begins_with("pg"):
      prompt_group=clampi(int(id.substr(2)),0,Voice.GROUPS.size()-1)
      prompt_page=0
      prompt_msg=""
     elif id=="pnext":
      prompt_page+=1
      prompt_msg=""
     elif id=="pprev":
      prompt_page-=1
      prompt_msg=""
    "i","d":
     if id.begins_with("inc") or id.begins_with("dec"):tune(i,1 if id.left(1)=="i" else -1)
     elif not external and (not judge.exam() or not armed):direction=i
    "a":
     calibration_id=-1
     calibration_text=""
     axes[i]=(axes[i]+1)%10
     centers[i]=0.
    "s":signs[i]*=-1
    "m":mode=i
    "w":
     if not external and (not judge.exam() or not armed):
      wind=i

var walking_look=false
func capture_walk(enabled):
 if DisplayServer.get_name()=="headless" or "--preview" in OS.get_cmdline_user_args() or "--pv" in OS.get_cmdline_user_args():return
 if walking_look==enabled:return
 walking_look=enabled
 Input.mouse_mode=Input.MOUSE_MODE_CAPTURED if enabled else Input.MOUSE_MODE_VISIBLE
func _notification(what):
 if what==NOTIFICATION_APPLICATION_FOCUS_OUT:
  lock_hold=0.
  if walking_look:capture_walk(false)
func _input(e):
 # 鼠标移动的唯二重绘需求是“悬停到另一个按钮”（由 redraw_hud 检测）和拖动音量条；
 # 其余事件才直接标脏。
 if not e is InputEventMouseMotion:ui_dirty=true
 if prompt_edit!="":
  if e is InputEventKey and e.pressed and not e.echo and e.keycode==KEY_ESCAPE:
   close_prompt_editor()
   get_viewport().set_input_as_handled()
   return
  if e is InputEventKey and e.pressed and not e.echo and e.ctrl_pressed and e.keycode==KEY_Q:
   quit_game()
   return
  if e is InputEventMouseButton and e.pressed and e.button_index==1:
   var click=hud.get_local_mouse_position()
   for b in buttons:
    if b[0].has_point(click) and b[1] in ["psave","pdefault","pcancel","机型","环境","遥控","显示","声音","提示词","地面站","考试标准","menu","quit"]:
     act(b[1])
     get_viewport().set_input_as_handled()
     if prompt_edit!="":prompt_input.grab_focus()
     return
  return
 if task==11 and menu=="":
  if e is InputEventKey and e.pressed and not e.echo and e.keycode==KEY_TAB:
   capture_walk(not walking_look)
   return
  if walking_look and e is InputEventMouseMotion:
   pilot.look_delta(e.screen_relative)
   return
  if walking_look and e is InputEventMouseButton:
   if e.pressed and e.button_index==MOUSE_BUTTON_RIGHT:capture_walk(false)
   return
 if e is InputEventKey and e.pressed and not e.echo and e.ctrl_pressed and e.keycode==KEY_Q:
  quit_game()
  return
 if e is InputEventKey and e.pressed and not e.echo and e.keycode==KEY_F11:
  act("full")
  return
 if lab:
  if e is InputEventKey and e.pressed and e.keycode==KEY_F1:close_lab()
  return
 if e is InputEventKey and e.pressed and not e.echo:
  if e.keycode==KEY_ESCAPE:
   act("enter" if state=="回放" else "reset" if state=="成绩" else "menu")
  elif menu=="":
   match e.keycode:
    KEY_ENTER:act("enter")
    KEY_R:reset()
    KEY_C:act("view")
    KEY_SPACE:act("pause")
    KEY_M:act("chart")
    KEY_V:
     if task==10 and not external:mode_change()
 if not e is InputEventMouse:return
 var pointer=hud.get_local_mouse_position()
 if e is InputEventMouseButton and not e.pressed and e.button_index==1:mix_drag=-1
 if mix_drag>=0 and menu=="声音" and e is InputEventMouseMotion and Input.is_mouse_button_pressed(1):
  set_mix(mix_drag,(pointer.x-753.)/4.4)
  ui_dirty=true
  return
 if e is InputEventMouseButton and e.pressed and e.button_index==1:
  for b in buttons:
   if b[0].has_point(pointer):
    act(b[1])
    return
  if task==11 and menu=="":
   capture_walk(true)
   return
 if menu=="" and (state=="回放" or view==2):
  if e is InputEventMouseButton and e.pressed and e.button_index in [4,5]:zoom=clampf(zoom+(2 if e.button_index==5 else -2),7,58)
  if e is InputEventMouse and Input.is_mouse_button_pressed(1):
   if state=="回放" and abs(pointer.y-744)<22:
    cursor=clampf((pointer.x-180)/1240,0,1)*(frames.size()-1)
    playing=false
   elif e is InputEventMouseMotion:angle-=e.relative.x*.006
func test():
 wind=0
 response=1
 mode=0
 gps=true
 select_task(1)
 arm()
 sticks=[0.,0.,0.,0.]
 fly(1./60)
 for n in 1100:
  sticks[1]=1. if n<72 else 0.
  sticks[3]=1. if n>=110 and n<252 else 0.
  fly(1./60)
  if state=="成绩":break
 print("Flight integration: ",craft.position," ",state," ",reason)
 assert(state=="成绩" and reason=="完成")
 select_task(3)
 sticks=[1.,-1.,-1.,-1.]
 for n in 55:unlock(1./60)
 assert(armed)
 sticks=[0.,0.,0.,0.]
 fly(.016)
 sticks[1]=1.
 for i in 95:fly(1./60)
 assert(craft.position.y>2 and not physics.on_ground)
 for m in [true,false]:
  physics=Flight.new()
  physics.on_ground=false
  craft.position=Judge.CENTER
  for n in 200:physics.step(craft,Vector4.ZERO,m,Vector3.RIGHT*3,.016)
  print("Drift ",m," ",craft.position.x)
  assert(abs(craft.position.x)<.01 if m else craft.position.x>1.)
 for n in [1,2,3,4,5,6,7,8]:
  select_task(n)
  for i in 186:judge.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,1./60)
  assert(judge.phase==(1 if n==1 else 3 if n in [3,8] else 2))
 print("NO EXTRA HOVER PASS")
 for d in 8:
  direction=d
  wind=2
  random_dir=false
  weather(10.)
  var bag=cloth.global_basis*Vector3.LEFT
  assert((bag*Vector3(1,0,1)).normalized().dot(air.normalized())>.99)
 if not v3_test() or not extra_test() or not voice_test():
  get_tree().quit(1)
  return
 print("TEST PASS")
 get_tree().quit()
func voice_test():
 assert(Voice.TIMBRES.size()>=1)
 var seen={}
 for i in Voice.TIMBRES.size():
  var v=Voice.resolve(i)
  assert(Voice.timbre_name(i)!="")
  assert(v.pitch>0. and v.pitch<=2. and v.rate>=.5 and v.rate<=6.,"timbre pitch/rate range")
  if DisplayServer.get_name()!="headless" and Voice.available():
   assert(v.id!="" and v.matched,"timbre voice resolves")
   seen[v.id+"|%.2f|%.2f"%[v.pitch,v.rate]]=true
 if not seen.is_empty():assert(seen.size()==Voice.TIMBRES.size())
 assert(Voice.fill("甲{x}乙{p}",{"x":"1","p":2})=="甲1乙2")
 assert(Voice.fill("提前着陆，{hint}",{"hint":""})=="提前着陆")
 assert(Voice.fill("已到达中心筒，{name}开始，{tip}",{"name":"八字","tip":""})=="已到达中心筒，八字开始")
 assert(Voice.text("__missing__")=="__missing__")
 for key in Voice.PROMPTS:
  assert(typeof(Voice.PROMPTS[key])==TYPE_STRING and String(Voice.PROMPTS[key])!="",str(key))
 assert(Voice.GROUPS.size()==8)
 for g in Voice.GROUPS:
  assert(g.rows.size()>0)
  for row in g.rows:
   assert(Voice.PROMPTS.has(row[0]),str(row[0]))
   assert(Voice.note(row[0])==row[1],str(row[0]))
 var old_text=Voice.text("armed")
 var old_custom=Voice.is_custom("armed")
 assert(Voice.set_text("armed","测试解锁 {name}",false))
 assert(Voice.text("armed",{"name":"A"})=="测试解锁 A")
 assert(Voice.is_custom("armed") and not Voice.is_muted("armed"))
 # 留空 = 这一条不播报：text 返回空串、is_muted 为真，仍算已自定义
 assert(Voice.set_text("armed","   ",false))
 assert(Voice.is_custom("armed") and Voice.is_muted("armed"))
 assert(Voice.text("armed")=="" and Voice.text("armed",{"name":"A"})=="")
 assert(not Voice.set_text("__missing__","",false))
 Voice.reset_text("armed",false)
 assert(Voice.text("armed")==Voice.default_text("armed") and not Voice.is_custom("armed") and not Voice.is_muted("armed"))
 if old_custom:Voice.set_text("armed",old_text,false)
 assert(Voice.text("armed")==old_text)
 craft.rotation.y=0.
 judge.correction=Vector3.LEFT
 assert(coach(1)==Voice.text("coach_roll_left"))
 judge.correction=Vector3.BACK
 assert(coach(1)==Voice.text("coach_backward"))
 judge.yaw_delta=1.
 assert(coach(2)==Voice.text("coach_yaw_left"))
 judge.reverse=true
 judge.correction=Vector3.ZERO
 velocity=Vector3.ZERO
 assert(coach(3)==Voice.text("coach_more_backward"))
 velocity=Vector3(0,0,judge.max_speed)
 assert(coach(3)==Voice.text("coach_slow_reverse"))
 judge.reverse=false
 velocity=Vector3.ZERO
 assert(coach(3)==Voice.text("coach_more_forward"))
 print("VOICE MODULE PASS")
 return true
func preview():
 hour=14
 if "--wide" in OS.get_cmdline_user_args():
  get_window().mode=Window.MODE_WINDOWED
  await get_tree().process_frame
  get_window().size=Vector2i(1512,648)
  for i in 6:await get_tree().process_frame
 print("UI area ",get_viewport().get_visible_rect()," window ",get_window().size)

 for page in ["主页","深色","八字演示","右起八字","五边演示","跑道","地面","巡航","联动","漫游","降雨","降雪","准备","悬停","机载","环境","遥控","声音","考试标准","成绩","回放","扣分","碰撞"]:
  if page=="深色":
   dark=true
   palette()
  elif page=="八字演示":
   demonstrate(false)
   for j in 1000:demo.eight(self,1./60.)
   craft.reset_physics_interpolation()
  elif page=="右起八字":
   demonstrate(false,-1.)
   for j in 670:demo.eight(self,1./60.)
   craft.reset_physics_interpolation()
  elif page=="五边演示":
   demonstrate(true)
   demo.t=22.5
   demo.circuit(self,1./60.)
   demo.circuit(self,1./60.)
   craft.reset_physics_interpolation()
  elif page in ["降雨","降雪","漫游"]:
   select_task(11)
   climate={"降雨":1,"降雪":2,"漫游":0}[page]
   if climate:pilot.position=Vector3(27,.05,-13)
  elif page=="机载":
   select_task(10)
   check.ok.fill(true)
   physics.on_ground=false
   craft.position+=Vector3.UP*12
   craft.reset_physics_interpolation()
   armed=true
   view=3
  elif page=="碰撞":
   select_task(9)
   craft.position=Vector3(0,1.3,-14)
   craft.reset_physics_interpolation()
   crash()
   impact._process(.16)
  elif page=="联动":select_task(12)
  elif page=="巡航":
   select_task(10)
   check.ok.fill(true)
   craft.position+=Vector3(60,34,0)
   craft.rotation=Vector3(.12,-PI*.48,-.36)
   craft.reset_physics_interpolation()
   plane.cruise=true
   plane.blend=1
   plane.speed=19.
   velocity=Vector3.RIGHT*19
   armed=true
   physics.on_ground=false
  elif page=="自由飞行":select_task(9)
  elif page=="跑道":
   dark=false
   palette()
   select_task(10)
  elif page=="地面":view=0

  elif page=="准备":
   climate=0
   gps=true
   select_task(3)
   act("chart")
   print("Chart ",chart.visible," native ",not chart.is_embedded())
  elif page=="悬停":
   select_task(1)
   craft.position=Judge.CENTER
   craft.reset_physics_interpolation()
   judge.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,.02)
   phase=1
   armed=true
   released=true
   physics.on_ground=false
  elif page=="扣分":
   demonstrate(false)
   for i in 1140:demo.eight(self,1./60.)
   demo=null
   for i in 3:
    velocity=Vector3.RIGHT*3.1
    assess(1./60.)
  elif page=="成绩":
   demonstrate(false)
   for i in 4200:
    demo.eight(self,1./60.)
    if demo.finished:break
  elif page=="回放":
   replay()
   cursor=frames.size()*.69
  elif page=="装调":
   select_task(0)
   open_lab()
  elif page!="主页":menu=page
  for i in (18 if climate else 6):await get_tree().process_frame
  print(page," frame ",Engine.get_frames_per_second()," draws ",RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME))
  await RenderingServer.frame_post_draw
  if DisplayServer.get_name()!="headless":
   if page=="准备":chart.get_texture().get_image().save_png("res://../../audit/chart6.png")
   var im=get_viewport().get_texture().get_image()
   im.resize(800,roundi(800.*im.get_height()/im.get_width()))
   im.save_png("res://../../audit/"+("wide-" if "--wide" in OS.get_cmdline_user_args() else "")+page+".png")
  menu=""
  if page=="悬停":select_task(3)
 if lab:close_lab()
 get_tree().quit()

func corridor():
 var guide=get_node_or_null("Tolerance")
 if guide==null:
  guide=MeshInstance3D.new()
  guide.name="Tolerance"
  add_child(guide)
 var m=judge.vertical
 var lo=6-judge.lateral
 var hi=6+judge.lateral
 var mesh=ImmediateMesh.new()
 guide.mesh=mesh
 var mat=StandardMaterial3D.new()
 mat.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
 mat.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 mat.cull_mode=BaseMaterial3D.CULL_DISABLED
 mat.albedo_color=Color(.26,.78,1,.105)
 guide.material_override=mat
 mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
 for side in [-1,1]:
  var c=Vector3(0,Judge.BASE.y+judge.base_alt,Judge.CENTER.z)+Vector3.RIGHT*side*6
  for j in 120:
   var a=Vector3.RIGHT.rotated(Vector3.UP,j*TAU/120)
   var b=Vector3.RIGHT.rotated(Vector3.UP,(j+1)*TAU/120)
   for edge in [[lo,m,hi,m],[lo,-m,lo,m],[hi,-m,hi,m],[lo,-m,hi,-m]]:
    var p=c+a*edge[0]+Vector3.UP*edge[1]
    var q=c+b*edge[0]+Vector3.UP*edge[1]
    var r=c+a*edge[2]+Vector3.UP*edge[3]
    var s=c+b*edge[2]+Vector3.UP*edge[3]
    for v in [p,q,r,q,s,r]:mesh.surface_add_vertex(v)
 mesh.surface_end()
 guide.visible=false




func v3_test():
 custom=DEFAULTS.duplicate()
 for subject in [3,4,5,6,7,8]:
  select_task(subject)
  state="飞行"
  phase=3
  judge.errors=[0.,judge.limit(1)-.2,0.,0.]
  speech_guard(.1)
  assert(warnings[1]==(subject in [3,8]))
  judge.errors=[0.,0.,judge.limit(2)-4,0.]
  speech_guard(3.)
  assert(warnings[2]==(subject in [3,8]))
 print("VOICE POLICY PASS")
 select_task(10)
 arm()
 assert(not armed)
 air=Vector3.BACK*3
 check.begin(4,craft.rotation.y)
 for i in 100:check.step(craft,plane,air,.02)
 assert(not check.ok[4])
 air=Vector3.ZERO
 for k in 5:
  check.begin(k,craft.rotation.y)
  for i in 250:check.step(craft,plane,air,.02)
 assert(check.ready(air,craft.rotation.y))
 print("CHECKLIST PASS")
 arm()
 released=true
 sticks=[0.,1.,0.,0.]
 for n in 360:fly(1./60.)
 mode_change()
 sticks=[0.,0.,0.,0.]
 for n in 500:fly(1./60.)
 print("F350 ",craft.position," speed ",plane.speed," transition ",plane.blend)
 assert(plane.blend==1 and craft.position.x>530 and plane.speed>16.)
 mode_change()
 for n in 400:fly(1./60.)
 assert(plane.blend==0)
 select_task(9)
 arm()
 released=true
 sticks=[0.,1.,0.,0.]
 for n in 800:fly(1./60.)
 assert(craft.position.y>18 and state=="飞行" and frames.is_empty())
 select_task(7)
 tune(2,1)
 reset()
 assert(judge.heading_max==31)
 return true

func extra_test():
 var north=Judge.new()
 north.configure(8,DEFAULTS)
 for n in 186:north.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,1./60)
 assert(north.phase==3 and north.step==Judge.Step.READY,"reverse waits for nose north")
 var south=Judge.new()
 south.configure(8,DEFAULTS)
 for n in 186:south.tick(Judge.CENTER,PI,Vector3.ZERO,0,false,0,1./60)
 assert(south.phase==0 and south.step==Judge.Step.TAIL,"reverse rejects nose south")
 var ahead=Judge.new()
 ahead.configure(8,DEFAULTS)
 for n in 186:ahead.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,1./60)
 for n in 3:ahead.tick(Judge.CENTER+Vector3(0,0,-2.6),0,Vector3.FORWARD,0,false,0,1./60)
 assert(ahead.code=="20207","reverse rejects forward start")
 print("REVERSE NORTH-BACK START PASS")
 for subject in [2,3,4,5,6,8]:
  for first in [-1,1]:
   var j=Judge.new()
   j.configure(subject,DEFAULTS)
   for n in 186:j.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,1./60)
   var y=0.
   for k in (1 if j.phase==2 else 0):
    var dir=first if not k else -first
    for i in 601:
     y+=dir*TAU/600.
     j.tick(Judge.CENTER,y,Vector3.ZERO,.628*dir,false,0,1./60)
    if subject==2:break
    for i in 186:j.tick(Judge.CENTER,y,Vector3.ZERO,0,false,0,1./60)
   if subject!=2:
    assert(j.phase==3)
    for i in range(1,2883):
     var t=TAU*i/1440.
     var side=first if i<=1440 else -first
     var sign_z=1 if j.reverse else -1
     var v=Vector3(side*sin(t),0,sign_z*cos(t))*1.57
     var heading=atan2(v.x,v.z) if j.reverse else atan2(-v.x,-v.z)
     var p=Judge.CENTER+Vector3(side*6.*(1.-cos(t)),0,sign_z*6.*sin(t))
     j.tick(p,heading,v,0,false,0,1./60)
   assert(j.done=="完成",str(subject)+j.done+str(j.step))
 print("BOTH LOOPS / REVERSE / SPIN PASS")
 return true
