extends RefCounted
# Body axes: roll, pitch, yaw. Vertical dynamics in metres; normalized mixer.
const AP={"ANGLE_MAX":3500.,"ATC_RATE_R_MAX":220.,"ATC_RATE_P_MAX":220.,"ATC_RATE_Y_MAX":200.,"PILOT_Y_RATE":150.,"PILOT_Y_RATE_TC":.08,"ATC_INPUT_TC":.14,"PILOT_SPEED_UP":300.,"PILOT_SPEED_DN":150.,"PSC_VELZ_P":4.,"MOT_THST_HOVER":.5}
const PX=["MPC_MAN_TILT_MAX","MC_ROLLRATE_MAX","MC_PITCHRATE_MAX","MC_YAWRATE_MAX","MPC_MAN_Y_MAX","MPC_MAN_Y_TAU","MPC_YAW_EXPO","MPC_XY_MAN_EXPO","MPC_Z_MAN_EXPO","MPC_THR_HOVER","MPC_THR_MIN","MPC_THR_MAX","MPC_Z_VEL_MAX_UP","MPC_Z_VEL_MAX_DN","MPC_Z_VEL_P_ACC","MPC_ACC_UP_MAX","MPC_ACC_DOWN_MAX"]
var attitude=Vector3.ZERO
var rate=Vector3.ZERO
var acc=Vector3.ZERO
var target=Vector3.ZERO
var integral=Vector3.ZERO
var motors=Vector4.ZERO
var velocity=Vector3.ZERO
var position=Vector3.ZERO
var previous=0.
var px=false
var values={}
var gains=[]
var limits=Vector3.ZERO
func configure(t):
 px=t.firmware==1
 for key in (PX if px else AP.keys()):values[key]=float(t.val(key))
 for i in 3:
  var g=[]
  for key in t.names(i):g.append(float(t.val(key)))
  gains.append(g)
  var id=["MC_ROLLRATE_MAX","MC_PITCHRATE_MAX","MC_YAWRATE_MAX"][i] if px else ["ATC_RATE_R_MAX","ATC_RATE_P_MAX","ATC_RATE_Y_MAX"][i]
  limits[i]=deg_to_rad(values[id] if px or values[id]>0 else 1080.)
func expo(x,k):return x*(1.-k+k*x*x)
func step(dt,u):
 var v=values
 var xy=v.MPC_XY_MAN_EXPO if px else 0.
 var tilt=deg_to_rad(v.MPC_MAN_TILT_MAX if px else v.ANGLE_MAX*.01)
 var k=1.-exp(-dt/maxf(.001,.05 if px else v.ATC_INPUT_TC))
 target.x=lerpf(target.x,expo(u.z,xy)*tilt,k)
 target.y=lerpf(target.y,-expo(u.w,xy)*tilt,k)
 var yaw=deg_to_rad(v.MPC_MAN_Y_MAX if px else v.PILOT_Y_RATE)*expo(u.x,v.MPC_YAW_EXPO if px else 0.)
 previous=lerpf(previous,yaw,1.-exp(-dt/maxf(.001,v.MPC_MAN_Y_TAU if px else v.PILOT_Y_RATE_TC)))
 target.z=wrapf(target.z+dt*previous,-PI,PI)
 var drive=Vector3.ZERO
 for i in 3:
  var g=gains[i]
  var want=clampf(wrapf(target[i]-attitude[i],-PI,PI)*g[0],-limits[i],limits[i])
  var e=want-rate[i]
  var gain=g[5] if px else 1.
  var cap=.3 if px else g[5]
  drive[i]=clampf((g[1]*e-g[3]*acc[i])*gain+integral[i]+g[4]*want,-.45,.45)
  if absf(drive[i])<.45 or e*drive[i]<0.:integral[i]=clampf(integral[i]+e*dt*g[2]*gain,-cap,cap)
 var up=v.MPC_Z_VEL_MAX_UP if px else v.PILOT_SPEED_UP*.01
 var down=v.MPC_Z_VEL_MAX_DN if px else (v.PILOT_SPEED_DN*.01 if v.PILOT_SPEED_DN else up)
 var vertical=expo(u.y,v.MPC_Z_MAN_EXPO if px else 0.)*(up if u.y>0 else down)
 var climb=(vertical-velocity.y)*(v.MPC_Z_VEL_P_ACC if px else v.PSC_VELZ_P)
 if px:climb=clampf(climb,-v.MPC_ACC_DOWN_MAX,v.MPC_ACC_UP_MAX)
 var base=(v.MPC_THR_HOVER if px else v.MOT_THST_HOVER)*(1.+climb/9.81)/maxf(.4,cos(attitude.x)*cos(attitude.y))
 base=clampf(base,v.MPC_THR_MIN if px else .05,v.MPC_THR_MAX if px else 1.)
 var r=drive.x
 var p=drive.y
 var y=drive.z
 var mix=Vector4(-r+p+y,r-p+y,r+p-y,-r-p-y)
 for i in 4:motors[i]=lerpf(motors[i],clampf(base+mix[i],0.,1.),1.-exp(-dt/.043))
 var torque=Vector3(-motors.x+motors.y+motors.z-motors.w,motors.x-motors.y+motors.z-motors.w,motors.x+motors.y-motors.z-motors.w)*Vector3(1.65,1.65,.52)*.25
 var a=(torque-rate*.014)/Vector3(.011,.011,.021)
 acc=acc.lerp(a,.32)
 rate+=a*dt
 attitude+=rate*dt
 attitude.z=wrapf(attitude.z,-PI,PI)
 var normal=Vector3(sin(attitude.x),cos(attitude.x)*cos(attitude.y),sin(attitude.y)*cos(attitude.x)).rotated(Vector3.UP,-attitude.z)
 velocity+=(normal*motors.dot(Vector4.ONE)*4.905-Vector3.UP*9.81-velocity*.25)*dt
 position+=velocity*dt
 if position.y<0:position.y=0;velocity.y=maxf(0.,velocity.y)
