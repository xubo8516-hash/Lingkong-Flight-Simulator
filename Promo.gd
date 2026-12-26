extends SceneTree
# Capture on the game's timeline with a fixed virtual camera and a separate titling layer.
const ORDER=[0,15,14,2,3,4,1,5,6,7,8,9,10,11,12,13,16]
const TIMES=[0,3,6,11,14,17,20,25,28,34,38,41,45,50,57,61,65,68]
var seq=0
var route=[]
var slider
const COPY=[
 [],["T1600S","从地面起飞","六旋翼  /  GPS 与姿态模式自由切换"],
 ["CONTROL","双杆校准","查看杆位与通道值","切换三种手型"],
 ["WEATHER","风从哪里来","选择来风方向","调节风力与时间"],
 ["EXPLORE","走进训练场","鼠标环视  /  第一、第三人称切换"],
 ["TRAINING   /   4×","原地自旋","以起转点为中心，观察航向与偏移"],
 ["AUTO  /  10×","水平八字","从交点向北飞，左圈或右圈均可先飞"],
 ["REPLAY   /   快进","三维复盘","拖动时间轴，逐段查看飞行误差"],
 ["ASSESSMENT","自定义考核","设置航向与高度容差","调整限速与检查项"],
 ["PREFLIGHT   /   加速演示","起飞前检查","依次验证五项，全部通过后解锁"],
 ["F350","五边航线","固定翼巡航  /  跟随视角观察转弯坡度"],
 ["LANDING","垂直降落","脚架触地后，油门拉到底保持 3 秒锁桨"],
 ["WKDES  /  UDP 8810","华科尔地面站","在地面站规划、写入并启动多旋翼航线"],
 ["MP  /  UDP 14550","Mission Planner","地面站执行任务，模拟器同步位置与姿态"],
 ["F450","三维拆解","分离 14 组部件，单独观察电机结构"],
 ["LINGKONG","凌空飞行模拟器","从认识机身结构，到独立完成飞行任务"],[]]
const C=Color("60edcf")
const D=Color("061526")
var g
var ui=Control.new()
var cut=0
var t=0.
var dur=0.
var still
var outdir="res://../../audit/"
func _initialize():
 run.call_deferred()
func run():
 still="--stills" in OS.get_cmdline_user_args()
 g=load("res://Exam.tscn").instantiate()
 root.add_child(g)
 g.set_process(false)
 g.set_physics_process(false)
 g.set_process_input(false)
 g.voice=false
 g.volume=0.
 g.dark=true
 g.palette()
 g.random_dir=false
 g.gps=true
 g.hour=13
 g.climate=0
 g.mode=0
 g.craft.physics_interpolation_mode=Node.PHYSICS_INTERPOLATION_MODE_OFF
 g.pilot.physics_interpolation_mode=Node.PHYSICS_INTERPOLATION_MODE_OFF
 var layer=CanvasLayer.new()
 layer.layer=24
 root.add_child(layer)
 layer.add_child(ui)
 ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 ui.draw.connect(paint)
 await process_frame
 g._process(.033)
 await process_frame
 print("PV ",root.size," ",ui.size)
 for k in COPY.size():
  seq=k
  cut=ORDER[k]
  dur=TIMES[k+1]-TIMES[k]
  setup()
  if cut==14:
   for warm in 3:await process_frame
  for n in int(dur*30):
   t=n/30.
   advance()
   g.update_tail()
   if still and n!=roundi(dur*16) and n!=int(dur*30)-8 and not (cut==14 and n%6==0):continue
   g.until=0.
   g.field.update(g.cam,g.get_node("Sun"),g.get_node("Environment").environment,g.climate,g.air)
   g.hud.queue_redraw()
   ui.queue_redraw()
   await RenderingServer.frame_post_draw
   var im=root.get_texture().get_image()
   if still:
    if n!=roundi(dur*16) and n!=int(dur*30)-8:
     await process_frame
     continue
    im.resize(800,450,Image.INTERPOLATE_LANCZOS)
    im.save_png(outdir+"story%d%s.png"%[k,"" if n==roundi(dur*16) else "b"])
   elif im.save_jpg(outdir+"pvframes/f%04d.jpg"%(TIMES[k]*30+n),.965)!=OK:
    quit(3)
    return
   await process_frame
  print("PV CUT ",cut," ",g.state," ",g.reason)
 quit()
