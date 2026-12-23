extends RefCounted
const BASE=Vector3(470,.40,0)
var cruise=false
var blend=0.
var throttle=.68
var speed=0.
var roll=0.
var pitch=0.
var surfaces=[]
var push
var props=[]
func bind(model):
 for id in ["Aileron_L","Aileron_R","Ruddervator_L","Ruddervator_R"]:
  var node=model.find_child(id,true,false)
  surfaces.append([node,node.basis])
 for id in ["Rotor_FL","Rotor_FR","Rotor_AL","Rotor_AR"]:props.append(model.find_child(id,true,false))
 push=model.find_child("Pusher",true,false)
var motor_thrust=[]
var speeds=[0.,0.,0.,0.]
func animate(dt,raw,rpm,inspection=false):
 var deflect=1. if inspection or blend>=.999 else 0.
 var angles=[-raw.z,raw.z,-raw.w-raw.x,-raw.w+raw.x]
 for i in 4:
  var a=surfaces[i]
  a[0].basis=a[1]*Basis(Vector3.RIGHT,.4*deflect*clampf(angles[i],-1,1))
  var sign_spin=1. if i in [0,3] else -1.
  var adjust=0. if inspection or motor_thrust.is_empty() else sqrt(motor_thrust[i])-1.
  speeds[i]=rpm*(1.-blend)*clampf(1.+adjust,.45,1.55)
  props[i].rotate_object_local(Vector3.UP,dt*speeds[i]*sign_spin)
 push.rotate_object_local(Vector3.UP,dt*rpm*blend*(.5+throttle))
func tick(body,fc,raw,air,dt):
 if not cruise and blend<=0:
  fc.use_motors=true
  fc.step(body,raw,true,air,dt)
  motor_thrust=fc.motors
  speed=maxf(0.,fc.velocity.dot(Vector3.FORWARD.rotated(Vector3.UP,fc.yaw)))
  roll=-body.rotation.z
  pitch=body.rotation.x
  return
 blend=move_toward(blend,1. if cruise else 0.,dt*.19)
 throttle=clampf(throttle+raw.y*dt*.4,.14,1.)
 speed=move_toward(speed,(7.+throttle*19.)*blend,dt*(4.2 if cruise else 5.))
 roll=lerpf(roll,raw.z*blend*.91,1-exp(-dt*3.5))
 pitch=lerpf(pitch,-raw.w*blend*.40,1-exp(-dt*3.))
 fc.rate=-(9.81*tan(roll)/maxf(speed,8.)+raw.x*.28)*blend
 fc.yaw+=fc.rate*dt
 var forward=Vector3.FORWARD.rotated(Vector3.UP,fc.yaw)
 var sink=maxf(0,10.-speed)*.52 if blend>.95 else 0.
 var target=forward*speed*cos(pitch)+Vector3.UP*(speed*sin(pitch)-sink)+air*blend
 fc.velocity=fc.velocity.lerp(target,1-exp(-dt*3))
 body.position+=fc.velocity*dt
 body.rotation=Vector3(pitch,fc.yaw,-roll)
 if blend==0.:
  fc.anchor=body.position
  fc.command=Vector4.ZERO
  fc.tilt=Vector3.ZERO
  fc.braking=true
 if body.position.y<=fc.floor_y:
  fc.touchdown_speed=maxf(0.,-fc.velocity.y)
  body.position.y=fc.floor_y
  fc.on_ground=true
  fc.velocity=Vector3.ZERO
  cruise=false
  blend=0.

