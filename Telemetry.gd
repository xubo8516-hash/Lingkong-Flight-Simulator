extends RefCounted
# Local simulated MAVLink vehicle. No command execution or forwarding.
var udp=PacketPeerUDP.new()
var enabled=false
var plane=false
var wing=false
var origin=[30.,120.,10.]
func set_vehicle(is_plane,location):
 if plane!=is_plane or origin!=location:slow=0
 plane=is_plane
 origin=location
var port=14550
var seq=0
var last_rx=-10000
var due=0
var slow=0
var fault=false
var v2=false
var observed={}
const EXTRAS={0:50,1:124,20:214,21:159,22:220,24:24,30:39,33:104,42:28,43:132,44:221,65:118,66:148,74:20,76:152,77:143,148:178,193:71,253:83,242:104,245:130}
const PARAMS={"SYSID_THISMAV":1.0,"FRAME_CLASS":2.0,"SYSID_SW_TYPE":10.0,"SIM_SPEEDUP":1.0}
func toggle(dest):
 udp.close()
 enabled=not enabled
 port=dest
 last_rx=-10000
 if enabled:
  fault=udp.bind(0,"127.0.0.1")!=OK or udp.connect_to_host("127.0.0.1",port)!=OK
  if fault:enabled=false
 else:fault=false
func status():
 if fault:return "UDP 不可用"
 if not enabled:return "关闭"
 return "收到回包" if Time.get_ticks_msec()-last_rx<4000 else "发送中"
func crc(buf,first,end,extra):
 var value=65535
 for i in range(first,end+1):
  var a=(extra if i==end else buf[i])^(value&255)
  a=(a^(a<<4))&255
  value=(value>>8)^(a<<8)^(a<<3)^(a>>4)
 return value
func send(id,b):
 var packet=PackedByteArray([253,b.size(),0,0,seq,1,1,id,0,0]) if v2 else PackedByteArray([254,b.size(),seq,1,1,id])
 seq=(seq+1)&255
 packet.append_array(b)
 var check=crc(packet,1,packet.size(),EXTRAS[id])
 packet.append(check&255)
 packet.append(check>>8)
 udp.put_packet(packet)
func blank(n):
 var b=PackedByteArray()
 b.resize(n)
 return b
func params():
 for i in PARAMS.size():
  var key=PARAMS.keys()[i]
  var b=blank(25)
  b.encode_float(0,1. if plane and key=="FRAME_CLASS" else PARAMS[key])
  b.encode_u16(4,PARAMS.size())
  b.encode_u16(6,i)
  for j in key.length():b[8+j]=key.unicode_at(j)
  b[24]=9
  send(22,b)
func metadata(id):
 if id==148:
  var b=blank(60)
  b.encode_u64(0,8192 if v2 else 0)
  b.encode_u32(16,0x01000000)
  send(148,b)
 elif id==242:
  var b=blank(52)
  b.encode_s32(0,roundi(origin[0]*1e7))
  b.encode_s32(4,roundi(origin[1]*1e7))
  b.encode_s32(8,roundi(origin[2]*1000))
  b.encode_float(24,1.)
  send(242,b)
func poll():
 for count in mini(32,udp.get_available_packet_count()):
  var packet=udp.get_packet()
  if packet.size()<8 or packet[0] not in [254,253]:continue
  var h=6 if packet[0]==254 else 10
  var end=h+packet[1]
  if packet.size()<end+2:continue
  var id=packet[5] if h==6 else packet[7]
  if h==10 and (packet[2]!=0 or packet[8]!=0 or packet[9]!=0):continue
  if "--wk" in OS.get_cmdline_user_args() and not observed.has(id):
   observed[id]=true
   print("GCS message ",id," size ",packet[1])
  if not id in EXTRAS or crc(packet,1,end,EXTRAS[id])!=packet.decode_u16(end):continue
  last_rx=Time.get_ticks_msec()
  if id in [20,21]:params()
  if id==43:send(44,PackedByteArray([0,0,packet[h-3],packet[h-2]]) if h==6 else PackedByteArray([0,0,packet[5],packet[6]]))
  if id==76 and packet[1]>=30:
   var cmd=packet.decode_u16(h+28)
   var req=roundi(packet.decode_float(h)) if cmd==512 else 148 if cmd==520 else 242 if cmd==410 else -1
   if "--wk" in OS.get_cmdline_user_args() and not observed.has(10000+cmd):
    print("Request ",cmd," message ",req)
    observed[10000+cmd]=true
   var ok=req in [148,242]
   send(77,PackedByteArray([packet[h+28],packet[h+29],0 if ok else 3]))
   if ok:metadata(req)
func tick(pos,rot,v,rate,gps,armed):
 if not enabled:return
 poll()
 var now=Time.get_ticks_msec()
 if now<due:return
 due=now+95
 var lat=roundi(origin[0]*1e7-pos.z*89.93216)
 var lon=roundi(origin[1]*1e7+pos.x*89.93216/maxf(.01,cos(deg_to_rad(origin[0]))))
 var alt=roundi(pos.y*1000)
 var hdg=roundi(fposmod(-rad_to_deg(rot.y),360)*100)%36000
 var speed=Vector2(v.x,v.z).length()
 var b
 if now>=slow:
  slow=now+990
  send(0,PackedByteArray([(5 if wing else 19) if plane else (5 if gps else 2),0,0,0,22 if plane else 13,3,81+(128 if armed else 0),4 if armed else 3,3]))
  metadata(242)
  send(245,PackedByteArray([(4 if wing else 3) if plane else 0,1 if pos.y<.05 else 2]))
  b=blank(31)
  for i in 3:b.encode_u32(i*4,0x0020002f)
  b.encode_u16(14,24000)
  b[30]=100
  send(1,b)
  b=blank(30)
  b.encode_u64(0,now*1000)
  b.encode_s32(8,lat)
  b.encode_s32(12,lon)
  b.encode_s32(16,alt+roundi(origin[2]*1000))
  b.encode_u16(20,90)
  b.encode_u16(22,120)
  b.encode_u16(24,roundi(speed*100))
  b.encode_u16(26,roundi(fposmod(rad_to_deg(atan2(v.x,-v.z)),360)*100)%36000)
  b[28]=3
  b[29]=16
  send(24,b)
 b=blank(28)
 b.encode_u32(0,now)
 b.encode_float(4,-rot.z)
 b.encode_float(8,rot.x)
 b.encode_float(12,wrapf(-rot.y,-PI,PI))
 b.encode_float(24,-rate)
 send(30,b)
 b=blank(28)
 b.encode_u32(0,now)
 b.encode_s32(4,lat)
 b.encode_s32(8,lon)
 b.encode_s32(12,alt+roundi(origin[2]*1000))
 b.encode_s32(16,alt)
 for i in 3:b.encode_s16(20+i*2,roundi([-v.z,v.x,-v.y][i]*100))
 b.encode_u16(26,hdg)
 send(33,b)
 b=blank(20)
 b.encode_float(0,speed)
 b.encode_float(4,speed)
 b.encode_float(8,pos.y+origin[2])
 b.encode_float(12,v.y)
 b.encode_s16(16,int(hdg/100))
 b.encode_u16(18,50 if armed else 0)
 send(74,b)