func setup():
 if g.lab:g.close_lab()
 g.menu=""
 g.hud.scale=Vector2.ONE
 g.hud.position=Vector2.ZERO
 g.hud.visible=cut in [2,3,5,7,8,9,10,12,15]
 g.get_node("Tolerance").visible=cut==7
 g.wind=0
 g.air=Vector3.ZERO
 if cut in [2,3,8]:
  g.select_task(9)
  g.menu={2:"遥控",3:"环境",8:"考试标准"}[cut]
  g.hud.scale=Vector2.ONE*.765
  g.hud.position=Vector2(354,105)
  return
 match cut:
  0,1,16:g.select_task(9)
  15:
   g.select_task(0)
   g.camera(.03)
  14:
   g.open_lab()
   g.lab.switch(1)
   g.lab.set_process(false)
   slider=g.lab.ui.find_children("*","HSlider",true,false)[0]
   g.lab.stage.span=.91
  12:
   g.select_task(12)
   g.view=1
  13:
   g.select_task(10)
   var log_file=FileAccess.open(outdir+"mpCircuit8.log",FileAccess.READ)
   while not log_file.eof_reached():
    var line=log_file.get_line()
    if line.begins_with("flight true true #"):
     var fields=line.get_slice("(",1).get_slice(")",0).split(",")
     route.append([Vector3(float(fields[0]),float(fields[1]),float(fields[2])),int(line.get_slice("#",1).left(1))])
   log_file.close()
  4:
   g.select_task(11)
   g.pilot.position=Vector3(3,.08,-11)
   g.pilot.reset_motion()
   g.pilot.first=false
  5:
   g.gps=true
   g.sticks.fill(0.)
   g.select_task(2)
   g.arm()
   g.released=true
   g.physics.on_ground=false
   g.craft.position=g.Judge.CENTER+Vector3(.6,0,0)
   g.assess(1./60.)
  6:
   g.demonstrate(false)
   for i in 40:g.demo.eight(g,1./60.)
  7:
   g.replay()
   g.speed=2.
  9:g.select_task(10)
  10:
   g.demonstrate(true)
   g.demo.t=20.5
   g.rpm=80.
  11:
   g.demo.t=95.1
   g.physics.on_ground=false
   g.demo.circuit(g,1./60.)
   g.rpm=80.
func shot(eye,aim,lens):
 g.cam.position=eye
 g.cam.look_at(aim,Vector3.UP)
 g.cam.fov=lens
