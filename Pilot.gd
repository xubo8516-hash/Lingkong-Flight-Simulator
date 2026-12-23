extends CharacterBody3D
var phase=0.
var breath=0.
var gait=0.
var run_weight=0.
var torso=[]
var pitch=0.
var view_yaw=0.
var view_pitch=0.
var boom=3.42
var turn_lean=0.
func look_delta(delta):
 course=wrapf(course-delta.x*.0027,-PI,PI)
 pitch=clampf(pitch-delta.y*.0027,-1.14,.93)
func reset_motion():
 velocity=Vector3.ZERO
 speed=Vector3.ZERO
 phase=0.
 gait=0.
 run_weight=0.
 turn_lean=0.
 course=-PI/2 if position.x>200 else 0.
 rotation.y=course
 pitch=0.
 view_yaw=course
 view_pitch=0.
 boom=3.42
var first=false
var speed=Vector3.ZERO
var course=0.
var world
var rig
var actor
var joints=[]
func _ready():
 collision_layer=0
 collision_mask=4
 motion_mode=CharacterBody3D.MOTION_MODE_FLOATING
 wall_min_slide_angle=0.
 safe_margin=.012
 max_slides=6
 var body=CollisionShape3D.new()
 var capsule=CapsuleShape3D.new()
 capsule.height=1.66
 capsule.radius=.275
 body.shape=capsule
 body.position.y=.89
 add_child(body)
 position=Vector3(3,.08,-12)
 actor=preload("res://Instructor.glb").instantiate()
 add_child(actor)
 actor.rotation.y=PI
 rig=actor.find_children("*","Skeleton3D",true,false)[0]
 for side in ["Left","Right"]:
  var sign_d=1. if side=="Left" else -1.
  for part in ["UpLeg","Leg","Foot","ToeBase","Shoulder","Arm","ForeArm","Hand"]:
   var idx=rig.find_bone(side+part)
   assert(idx>=0)
   var b=rig.get_bone_global_rest(idx).basis.orthonormalized().inverse()
   joints.append([idx,rig.get_bone_pose_rotation(idx),b*Vector3.RIGHT,b*Vector3.BACK,part,sign_d])
 for part in ["Hips","Spine","Spine02","Head"]:
  var index=rig.find_bone(part)
  if index<0:continue
  var inverse=rig.get_bone_global_rest(index).basis.orthonormalized().inverse()
  torso.append([index,rig.get_bone_pose_rotation(index),inverse*Vector3.UP,inverse*Vector3.RIGHT,inverse*Vector3.BACK,part])
func tick(dt):
 var d=Vector3(int(Input.is_key_pressed(KEY_D))-int(Input.is_key_pressed(KEY_A)),0,int(Input.is_key_pressed(KEY_S))-int(Input.is_key_pressed(KEY_W)))
 move_input(d,Input.is_key_pressed(KEY_SHIFT),dt)
