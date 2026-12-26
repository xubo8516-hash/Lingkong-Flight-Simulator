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
var cap=Vector3.ZERO
var lag=[Vector4.ZERO,Vector4.ZERO,Vector4.ZERO,Vector4.ZERO]
var cursor=0
var filtered_rate=Vector3.ZERO
var filtered_error=Vector3.ZERO
var last_request=Vector3.ZERO
var filters=[]
var vibration=0.
var torque_ripple=0.
var sample_sum=0.
var sample_count=0
var peak_rate=0.
var motor_change=0.
func filter_alpha(hz,dt):
 return 1.-exp(-TAU*hz*dt) if hz>0 else 1.
func configure(t):
 px=t.firmware==1
 gains.clear()
 filters.clear()
 for key in (PX if px else AP.keys()):values[key]=float(t.val(key))
 for i in 3:
  var g=[]
  for key in t.names(i):g.append(float(t.val(key)))
  gains.append(g)
  cap[i]=float(t.val(t.names(i)[6])) if px else g[5]
  var f=[]
  if not px:
   for key in t.names(i).slice(6):f.append(float(t.val(key)))
  filters.append(f)
  var id=["MC_ROLLRATE_MAX","MC_PITCHRATE_MAX","MC_YAWRATE_MAX"][i] if px else ["ATC_RATE_R_MAX","ATC_RATE_P_MAX","ATC_RATE_Y_MAX"][i]
  limits[i]=deg_to_rad(values[id] if px or values[id]>0 else 1080.)
func expo(x,k):return x*(1.-k+k*x*x)
func step(dt,u,bench_axis=-1,angle=0.):
 var v=values
 var xy=v.MPC_XY_MAN_EXPO if px else 0.
 var tilt=deg_to_rad(v.MPC_MAN_TILT_MAX if px else v.ANGLE_MAX*.01)
 var k=1.-exp(-dt/maxf(.001,.05 if px else v.ATC_INPUT_TC))
 target.x=lerpf(target.x,expo(u.z,xy)*tilt,k)
 target.y=lerpf(target.y,-expo(u.w,xy)*tilt,k)
 var yaw=deg_to_rad(v.MPC_MAN_Y_MAX if px else v.PILOT_Y_RATE)*expo(u.x,v.MPC_YAW_EXPO if px else 0.)
 previous=lerpf(previous,yaw,1.-exp(-dt/maxf(.001,v.MPC_MAN_Y_TAU if px else v.PILOT_Y_RATE_TC)))
 target.z=wrapf(target.z+dt*previous,-PI,PI)
 if bench_axis>=0:
  target=Vector3.ZERO
  target[bench_axis]=angle
 var drive=Vector3.ZERO
 for i in 3:
  var g=gains[i]
  var want=clampf(wrapf(target[i]-attitude[i],-PI,PI)*g[0],-limits[i],limits[i])
  var f=filters[i]
  filtered_rate[i]=lerpf(filtered_rate[i],want,1. if px else filter_alpha(f[0],dt))
  var request=filtered_rate[i]
  var deriv=(request-last_request[i])/dt
  last_request[i]=request
  filtered_error[i]=lerpf(filtered_error[i],request-rate[i],1. if px else filter_alpha(f[1],dt))
  var e=filtered_error[i]
  var gain=g[5] if px else 1.
  var pd=(g[1]*e-g[3]*acc[i])*gain
  if not px and f[4]>0:pd=clampf(pd,-f[4],f[4])
  var feed=g[4]*request+(0. if px else f[3]*deriv)
  drive[i]=clampf(pd+integral[i]+feed,-.45,.45)
  if absf(drive[i])<.45 or e*drive[i]<0.:integral[i]+=e*dt*g[2]*gain
  integral[i]=clampf(integral[i],-cap[i],cap[i])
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
 # Command transport and ESC latency. Never add visual jitter to the model.
 var delayed=lag[cursor]
 lag[cursor]=mix
 cursor=(cursor+1)%lag.size()
 var before=motors
 for i in 4:motors[i]=lerpf(motors[i],clampf(base+delayed[i],0.,1.),1.-exp(-dt/.043))
 motor_change+=(motors-before).length()
 var torque=Vector3(-motors.x+motors.y+motors.z-motors.w,motors.x-motors.y+motors.z-motors.w,motors.x+motors.y-motors.z-motors.w)*Vector3(1.65,1.65,.52)*.25
 var a=(torque-rate*.014)/Vector3(.011,.011,.021)
 for i in 3:acc[i]=lerpf(acc[i],a[i],filter_alpha(30. if px else filters[i][2],dt))
 sample_sum+=(a*dt).length_squared()
 sample_count+=1
 if sample_count>=50:
  vibration=rad_to_deg(sqrt(sample_sum/sample_count))
  torque_ripple=motor_change*100./sample_count
  sample_sum=0.
  sample_count=0
  motor_change=0.
 rate+=a*dt
 attitude+=rate*dt
 attitude.z=wrapf(attitude.z,-PI,PI)
 var normal=Vector3(sin(attitude.x),cos(attitude.x)*cos(attitude.y),sin(attitude.y)*cos(attitude.x)).rotated(Vector3.UP,-attitude.z)
 velocity+=(normal*motors.dot(Vector4.ONE)*4.905-Vector3.UP*9.81-velocity*.25)*dt
 position+=velocity*dt
 if position.y<0:position.y=0;velocity.y=maxf(0.,velocity.y)
