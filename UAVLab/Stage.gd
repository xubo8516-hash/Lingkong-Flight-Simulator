extends SubViewportContainer
const airframe=preload("res://UAVLab/Build.gd")
var lab
var scene=SubViewport.new()
var model=airframe.new()
var plane=model.assemble()
var parts=plane.get_node("Components")
var cam=Camera3D.new()
var origin={}
var marked=[]
var glow=StandardMaterial3D.new()
var yaw=.55
var pitch=.44
var span=.89
var goal=.89
var center=Vector3.ZERO
var target=Vector3.ZERO
var spread=0.
var amount=0.
var drag_start
var moved=false
var touch={}
var floor_mesh
func _ready():
 # The lab animates in _process rather than physics steps.
 physics_interpolation_mode=Node.PHYSICS_INTERPOLATION_MODE_OFF
 stretch=true
 add_child(scene)
 scene.own_world_3d=true
 scene.transparent_bg=true
 scene.msaa_3d=Viewport.MSAA_4X
 scene.add_child(plane)
 cam.physics_interpolation_mode=Node.PHYSICS_INTERPOLATION_MODE_OFF
 scene.add_child(cam)
 cam.near=.002
 cam.far=7
 cam.projection=Camera3D.PROJECTION_ORTHOGONAL
 cam.current=true
 var env=Environment.new()
 env.background_mode=Environment.BG_COLOR
 env.background_color=Color(0,0,0,0)
 env.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR
 env.ambient_light_color=Color("e9efff")
 env.ambient_light_energy=.65
 cam.environment=env
 for a in [[-53,-32,.82],[-26,146,.55],[-17,55,.23]]:
  var sun=DirectionalLight3D.new()
  scene.add_child(sun)
  sun.rotation_degrees=Vector3(a[0],a[1],0)
  sun.light_energy=a[2]
  sun.light_specular=.55
  sun.shadow_enabled=a[2]>.8
  sun.directional_shadow_max_distance=2.1
  sun.directional_shadow_mode=DirectionalLight3D.SHADOW_ORTHOGONAL
  sun.shadow_bias=.28
  sun.shadow_normal_bias=.8
 floor_mesh=MeshInstance3D.new()
 floor_mesh.mesh=PlaneMesh.new()
 var m=StandardMaterial3D.new()
 m.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
 m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 var tex=GradientTexture2D.new()
 tex.gradient=Gradient.new()
 tex.gradient.colors=PackedColorArray([Color(.12,.21,.34,.23),Color(.14,.24,.38,.073),Color(.19,.27,.35,0)])
 tex.gradient.offsets=PackedFloat32Array([0,.4,1])
 tex.fill=GradientTexture2D.FILL_RADIAL
 tex.fill_from=Vector2(.5,.5)
 tex.fill_to=Vector2(1,.5)
 tex.width=256
 tex.height=256
 m.albedo_texture=tex
 floor_mesh.material_override=m
 floor_mesh.scale=Vector3(.39,1,.34)
 floor_mesh.position.y=-.154
 scene.add_child(floor_mesh)
 glow.albedo_color=Color(.03,.49,1,.38)
 glow.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
 glow.emission_enabled=true
 glow.emission=Color(.04,.31,.74)
 glow.emission_energy_multiplier=.65
 for n in parts.get_children():
  origin[n]=n.transform
  if str(n.name).begins_with("Harness"):continue
  for child in n.get_children():origin[child]=child.transform
 pose()
func get_part(id):return parts.get_node(str(id))
func screen(n,offset=Vector3.ZERO):
 return cam.unproject_position(n.to_global(offset))
func pose():
 var dir=Vector3(sin(yaw)*cos(pitch),sin(pitch),cos(yaw)*cos(pitch))
 cam.position=center+dir*1.55
 cam.look_at(center)
 cam.size=span
 cam.h_offset=-.046*span*size.x/maxf(1,size.y)
 cam.v_offset=.017*span
 cam.force_update_transform()
func focus(at,width,az=.53,el=.49):
 target=at
 goal=width
 yaw=az
 pitch=el
func reset():
 clear_mark()
 plane.rotation=Vector3.ZERO
 for n in origin:
  n.transform=origin[n]
  n.visible=true
 model.power_state(true)
 spread=0.
 amount=0.
 floor_mesh.visible=true
 focus(Vector3.ZERO,.89)
func isolate(ids):
 for n in parts.get_children():n.visible=n.name in ids
 floor_mesh.visible=false
