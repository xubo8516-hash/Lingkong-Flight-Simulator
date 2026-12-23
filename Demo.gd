extends RefCounted
const ENTRY_ALT=preload("res://Judge.gd").ENTRY_ALT
const ENTRY_TIME=9.
var first=1.
var t=0.
var caption=""
var finished=false
var p=Vector3.ZERO
var yaw=0.
var pitch=0.
var bank=0.
var blend=0.
var control=Vector4.ZERO
func stage_at(a,b):
 return smoothstep(a,b,t)
func eight(g,dt):
 t+=dt
 caption="垂直起飞"
 var approach=clampf((t-3.)/6.,0.,1.)
 p=Vector3(0,ENTRY_ALT*stage_at(0.,3.),-8.*approach*approach*(1.875-.875*approach))
 control=Vector4(0.,.58 if t<3. else 0.,0.,0.)
 if t>=3.:
  caption="进入中心筒"
  control.w=.68
  pitch=-.07*sin((t-3.)*TAU/6.) if t<9. else 0.
 if t>=ENTRY_TIME:
  var u=(t-ENTRY_TIME)/4.
  var angle=minf(2*TAU,u)
  var side=first if angle<TAU else -first
  p=Vector3(-side*6.*(1.-cos(angle)),ENTRY_ALT,-8.-6.*sin(angle))
  yaw=first*(angle if angle<TAU else 2.*TAU-angle)
  bank=.038*side*tanh(absf(angle-TAU)*3.)
  pitch=-.026
  control=Vector4(-side*.43,0.,-side*.08,.61)
  caption="向北入圈  ·  保持前进" if angle<.34 else "左圈  ·  左转向，保持前进" if side>0 else "右圈  ·  右转向，保持前进"
 apply(g,dt)
 g.assess(dt)
 if g.state=="成绩":finished=true
func circuit(g,dt):
 t+=dt
 bank=0.
 yaw=-PI*.5
 caption="垂直起飞"
 var radius=65.
 var arc=radius*PI*.5
 var route=[175.,arc,110.,arc,350.,arc,110.,arc,175.]
 var total=920.+4.*arc
 var v=18.
 var duration=total/v+6.
 var u=clampf(t-8.,0.,duration)
 var dist=v*(u*u/12. if u<6 else u-3. if u<duration-6. else duration-6.-pow(duration-u,2.)/12.)
 blend=smoothstep(0.,6.,u)*smoothstep(0.,6.,duration-u)
 var height=32.*stage_at(0.,8.)+24.*smoothstep(0.,200.,dist)-40.*smoothstep(total-360.,total,dist)
 height*=1.-stage_at(8.+duration,18.+duration)
 p=Vector3(0,height,0)
 var remain=dist
 for i in route.size():
  var along=minf(remain,route[i])
  if i%2==0:
   p+=Vector3.FORWARD.rotated(Vector3.UP,yaw)*along
  else:
   var a=along/radius
   p+=Vector3(-radius*(1.-cos(a)),0,-radius*sin(a)).rotated(Vector3.UP,yaw)
   yaw+=a
   if remain<=route[i]:bank=atan(v*v/(9.81*radius))*smoothstep(0.,14.,minf(along,arc-along))
  if remain<=route[i]:
   if t>8.:caption=["一边  ·  起飞爬升","左转二边","二边  ·  侧风","左转三边","三边  ·  下风","左转四边","四边  ·  基准","转入五边","五边  ·  最后进近"][i]
   break
  remain-=along
 if u>=duration-.001:caption="垂直着陆"
 pitch=atan(.18*sin(PI*clampf(dist/200.,0.,1.))-.16*sin(PI*clampf((dist-total+360.)/360.,0.,1.)))*blend
 control=Vector4(0,0,-bank,-pitch)
 apply(g,dt)
 g.plane.blend=blend
 g.plane.speed=Vector2(g.velocity.x,g.velocity.z).length()
 g.plane.animate(dt,control,g.rpm)
 g.clock=t
 if g.physics.on_ground and t>8.:
  g.sticks[1 if g.mode==0 else 3]=-1.
  caption=g.landing_hint()
func apply(g,dt):
 var goal=g.origin()+p
 g.velocity=(goal-g.craft.position)/dt
 g.rate=wrapf(yaw-g.yaw,-PI,PI)/dt
 g.yaw=yaw
 g.craft.position=goal
 g.craft.rotation=Vector3(pitch,yaw,bank)
 g.physics.on_ground=p.y<=.001
 var axes=[[0,1,2,3],[0,3,2,1],[2,3,0,1]][g.mode]
 for i in 4:g.sticks[axes[i]]=control[i]
