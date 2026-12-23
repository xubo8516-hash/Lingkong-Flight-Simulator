extends RefCounted
const Voice=preload("res://Voice.gd")
const ITEMS=["舵面联动","电机响应","空速管","航向校准","逆风摆放"]
const TIMES=[4.2,3.,2.,2.,1.5]
var ok=[false,false,false,false,false]
var active=-1
var t=0.
var detail=""
var failed=-1
var result=true
var last_heading=0.
var peak=0.
func _init():
 detail=Voice.text("preflight_idle")
func clear():
 ok.fill(false)
 active=-1
 failed=-1
 detail=Voice.text("preflight_idle")
func valid(a,yaw):
 return a.length()<.25 or absf(wrapf(atan2(a.x,a.z)-yaw,-PI,PI))<=deg_to_rad(15)
func ready(a,yaw):
 return not ok.has(false) and active==-1 and valid(a,yaw)
func begin(i,yaw):
 if active>=0:return
 active=i
 ok[i]=false
 t=0
 failed=-1
 result=true
 last_heading=yaw
 peak=0
func step(body,plane,air,dt):
 if ok[4] and not valid(air,body.rotation.y):
  ok[4]=false
  failed=4
  detail=Voice.text("preflight_wind_changed")
  return detail
 if active<0:return ""
 t+=dt
 var s=clampf(t/TIMES[active],0,1)
 var command=Vector4.ZERO
 var rpm=0.
 match active:
  0:
   var i=mini(2,int(s*3))
   command[[2,3,0][i]]=sin(s*TAU*3.)
   detail=Voice.text(["preflight_surface_aileron","preflight_surface_elevator","preflight_surface_rudder"][i])
   result=result and plane.surfaces.size()==4
  1:
   rpm=sin(s*PI)*100.
   detail=Voice.text("preflight_motor",{"percent":roundi(rpm)})
   result=result and plane.props.size()==4 and is_instance_valid(plane.push)
   plane.push.rotate_object_local(Vector3.UP,dt*rpm)
  2:
   var p=0.5*1.225*pow(maxf(0,-air.dot(-body.basis.z))+12.*sin(s*PI),2)
   var sensed=sqrt(2.*p/1.225)
   detail=Voice.text("preflight_airspeed",{"pressure":"%.1f"%p,"speed":"%.1f"%sensed})
   peak=maxf(peak,sensed)
   result=result and is_finite(sensed) and sensed<30
  3:
   var v=-body.basis.z
   var h=atan2(-v.x,-v.z)
   detail=Voice.text("preflight_heading",{"heading":"%03d"%roundi(fposmod(-rad_to_deg(h),360)),"percent":roundi(s*100)})
   result=result and absf(wrapf(h-last_heading,-PI,PI))<.03
  4:
   detail=Voice.text("preflight_calm") if air.length()<.25 else Voice.text("preflight_wind_angle",{"angle":"%.1f"%absf(rad_to_deg(wrapf(atan2(air.x,air.z)-body.rotation.y,-PI,PI)))})
   result=valid(air,body.rotation.y)
 plane.animate(dt,command,rpm,true)
 if active==0:
  var part=plane.surfaces[0 if s<.33333 else 2]
  peak=maxf(peak,part[1].get_rotation_quaternion().angle_to(part[0].basis.get_rotation_quaternion()))
 if active==1:peak=maxf(peak,rpm)
 if s<1.:return ""
 if active<3:result=result and peak>[.25,75.,10.][active]
 plane.animate(0,Vector4.ZERO,0)
 var idx=active
 active=-1
 ok[idx]=result
 if not result:failed=idx
 detail=Voice.text("preflight_item_pass" if result else "preflight_item_fail",{"item":ITEMS[idx]})
 if idx==4 and not result:detail=Voice.text("preflight_not_headwind")
 if ready(air,body.rotation.y):detail=Voice.text("preflight_all_pass")
 return detail