func mark(n):
 for a in n.find_children("*","MeshInstance3D",true,false):
  a.material_overlay=glow
  marked.append(a)
 if n is MeshInstance3D:
  n.material_overlay=glow
  marked.append(n)
func clear_mark():
 for a in marked:a.material_overlay=null
 marked.clear()
func setup():
 reset()
 var station=lab.station_ui
 var pending=station.index-10 if lab.mode==5 and station.index in [15,16,17,18] else -1
 model.configure(station.fc,station.loom.applied,pending if station.inverted else -1,pending)
 var key=lab.topic*10+lab.step
 if lab.mode==0:
  match key:
   0:
    isolate(["Prop4"])
    get_part("Prop4").rotation.y=-.14
    focus(get_part("Prop4").position*.001,.36,.18,.57)
   1:focus(Vector3(0,.008,0),.85,.47,.44)
   10,11:
    isolate(["Motor4"])
    var m=get_part("Motor4")
    if key==10:
     m.get_node("Bell").position.y=47
     m.get_node("Bearing17").position.y=31
     m.get_node("Bearing5").position.y=-8
     m.get_node("Clip").position.y=-14
     m.get_node("Shaft").position.y=18
     m.get_node("Stator").position.y=15
     focus(m.position*.001+Vector3.UP*.019,.099,.65,.30)
    else:
     m.get_node("Bell").position.y=28
     focus(m.position*.001+Vector3.UP*.015,.063,.55,.36)
   20,21,22:
    isolate(["ESC4","Motor4"])
    focus(get_part("ESC4").position*.001+Vector3(.011,.01,-.011),.265,.62,.98)
   30:
    isolate(["LiPo"])
    var b=get_part("LiPo")
    for n in b.get_children():
     n.visible=n.name.begins_with("Cell")
     if n.visible:n.position.y*=2.9
    focus(b.position*.001,.207,.96,.33)
   31,32:
    isolate(["LiPo","PowerModule","Deck1","ESC1","ESC2","ESC3","ESC4"])
    focus(Vector3(-.016,-.013,.008),.49,-.21,1.08)
   40:
    isolate(["Controller"])
    var f=get_part("Controller")
    for i in 4:
     var chip=f.get_node("IMU"+str(i))
     chip.position.y=30
     chip.position.x*=1.5
     chip.position.z*=1.5
    focus(f.position*.001+Vector3.UP*.012,.158,.42,.68)
   41,42:focus(Vector3.ZERO,.93,0,.32)
   50:focus(Vector3.UP*.07,1.05,.55,.41)
   51:focus(Vector3.ZERO,1.03,0,1.54)
 elif lab.mode in [1,2]:
  floor_mesh.visible=false
  spread=lab.explosion
  focus(Vector3.ZERO,1.27,.43,.4)
  if lab.selected>=0:
   for n in parts.get_children():
    if n.get_meta("group")==lab.selected:mark(n)
 elif lab.mode==3:lab.practice_pose()
 for v in 3:get_part("Controller/Board"+str(v)).visible=lab.station_ui.fc==v
 get_part("Transmitter").visible=lab.mode in [4,5]
 if lab.mode==4:focus(Vector3(-.036,0,0),.822,.15,.64)
 if lab.mode==5:
  floor_mesh.hide()
  lab.station_ui.arrange(lab)
 if lab.mode==6:focus(Vector3.ZERO,.97,.25,.45)
 if not lab.started:
  center=target
  span=goal
 pose()
func single(idx):
 var ids=[]
 for n in parts.get_children():
  if n.get_meta("group")==idx:ids.append(n.name)
 isolate(ids)
 spread=0
 var n=get_part(ids[0])
 var at=n.position*.001
 if idx in [1,3,4,10,11,12]:
  isolate([ids[-1]])
  n=get_part(ids[-1])
  at=n.position*.001
  if idx in [1,3,4]:at=n.to_global(Vector3(128,-56 if idx==3 else 0,0))
 if idx==13:
  focus(Vector3(-.024,-.028,.038),.308,PI,-1.21)
  clear_mark()
  return
 if idx==14:at+=Vector3(0,-.005,.019)
 focus(at,[.24,.35,.31,.29,.35,.145,.19,.19,.048,.046,.38,.072,.204,.31,.132][idx],.5,.54)
 clear_mark()