func move_input(d,fast,dt):
 var move=d.rotated(Vector3.UP,course).normalized()
 var desired=move*(4.2 if fast else 1.65)
 var accel=17. if move.is_zero_approx() or speed.dot(desired)<0. else 12.
 speed=speed.move_toward(desired,dt*accel)
 var old=position
 if speed.length_squared()>.0001:
  velocity=speed
  move_and_slide()
  var y=world.ground(position)
  if absf(y-old.y)>.44:
   position=old
   speed=Vector3.ZERO
  else:
   position.y=y
   speed=Vector3(velocity.x,0,velocity.z)
   for i in get_slide_collision_count():
    var normal=get_slide_collision(i).get_normal()
    normal.y=0
    normal=normal.normalized()
    if speed.dot(normal)<0:speed=speed.slide(normal)
 var pace=Vector2(position.x-old.x,position.z-old.z).length()/maxf(.0001,dt)
 var smooth=1.-exp(-dt*11.)
 gait=lerpf(gait,smoothstep(.015,1.4,pace),smooth)
 run_weight=lerpf(run_weight,smoothstep(1.65,4.1,pace),smooth)
 var w=gait
 breath+=dt*2.1
 # Advance gait by the distance actually travelled, including along walls.
 phase=fposmod(phase+dt*pace/lerpf(1.31,2.28,run_weight),1.)
 var facing=rotation.y
 if first:facing=course
 elif speed.length_squared()>.025:facing=atan2(-speed.x,-speed.z)
 var diff=wrapf(facing-rotation.y,-PI,PI)
 rotation.y+=clampf(diff*(1-exp(-dt*12.)),-8.*dt,8.*dt)
 turn_lean=lerpf(turn_lean,clampf(diff,-.65,.65)*w,1.-exp(-dt*7.))
 var stride=phase*TAU
 var wave=sin(stride)
 var contact=cos(stride*2.-.28)
 var drop=w*(.051+.031*contact+.025*run_weight)
 actor.position.y=-drop+.003*sin(breath)
 actor.position.x=.027*w*wave
 var twist=.09*w*cos(stride)
 for item in torso:
  var ry=0.
  var rx=0.
  var rz=0.
  match item[5]:
   "Hips":
    ry=twist
    rz=.033*w*wave
   "Spine":
    ry=-twist*.72
    rx=.04*w+.085*run_weight+.012*sin(breath)
    rz=-.032*w*wave+.15*turn_lean
   "Spine02":
    ry=-twist*1.06+.05*turn_lean
    rx=.023*w+.05*run_weight+.006*sin(breath+.51)
   "Head":
    ry=twist*.70+clampf(wrapf(course-rotation.y,-PI,PI),-.77,.77)*.49
    rx=-.052*w-.1*run_weight+.013*sin(breath+.8)-pitch*.35
    rz=-turn_lean*.12
  rig.set_bone_pose_rotation(item[0],item[1]*Quaternion(item[2],ry)*Quaternion(item[3],rx)*Quaternion(item[4],rz))
 for side in 2:
  var u=fposmod(phase+.5*side,1.)
  var contact_time=lerpf(.55,.345,run_weight)
  var lift=clampf((u-contact_time)/(1.-contact_time),0.,1.)
  var plant=minf(1.,u/contact_time)
  var swing=sin(PI*lift)
  var reach=lerpf(1.31,2.28,run_weight)*contact_time
  var forward=(.5-plant+smoothstep(0.,1.,lift))*reach-.027
  var rise=swing*swing*(.125+.164*run_weight)*(1.3-.65*lift)
  var height=.766-(.051+.031*contact+.025*run_weight)-rise
  var length=clampf(sqrt(height*height+forward*forward),.19,.768)
  # Two-link leg solve using the instructor rig's rest lengths and knee bend.
  var hip=-(atan2(forward,height)+acos(clampf((length*length+.38*.38-.39*.39)/(.76*length),-1.,1.)))+.055
  var knee=acos(clampf((length*length-.38*.38-.39*.39)/(.76*.39),-1.,1.))-.179
  var toe=.36*smoothstep(.73,1.,plant)*(1.-smoothstep(.12,.75,lift))-.16*pow(1.-plant,2.)
  var arm=cos(u*TAU-.26)
  for j in joints.slice(side*8,side*8+8):
   var a=0.
   var r=0.
   match j[4]:
    "UpLeg":a=hip*w
    "Leg":a=knee*w
    "Foot":a=(toe-hip-knee)*w
    "ToeBase":a=-maxf(0.,toe)*w*.84
    "Shoulder":
     a=.064*arm*w+.014*sin(breath)
     r=-.035*j[5]
    "Arm":
     a=(.40+.28*run_weight)*arm*w+.017*sin(breath+.35)
     r=(-.264+.035*arm*w)*j[5]
    "ForeArm":
     a=-.11-.27*w-.59*run_weight+.13*w*sin(u*TAU+.4)
     r=-.14*j[5]
    "Hand":a=.055*w*sin(u*TAU-.75)+.012*sin(breath)
   rig.set_bone_pose_rotation(j[0],j[1]*Quaternion(j[2],a)*Quaternion(j[3],r))
 visible=not first
func frame(cam):
 var dt=clampf(get_process_delta_time(),.001,.1)
 var follow=1.-exp(-dt*42.)
 view_yaw=lerp_angle(view_yaw,course,follow)
 view_pitch=lerpf(view_pitch,pitch,follow)
 var b=Basis(Vector3.UP,view_yaw)*Basis(Vector3.RIGHT,view_pitch)
 var focus=get_global_transform_interpolated().origin+Vector3.UP*(1.64 if first else 1.31)
 var eye=focus if first else focus+b.z*3.42+Vector3.UP*.31
 if not first:
  var ray=PhysicsRayQueryParameters3D.create(focus,eye,4)
  var hit=get_world_3d().direct_space_state.intersect_ray(ray)
  var distance=focus.distance_to(eye)
  var target=maxf(.1,focus.distance_to(hit.position)-.16) if hit else distance
  boom=minf(target,lerpf(boom,target,1.-exp(-dt*9.)))
  eye=focus+(eye-focus).normalized()*boom
 cam.global_transform=Transform3D(b,eye)
 cam.position.y=maxf(position.y+.24,cam.position.y)
 cam.fov=(73 if first else 56)+run_weight*3.