func advance():
 var p=g.craft.position
 match cut:
  1:
   p.y=.40+1.5*smoothstep(.28,2.75,t)
   g.craft.position=p
   var close=smoothstep(1.,3.,t)
   g.gps=t<3.38
   shot(p+Vector3(2.4,.98-.67*minf(t,3.)/3.,1.85).rotated(Vector3.UP,-.35*minf(t,3.)).lerp(Vector3(.06,.254,1.24),close),p+Vector3.UP*.22*close,35.-14.*close)
  15:
   shot(Vector3(2.85-t*.15,1.22,-8.55),Vector3(-.53,.52,-9.26),43.)
  14:
   if t<3.2:
    slider.value=100.*smoothstep(.24,2.81,t)
    g.lab.stage.yaw=.43+t*.19
   elif g.lab.selected<0:
    g.lab.choose(11)
    g.lab.primary()
    g.lab.stage.goal=.074
   else:g.lab.stage.yaw+=.009
   g.lab._process(1./30.)
  12:
   shot(p+Vector3(1.9,1.05,2.6).rotated(Vector3.UP,-t*.21),p+Vector3.LEFT*.27,39.)
  13:
   var a=6.+t*3.6
   var i=int(a)
   var b=route[i][0].cubic_interpolate(route[i+1][0],route[i-1][0],route[i+2][0],a-i)
   var tangent=route[i][0].cubic_interpolate(route[i+1][0],route[i-1][0],route[i+2][0],a-i+.01)-b
   p=g.origin()+b
   g.craft.position=p
   g.craft.rotation=Vector3(asin(tangent.normalized().y),atan2(-tangent.x,-tangent.z),.26*sin(PI*clampf((a-7.)/5.,0.,1.)))
   g.plane.blend=1.
   g.plane.animate(1./30.,Vector4.ZERO,80.)
   shot(p+Vector3(1.4,1.6,5.7).rotated(Vector3.UP,g.craft.rotation.y),p,43.)
  2:
   g.sticks=[sin(t*3.5)*.78,sin(t*4.)*.72,cos(t*4.5)*.74,sin(t*3.)*.88]
   g.mode=mini(2,int(t))
  3:
   g.wind=1+int(t*.85)
   g.direction=int(t*2.5)
  4:
   g.pilot.first=t>1.92
   g.mode=0
   g.pilot.look_delta(Vector2(-4.*sin(t*1.8),.64))
   g.pilot.move_input(Vector3.FORWARD,false,1./30.)
   g.pilot.frame(g.cam)
  5:
   for i in 8:
    g.yaw-=deg_to_rad(30.)/60.
    g.rate=-deg_to_rad(30.)
    g.craft.rotation.y=g.yaw
    g.sticks[0]=.65
    g.assess(1./60.)
   shot(p+Vector3(1.3,1.35,3.5),p,39.)
  6:
   for i in 20:
    if not g.demo.finished:g.demo.eight(g,1./60.)
   shot(Vector3(0,25,-15),Vector3(0,1.6,-17.4),42.)
  7:
   g.cursor=clampf(.18+t*2./59.23+smoothstep(.65,2.,t)*.56,0.,1.)*(g.frames.size()-1)
   var f=g.frames[int(g.cursor)]
   g.craft.transform=f[0]
   g.velocity=f[1]
   g.rate=f[2]
   g.errors=f[3]
   g.progress=f[5]
   g.clock=f[6]
   g.sticks=f[7]
   g.phase=f[8]
   var offset=Vector3(-10.+t*3.,12.,17.).normalized()*25.
   shot(g.Judge.CENTER+offset,g.Judge.CENTER-Vector3(2.6,.5,0),44.)
  8:g.custom[2]=30. if t<1.5 else 25.
  9:
   for i in 7:
    if g.check.active<0 and g.check.ok.has(false):g.check.begin(g.check.ok.find(false),g.craft.rotation.y)
    g.check.step(g.craft,g.plane,g.air,1./60.)
   var offset=Vector3(-3.7,2.55,2.8).rotated(Vector3.UP,.24*t)
   shot(p+offset,p-offset.normalized().cross(Vector3.UP)*.58,42.)
  10:
   for i in 2:g.demo.circuit(g,1./60.)
   p=g.craft.position
   shot(p+Vector3(.0,1.28,5.1).rotated(Vector3.UP,g.yaw),p+Vector3.UP*.11,45.)
  11:
   for i in 2:
    if not g.demo.finished:g._physics_process(1./60.)
   p=g.craft.position
   shot(p+Vector3(3.,1.16,3.8).rotated(Vector3.UP,-t*.14),p+Vector3.UP*.12,38.)
 if cut in [1,5,6,7]:
  for i in g.rotors.size():g.rotors[i].rotate_object_local(Vector3.UP,(1. if i%2 else -1.)*.94)
func label(x,y,words,size,col=Color.WHITE,width=-1):
 ui.draw_string(g.font,Vector2(x,y),words,HORIZONTAL_ALIGNMENT_CENTER if width>0 else HORIZONTAL_ALIGNMENT_LEFT,width,size,col)
func rect(x,y,w,h,color):
 ui.draw_rect(Rect2(x,y,w,h),color)
func trace(points,c,width):
 if points.size()>1:
  ui.draw_polyline(points,Color(c,.19),width+7.,true)
  ui.draw_polyline(points,c,width,true)
func brand():
 rect(0,0,1600,900,D)
 var e=smoothstep(.65,1.55,t) if cut==0 else smoothstep(0.,.72,t)
 var center=Vector2(800,422)
 for i in 34:
  var v=i/34.
  ui.draw_circle(center,1080.-v*855.,Color(.06,.49,.87,.014))
 for i in 26:
  rect(i*64-32,0,1,900,Color("7fbee10c"))
  if i<15:rect(0,i*64-30,1600,1,Color("7fbee10c"))
 for s in [-1,1]:
  var radius=160.+e*65.
  var ring=center+Vector2(s*radius,0)
  for r in [radius-38.,radius,radius+38.]:
   ui.draw_arc(ring,r,0,TAU,140,Color(C,.13),1.5,true)
  for k in 64:
   var n=Vector2.RIGHT.rotated(TAU*k/64.)
   ui.draw_line(ring+n*(radius+41),ring+n*(radius+(50 if k%4==0 else 45)),Color(C,.28),1.6,true)
  var points=PackedVector2Array()
  for i in int(170*smoothstep(.0,1.14,t))+1:
   points.append(ring+Vector2(-s*radius,0).rotated(s*i*TAU/170.))
  if e<1:
   trace(points,Color(C,1.-e),3.)
   ui.draw_circle(points[-1],7.,Color(Color.WHITE,1.-e))
 if e>.001:
  var w=480.+(1.-e)*62.+t*4.
  var tex=g.white_logo
  var box=Rect2(800-w*.5,387-w*.15,w*e,w*.3)
  ui.draw_texture_rect_region(tex,box,Rect2(0,0,tex.get_width()*e,tex.get_height()),Color(Color.WHITE,e))
  if e<.99:rect(box.end.x,box.position.y,2,box.size.y,Color(C,1.-e))
  label(0,543,"无 人 机 飞 行 模 拟 器",32,Color(Color.WHITE,e*e),1600)
  label(0,591,"L I N G K O N G     /     F L I G H T    S I M U L A T O R",16,Color(C,e*e),1600)
  rect(800-106*e,631,212*e,2,C)
