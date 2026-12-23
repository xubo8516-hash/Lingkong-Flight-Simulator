extends RefCounted
# Online WVR judge. Coordinates are east/north/metres AGL, yaw clockwise from north.
const Config=preload("res://KanyunConfig.gd")
const Voice=preload("res://Voice.gd")
const BASE=Vector3(0,.4,-10)
const ENTRY_ALT=1.5
const CENTER=Vector3(0,1.9,-18)
const NAMES=["进入中心筒","定点悬停","自旋 360°","水平八字"]
enum Step {INIT, ALTITUDE, CENTER_ENTRY, TAIL, READY, ROTATE, LOOP1, CROSS, LOOP2, HOLD, END}
const STEP_NAMES=["INIT","ALTITUDE","CENTER_ENTRY","TAIL","READY","ROTATE","LOOP1","CROSS","LOOP2","HOLD","END"]
var cfg=Config.PARAMS.duplicate()
func _init():
 cfg.spin_check_angular_speed=1
 cfg.bazi_detect_pullback=1
var task=0
var phase=0
var next=0
var step=Step.INIT
var started=false
var moving=false
var reverse=false
var attempt=1
var logs=[]
var results=[]
var done=""
var code=""
var errors=[0.,0.,0.,0.]
var bad=[false,false,false,false]
var correction=Vector3.ZERO
var yaw_delta=0.
var counts={}
var vertical=1.
var lateral=2.
var heading_max=30.
var spin_min=5.
var spin_max=30.
var min_speed=.3
var max_speed=3.
var time_cap=180.
var hover=10.
var elapsed=0.
var time=0.
var first_ms=0
var last_ms=0
var begin_ms=0
var deadline=0
var ref_yaw=0.
var last_yaw=0.
var prev_x=0.
var prev_y=0.
var base_alt=ENTRY_ALT
var spin_locked=false
var spin_x=0.
var spin_y=0.
var spin_heading=0.
var turn=0.
var side=0
var side_start=0
var window=3
func configure(id,values,exam_count=1):
 task=id
 attempt=exam_count
 reverse=id==8
 if id==7:
  cfg.spin_alt_tolerance_m=values[0]
  cfg.bazi_alt_tolerance_m=values[0]
  cfg.spin_horizontal_tolerance_m=values[1]
  cfg.bazi_horizontal_tolerance_m=values[1]
  cfg.bazi_heading_tolerance_pilot_deg=values[2]
  cfg.spin_min_time_s=values[4]
  cfg.spin_max_time_s=values[5]
  cfg.spin_check_angular_speed=int(values[3])
  cfg.bazi_detect_pullback=int(values[6])
  reverse=values[8]==1
  cfg.bazi_min_speed_ms=values[10]
  cfg.bazi_max_speed_ms=values[11]
  cfg.bazi_max_time_s=values[12]
  cfg.sensitivity=int(values[13])
 window=int(cfg.sensitivity)+1
 vertical=cfg.bazi_alt_tolerance_m
 lateral=cfg.bazi_horizontal_tolerance_m
 heading_max=cfg.bazi_heading_tolerance_instructor_deg if task==6 else cfg.bazi_heading_tolerance_pilot_deg
 spin_min=cfg.spin_min_time_s
 spin_max=cfg.spin_max_time_s
 min_speed=cfg.bazi_min_speed_ms
 max_speed=cfg.bazi_max_speed_ms
 time_cap=cfg.bazi_max_time_s
 next=1 if id==1 else 3 if id in [3,8] else 2
func exam():
 return task in [4,5,6,7]
func limit(i):
 if next==2 and i<2:return cfg.spin_alt_tolerance_m if i==0 else cfg.spin_horizontal_tolerance_m
 return [vertical,lateral,heading_max,0.][i]
func title(n):
 return "倒飞八字" if n==3 and reverse else NAMES[n]
func tip():
 return Voice.tip(reverse,phase,STEP_NAMES[step],moving,side,next)
func percent():
 if done=="完成":return 100.
 var f=0.
 if phase==1:f=elapsed/hover
 elif phase==2:f=absf(turn)/cfg.spin_complete_angle_deg
 elif phase==3 and moving:
  f=.5 if step==Step.CROSS else (.5 if side!=side_start else 0.)+minf(.49,turn/720.)
 return clampf(100.*((1. if exam() and next==3 else 0.)+f)/(2. if exam() else 1.),0.,99.)
func total_score():
 var sum=0.
 for row in results:sum+=row.score
 return snappedf(sum/maxi(1,results.size()),.01)