func update_model(dt):
 var k=1-exp(-dt*10)
 center=center.lerp(target,k)
 span=lerpf(span,goal,k)
 if lab.orbit:yaw+=dt*.29
 if lab.mode in [1,2]:
  amount=lerpf(amount,spread,k)
  for n in parts.get_children():
   n.position=origin[n].origin+n.get_meta("explode")*amount
   if n.get_meta("group")==4:
    for s in n.get_children():s.position=origin[s].origin+s.get_meta("split")*amount
 if lab.mode==0:
  var key=lab.topic*10+lab.step
  if key in [1,11,20,21,22,31,32,41,42]:
   for j in 4:
    var m=get_part("Motor"+str(j+1))
    var p=get_part("Prop"+str(j+1))
    var r=lab.phase*TAU/7*(1 if j%2==0 else -1)
    p.rotation.y=origin[p].basis.get_euler().y+r
    m.get_node("Bell").rotation.y=r
  if key in [41,42]:plane.rotation.z=-deg_to_rad(lab.roll)
  if key==51:plane.rotation.y=-deg_to_rad(lab.value)
  if key in [21,11]:
   clear_mark()
   var s=posmod(int(floor(lab.phase*6)),6)
   var pair=[[0,3],[0,5],[2,5],[2,1],[4,1],[4,3]][s]
   if key==21:
    for i in pair:mark(get_part("ESC4/FET"+str(i)))
   else:
    for i in 12:
     if i%3 in [int(pair[0]/2),int(pair[1]/2)]:mark(get_part("Motor4/Stator/Coil"+str(i)))
 pose()
func pick(pos):
 var a=cam.project_ray_origin(pos)
 var b=a+cam.project_ray_normal(pos)*4
 var station=lab.station_ui
 if lab.mode==5 and station.index in [15,16,17,18] and parts.get_node("Controller").visible:
  # The plug sits closer to the camera than any pin. Hit-test its housing first.
  var pending=get_part("Harness"+str(station.index-10))
  if pending.visible:
   var tf=pending.get_node("ServoPlug").global_transform.affine_inverse()
   var bounds=AABB(Vector3(-1.27,-4.1,-5),Vector3(2.54,8.25,12))
   if bounds.intersects_segment(tf*a,tf*b)!=null:return pending
  # Project the channel centres, including pins hidden behind neighbouring leads.
  var bank=get_part("Controller/Board"+str(station.fc)+"/PWM_Bay")
  var pin=bank.to_local(a)
  var ray=bank.to_local(b)-pin
  if ray.z<-.001:
   var p=pin-ray*(pin.z+1.4)/ray.z
   if absf(p.y)<4.3:
    for j in 4:
     if absf(p.x-model.pwm_x(station.fc,model.PWM_ORDER[j]))<1.27:
      return get_part("Harness"+str(5+j))
 var best=99.
 var hit=null
 for n in parts.get_children():
  if not n.visible:continue
  for m in n.find_children("*","MeshInstance3D",true,false):
   if not m.is_visible_in_tree():continue
   var t=m.global_transform.affine_inverse()
   var pt=m.get_aabb().intersects_segment(t*a,t*b)
   if pt==null:continue
   var d=a.distance_to(m.to_global(pt))
   if d<best:
    best=d
    hit=m if lab.mode==5 and lab.station_ui.index==6 and m.name in ["BATPlus","BATMinus"] else n
 return hit
func _gui_input(e):
 if e is InputEventScreenTouch:
  if e.pressed:touch[e.index]=e.position
  else:touch.erase(e.index)
 if e is InputEventScreenDrag and touch.size()==2:
  var prev=touch.values()[0].distance_to(touch.values()[1])
  touch[e.index]=e.position
  goal=clampf(goal*prev/maxf(touch.values()[0].distance_to(touch.values()[1]),1),.023,2.5)
  moved=true
 if e is InputEventMouseButton:
  if e.button_index in [4,5] and e.pressed:goal=clampf(goal*(.885 if e.button_index==4 else 1.13),.023,2.5)
  if e.button_index in [1,2,3]:
   if e.pressed:
    moved=false
    drag_start=e.position
   elif drag_start!=null:
    if not moved and e.button_index==1:lab.picked(pick(e.position))
    drag_start=null
 if e is InputEventMouseMotion and drag_start!=null and e.button_mask and touch.size()<2:
  if drag_start.distance_to(e.position)>3:moved=true
  if moved:
   if e.button_mask&1:
    yaw-=e.relative.x*.009
    pitch=clampf(pitch+e.relative.y*.009,-1.55,1.55)
   else:target+=(-cam.basis.x*e.relative.x+cam.basis.y*e.relative.y)*span/size.y