func paint():
 if cut in [0,16]:brand()
 else:
  var v=COPY[cut]
  var f=1.-smoothstep(.05,.55,t)
  if cut in [2,3,8]:
   rect(0,0,350,900,D)
   rect(350,0,1250,100,D)
   rect(350,800,1250,100,D)
   ui.draw_texture_rect(g.white_logo,Rect2(42,54,158,47),false)
   rect(45,303,54,4,C)
   label(45,354,v[0],20,C)
   label(43,425+f*20,v[1],43)
   label(45,497,v[2],23,Color("c2d8e8"))
   label(45,540,v[3],23,Color("c2d8e8"))
   rect(45,794,247,2,Color("24506c"))
   rect(45,794,247*t/dur,2,C)
  else:
   if cut==6:
    var pts=PackedVector2Array()
    for i in range(0,g.frames.size(),5):pts.append(g.cam.unproject_position(g.frames[i][0].origin))
    trace(pts,Color("ffc862"),4.)
    var head=g.cam.unproject_position(g.craft.position)
    ui.draw_arc(head,23,0,TAU,60,Color.WHITE,2.5,true)
    label(782,62,"N",24,Color.WHITE,36)
   if cut==13:
    var path=PackedVector2Array()
    var center=Vector2(1292,230)
    var a=6.+t*3.6
    rect(998,46,551,347,Color("061526ed"))
    label(1030,95,"F350   /   MP 联调轨迹重建",24)
    for row in route:
     path.append(center+Vector2(row[0].x,row[0].z+108.)*.73)
    ui.draw_polyline(path,Color("567589"),2.,true)
    var part=path.slice(0,int(a)+1)
    var now=g.craft.position-g.origin()
    part.append(center+Vector2(now.x,now.z+108.)*.73)
    trace(part,C,3.)
    ui.draw_circle(part[-1],8.,Color.WHITE)
    label(1030,363,"航段  %02d          相对高度  %.1f m"%[route[int(a)][1],now.y],21,C)
   if cut==12:
    ui.draw_rect(Rect2(403,15,195,52),C,false,3.,true)
   if cut==1 and t>2.42:
    rect(1045,75,490,78,Color("061526e8"))
    ui.draw_circle(Vector2(1090,114),12.,Color("558bff") if g.rear_blue else C)
    label(1122,124,"姿态模式    /    蓝色尾灯" if g.rear_blue else "GPS 模式    /    绿色尾灯",27)
   var left=1010 if cut in [5,7,9,10,15] else 56
   var y=552 if cut in [7,9,10] else 706
   if cut==15:y=101
   if cut==7:y=95
   if cut==5:y=480
   if cut==6:y=738
   if cut==12:y=482
   if cut==14:y=658
   var x=left-f*42.
   var wide=600 if cut==11 else 520
   rect(x,y,wide,139,Color("061526df"))
   rect(x,y,5,139,C)
   label(x+28,y+34,"%02d    /    "%seq+v[0],17,C)
   label(x+26,y+81,v[1],35)
   label(x+28,y+119,v[2],21,Color("e0edf6"))
   if cut==11:
    var a=1. if g.demo.finished else g.lock_hold/3.
    rect(x+wide-117,y+24,87,6,Color("496379"))
    rect(x+wide-117,y+24,87*a,6,C)
    label(x+wide-143,y+79,"已锁桨" if g.demo.finished else "%.1f s"%(a*3.),25,C,132)
 var dim=1.-minf(smoothstep(0.,.18,t),smoothstep(0.,.64 if cut==16 else .18,dur-t))
 if dim>0:rect(0,0,1600,900,Color(D,dim))
