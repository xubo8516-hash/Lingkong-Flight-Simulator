extends RefCounted
# Read-only view of the user's local SITL stream.
var tcp=StreamPeerTCP.new()
var codec=preload("res://Telemetry.gd").new()
var buf=PackedByteArray()
var base=[]
var pos=Vector3.ZERO
var rot=Vector3.ZERO
var vel=Vector3.ZERO
var rate=0.
var armed=false
var flight_mode=-1
var last=-10000
var nav=false
var seq_wp=0
var wing=false
var port=5762
var next=0
var next_stream=0
var beat=0
var started=false
var airborne=false
var reported_landed=false
var lift_time=0.
var descent=0.
var neutral=Vector3.ZERO
var rc_values=[]
func target(dt,home):
 # Before first arm EKF home can shift many metres even with motors stopped.
 if not started and not armed:
  neutral=pos
  return home
 started=true
 # Some SITL terrain locations have a different ground elevation from home.
 # Anchor a confirmed landing to the surface, even if relative altitude drifts.
 if reported_landed and absf(vel.y)<.15 and Vector2(vel.x,vel.z).length()<.5:
  neutral.y=pos.y
 var relative=pos-neutral
 var age=clampf((Time.get_ticks_msec()-last)*.001,0.,.18)
 var goal=home+relative+vel*age
 goal.y=maxf(home.y,goal.y)
 if not airborne:
  lift_time=lift_time+dt if relative.y>.28 else 0.
  if lift_time>=.12:airborne=true
  elif relative.y<.08:goal.y=home.y
 else:
  if relative.y<.65:descent=maxf(-vel.y,descent-dt*3)
  else:descent=0.
  if relative.y<.075:airborne=false
 return goal
var sysid=0
var seq=0
func status():
 if Time.get_ticks_msec()-last<2800:return "已同步   TCP %d"%port
 if tcp.get_status()==StreamPeerTCP.STATUS_CONNECTED:return "等待位置数据   TCP %d"%port
 return "等待本机 SITL"
func parse():
 while buf.size()>=8:
  var v2=buf[0]==253
  if not v2 and buf[0]!=254:
   buf=buf.slice(1)
   continue
  var h=10 if v2 else 6
  var end=h+buf[1]
  var size=end+2+(13 if v2 and buf[2]&1 else 0)
  if buf.size()<size:return
  var id=buf[7] if v2 else buf[5]
  if (not v2 or (buf[8]==0 and buf[9]==0)) and id in [0,30,33,42,65,193,242,245,253] and codec.crc(buf,1,end,codec.EXTRAS[id])==buf.decode_u16(end):
   var b=buf.slice(h,end)
   b.resize(64)
   if id==0 and b[5]==3:
    flight_mode=b.decode_u32(0)
    armed=(b[6]&128)!=0
    sysid=buf[5] if v2 else buf[3]
   elif id==65:
    rc_values=[b.decode_u16(4),b.decode_u16(6),b.decode_u16(8),b.decode_u16(10)]
   elif id==42:seq_wp=b.decode_u16(0)
   elif id==193:nav=(b.decode_u16(20)&16)!=0
   elif id==253:
    var message=b.slice(1,51).get_string_from_ascii()
    if "--mp-test" in OS.get_cmdline_user_args():print("MP status ",message)
    if "is using GPS" in message:nav=true
   elif id==245:
    wing=b[0]==4
    reported_landed=b[1]==1
   elif id==30:
    var a=Vector3(b.decode_float(8),-b.decode_float(12),-b.decode_float(4))
    if a.is_finite():rot=a
    rate=-b.decode_float(24)
   elif id==242 and base.is_empty() and b.decode_s32(0)!=0:base=[b.decode_s32(0),b.decode_s32(4)]
   elif id==33:
    var lat=b.decode_s32(4)
    var lon=b.decode_s32(8)
    if lat!=0 or lon!=0:
     # Never use the GPS startup fix near (0,0) as the local origin.
     if base.is_empty() or (not armed and not started):base=[lat,lon]
     pos=Vector3((lon-base[1])*.0111195*cos(deg_to_rad(base[0]*1.0e-7)),maxf(0,b.decode_s32(16)*.001),(base[0]-lat)*.0111195)
     vel=Vector3(b.decode_s16(22),-b.decode_s16(24),-b.decode_s16(20))*.01
     last=Time.get_ticks_msec()
  buf=buf.slice(size)
func poll():
 tcp.poll()
 if tcp.get_status() in [StreamPeerTCP.STATUS_NONE,StreamPeerTCP.STATUS_ERROR]:
  if Time.get_ticks_msec()>=next:
   tcp=StreamPeerTCP.new()
   buf.clear()
   if not started:base=[]
   armed=false
   flight_mode=-1
   next_stream=0
   nav=false
   seq_wp=0
   last=-10000
   sysid=0
   tcp.connect_to_host("127.0.0.1",port)
   next=Time.get_ticks_msec()+2000
 elif tcp.get_status()==StreamPeerTCP.STATUS_CONNECTED:
  var n=mini(tcp.get_available_bytes(),65536)
  if n>0:
   var r=tcp.get_data(n)
   if r[0]==OK:
    buf.append_array(r[1])
    parse()


  if sysid>0 and Time.get_ticks_msec()>=beat:
   beat=Time.get_ticks_msec()+1000
   subscribe(0,PackedByteArray([0,0,0,0,6,8,0,4,3]))
   if Time.get_ticks_msec()>=next_stream:
    next_stream=Time.get_ticks_msec()+5000
    subscribe(66,PackedByteArray([5,0,sysid,1,0,1]))
    for msg in [33,30,245,42,65]:
     var req=PackedByteArray()
     req.resize(33)
     req.encode_float(0,msg)
     req.encode_float(4,200000. if msg in [245,42] else 20000.)
     req.encode_u16(28,511)
     req[30]=sysid
     req[31]=1
     subscribe(76,req)
func subscribe(id,payload):
 var frame=PackedByteArray([254,payload.size(),seq,255,190,id])
 seq=(seq+1)&255
 frame.append_array(payload)
 var value=codec.crc(frame,1,frame.size(),codec.EXTRAS[id])
 frame.append(value&255)
 frame.append(value>>8)
 tcp.put_data(frame)