func record(ts,why="",idx=-1,complete=true):
 code=why
 var entry=Config.POINTS.get(why,[0,why])
 var score=0 if next==1 and why!="" else maxi(0,100-entry[0])
 var passed=complete and why==""
 var label=title(next)
 results.append({"name":label,"score":score,"passed":passed,"completed":complete,"code":why,"points":entry[0],"reason":entry[1],"ms":ts-first_ms,"stage":step,"first_side":side_start})
 logs.append("%s   ·   %d 分   ·   %s"%[label,score,("通过" if passed else "未完成" if not complete else "未通过")])
 if idx>=0:bad[idx]=true
 if not passed:done=entry[1] if why!="" else "未完成"
 elif exam() and next==2:
  phase=0
  next=3
  step=Step.INIT
  moving=false
  turn=0.
  elapsed=0.
  counts.clear()
  return false
 else:done="完成"
 step=Step.END
 return not passed
func interrupt(why):
 if done=="" and started:record(last_ms,why,-1,false)
func over(key,flag):
 counts[key]=counts.get(key,0)+1 if flag else 0
 return counts[key]>=window
static func delta_angle(diff):
 var a=fposmod(diff+180.,360.)-180.
 return 180. if a==-180. else a
func tick(p,yaw,v,_rate,ground,_impact,dt):
 if done!="" or not p.is_finite() or not v.is_finite() or not is_finite(yaw) or dt<=0:return false
 time+=dt
 if ground and started:
  interrupt("提前着陆")
  return true
 return feed(roundi(time*1000.),p.x-CENTER.x,CENTER.z-p.z,roundi((p.y-BASE.y)*100000.)/100000.,-rad_to_deg(yaw),Vector2(v.x,v.z).length())
