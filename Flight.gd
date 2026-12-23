extends RefCounted
# World axes are east, up, south. Commands are yaw, lift, roll, pitch.
var profile=1
var velocity=Vector3.ZERO
var tilt=Vector3.ZERO
var command=Vector4.ZERO
var yaw=0.
var rate=0.
var anchor=Vector3.ZERO
var braking=false
var on_ground=true
var touchdown_speed=0.
var was_gps=false
var floor_y=.40
var motors=[]
var use_motors=false

func step(body,raw,gps,air,dt):
 var p=body.position
 var curve=[.52,.36,.18][profile]
 var expo=raw*(1.-curve)+raw*raw*raw*curve
 command=command.lerp(expo,1-exp(-dt*[7.,10.,15.][profile]))
 var climb=command.y*(1.65 if command.y>0 else 1.15)
 if on_ground:
  if climb<.08:return
  on_ground=false
  anchor=p
  braking=false
 rate=lerpf(rate,-command.x*deg_to_rad([36.,48.,65.][profile]),1-exp(-dt*6))
 yaw+=rate*dt
 var stick=Vector3(command.z,0,-command.w).limit_length().rotated(Vector3.UP,yaw)
 var horiz=velocity*Vector3(1,0,1)
 var slip=air-horiz
 var drag=slip*(.13+.018*slip.length())
 var requested=stick*[3.1,3.5,4.2][profile]
 if gps:
  var desired=stick*3.2
  if stick.length()>.025:
   braking=true
  else:
   if braking or not was_gps:
    anchor=p+horiz*.56
    braking=false
   desired=((anchor-p)*Vector3(1,0,1)*1.45).limit_length(2.0)
  requested=((desired-horiz)*2.35-drag).limit_length(3.9)
 was_gps=gps
 # Finite attitude servo response, thrust tilted away from vertical.
 tilt=tilt.lerp(requested/9.81,1-exp(-dt*6.5))
 var accel=tilt*9.81+drag
 accel.y=clampf((climb-velocity.y)*4.2,-3,3)
 if use_motors:
  # Mixer units are normalized thrust, proportional to squared RPM.
  var demand=tilt.rotated(Vector3.UP,-yaw)
  var collective=1.+accel.y/9.81
  var targets=[collective-demand.x+demand.z+command.x*.14,collective+demand.x+demand.z-command.x*.14,collective-demand.x-demand.z-command.x*.14,collective+demand.x-demand.z+command.x*.14]
  if motors.is_empty():motors=[1.,1.,1.,1.]
  for i in 4:motors[i]=lerpf(motors[i],clampf(targets[i],.04,2.),1-exp(-dt*25.))
  var m=motors
  var achieved=Vector3(-m[0]+m[1]-m[2]+m[3],0,m[0]+m[1]-m[2]-m[3])*.25
  tilt=achieved.rotated(Vector3.UP,yaw)
  var new_rate=-(m[0]-m[1]-m[2]+m[3])/.56*deg_to_rad([36.,48.,65.][profile])
  yaw+=(new_rate-rate)*dt
  rate=new_rate
  accel=tilt*9.81+drag
  accel.y=((m[0]+m[1]+m[2]+m[3])*.25-1.)*9.81
 velocity+=accel*dt
 p+=velocity*dt
 if p.y<=floor_y:
  touchdown_speed=-velocity.y
  p.y=floor_y
  velocity=Vector3.ZERO
  tilt=Vector3.ZERO
  on_ground=true
  rate=0
 var local=tilt.rotated(Vector3.UP,-yaw)
 body.position=p
 body.rotation=Vector3(atan(local.z),yaw,-atan(local.x))