func feed(ts,x,y,alt,yaw,speed=null):
 if done!="":return false
 started=true
 yaw=fposmod(yaw,360.)
 var dt=(ts-last_ms)*.001
 var dy=delta_angle(yaw-last_yaw)
 var travel=Vector2(x-prev_x,y-prev_y)
 var forward=Vector2(sin(deg_to_rad(yaw)),cos(deg_to_rad(yaw)))
 if speed==null and dt>0:speed=sqrt((x-prev_x)**2+(y-prev_y)**2)/dt
 prev_x=x
 prev_y=y
 last_ms=ts
 last_yaw=yaw
 var dist=sqrt(x*x+y*y)
 var centered=dist<=cfg.center_radius_m+.000001
 if step==Step.INIT:
  first_ms=ts
  ref_yaw=0. if next==3 else yaw
  step=Step.ALTITUDE if next==2 else Step.CENTER_ENTRY
  errors=[0.,0.,0.,0.]
  if next==3:return false
 if next==1:
  if not phase:
   if not centered or alt<cfg.hover_min_alt_m:
    if ts-first_ms>60000:return record(ts,"进场超时",1,false)
    return false
   phase=1
   step=Step.HOLD
   begin_ms=ts
  elapsed=(ts-begin_ms)*.001
  correction=Vector3(-x,ENTRY_ALT-alt,y)
  errors=[absf(ENTRY_ALT-alt),dist,0.,0.]
  if errors[0]>vertical:return record(ts,"悬停高度超限",0,false)
  if dist>lateral:return record(ts,"悬停水平超限",1,false)
  if elapsed>=hover:return record(ts)
  return false
 var spin=next==2
 var radius=cfg.ring_radius_m
 if not moving:
  var delay=cfg.spin_delay_s if spin else cfg.bazi_delay_s
  var timeout=cfg.spin_entry_timeout_s if spin else cfg.bazi_entry_timeout_s
  var missed="20105" if attempt==1 else "20106"
  if not spin and ts-first_ms<delay*1000:return false
  if ts-first_ms>timeout*1000:return record(ts,missed)
  var altitude_ready=cfg.hover_min_alt_m<=alt and alt<cfg.hover_max_alt_m
  if step!=Step.READY:
   if not centered:
    step=Step.CENTER_ENTRY if altitude_ready else Step.ALTITUDE
    return false
   if not spin and step!=Step.TAIL:
    step=Step.TAIL
    return false
   if not altitude_ready or (not spin and absf(delta_angle(yaw-ref_yaw))>=cfg.tail_angle_deg):
    step=Step.TAIL
    return false
   step=Step.READY
   phase=next
   base_alt=alt
   begin_ms=ts
   deadline=ts+int(1000*(spin_max if spin else time_cap))
   counts.clear()
   return false
  match step:
   Step.READY:
    elapsed=(ts-begin_ms)*.001
    if spin:
     if not spin_locked:
      if not centered:return record(ts,missed,1)
      # Capture onset at the first real yaw movement, before the timing gate.
      if absf(dy)>.01 or absf(turn+dy)>=.1:
       spin_x=x
       spin_y=y
       spin_locked=true
     var dx=spin_x-x if spin_locked else -x
     var dn=spin_y-y if spin_locked else -y
     correction=Vector3(dx,base_alt-alt,-dn)
     errors=[absf(base_alt-alt),roundi(sqrt(dx*dx+dn*dn)*100000.)/100000.,0.,0.]
     if over("alt",errors[0]>limit(0)):return record(ts,"20103",0)
     if spin_locked and over("horizontal",errors[1]>limit(1)):return record(ts,"20104",1)
     turn+=dy
     if absf(turn)>=cfg.spin_start_angle_deg:
      moving=true
      step=Step.ROTATE
      spin_heading=yaw
      if cfg.spin_allow_altitude_adjust==1:base_alt=alt
      begin_ms=ts
      elapsed=0.
      deadline=ts+int(1000*spin_max)
      counts.alt=0
    else:
     var left=absf(sqrt((x+radius)**2+y*y)-radius)<=lateral
     var right=absf(sqrt((x-radius)**2+y*y)-radius)<=lateral
     if reverse and not centered and y>0. and over("wrong_start",true):return record(ts,"20207",2)
     if reverse and not centered and y>0.:return false
     if reverse:counts.wrong_start=0
     if left!=right:
      side=-1 if left else 1
      side_start=side
      step=Step.LOOP1
      turn=0.
      moving=true
  return false
 elapsed=(ts-begin_ms)*.001
 if ts>deadline:return record(ts,"20102" if spin else "20201")
 if spin:
  var dx=spin_x-x
  var dn=spin_y-y
  correction=Vector3(dx,base_alt-alt,-dn)
  errors=[absf(base_alt-alt),roundi(sqrt(dx*dx+dn*dn)*100000.)/100000.,0.,0.]
  if over("horizontal",errors[1]>limit(1)):return record(ts,"20104",1)
  if over("alt",errors[0]>limit(0)):return record(ts,"20103",0)
  if cfg.spin_check_angular_speed==1 and dt>0:
   var rate=absf(dy)/dt
   if over("slow",rate<cfg.spin_min_angular_speed_dps) or over("fast",rate>cfg.spin_max_angular_speed_dps):return record(ts,"20107",3)
  turn+=dy
  if absf(turn)>=cfg.spin_complete_angle_deg or (absf(turn)>270. and absf(delta_angle(yaw-spin_heading))<=10.):
   if ts-begin_ms<spin_min*1000:return record(ts,"20101")
   return record(ts)
  return false
 var east=x-side*radius
 var r=sqrt(east*east+y*y)
 # 倒飞：机头仍朝北，向后退（往南）入圈，机头指向运动切线的反方向。
 # 航向目标与正飞同一公式，但盘旋方向和偏航转向相反（左圈顺时针、右圈逆时针）。
 var target=rad_to_deg(atan2(east,y))+side*90.
 var turn_sign=-side if reverse else side
 if reverse and over("forward",dt>0 and travel.dot(forward)>.06*dt):return record(ts,"20207",2)
 yaw_delta=delta_angle(yaw-target)
 var shift=(radius-r)/maxf(.000001,r)
 correction=Vector3(east*shift,base_alt-alt,-y*shift)
 errors=[absf(base_alt-alt),absf(r-radius),absf(yaw_delta),maxf(0.,maxf(min_speed-speed,speed-max_speed)) if speed!=null else 0.]
 if speed!=null:
  if over("slow",speed<min_speed):return record(ts,"20202",3)
  if over("fast",speed>max_speed):return record(ts,"20203",3)
 if over("alt",errors[0]>vertical):return record(ts,"20204",0)
 if over("horizontal",errors[1]>lateral):return record(ts,"20206",1)
 if over("heading",errors[2]>heading_max):return record(ts,"20205",2)
 if cfg.bazi_detect_pullback==1 and over("reverse",absf(dy)>=.05 and dy*turn_sign<0):return record(ts,"20208",2)
 turn+=absf(dy)
 if step==Step.LOOP1 and turn>=270. and centered:
  step=Step.CROSS
  turn=0.
 elif step==Step.CROSS and x*side<0:
  side=-side
  step=Step.LOOP2
  turn=0.
  for key in ["horizontal","heading","reverse","forward"]:counts[key]=0
 elif step==Step.LOOP2 and turn>=270. and centered:return record(ts)
 return false
