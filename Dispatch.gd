extends RefCounted
const Voice=preload("res://Voice.gd")
var info={}
var pid=-1
var training=false
var folder=""
var mode=""
var pulse=0
func file(name):
 var f=FileAccess.open(folder.path_join(name),FileAccess.WRITE)
 if f:f.store_string("1")
 return f!=null
var rc_active=false
var rc_id=-1
var rc_peer=PacketPeerUDP.new()
var rc_seq=0
var rc_until=0
var rc_last=[]
func send_controls(pwm):
 if not rc_peer.is_socket_connected():
  var address=folder.path_join("controls.port")
  if not FileAccess.file_exists(address):return
  var port=int(FileAccess.get_file_as_string(address))
  if port<=0 or port>65535:return
  if rc_peer.connect_to_host("127.0.0.1",port)!=OK:return
 var packet=PackedByteArray()
 packet.resize(20)
 rc_seq+=1
 packet.encode_u32(0,rc_seq)
 packet.encode_double(4,Time.get_unix_time_from_system())
 for k in 4:packet.encode_u16(12+2*k,pwm[k])
 if rc_peer.put_packet(packet)==OK:
  rc_last=pwm
  rc_until=Time.get_ticks_msec()+40
func rc_send(value):
 if not rc_active or pid<=0 or mode=="wing":return
 var pwm=[value.z,-value.w,value.y,value.x].map(func(x):return 1500+roundi(500*clampf(x,-1,1)))
 if pwm!=rc_last or Time.get_ticks_msec()>=rc_until:send_controls(pwm)
func release():
 if rc_active:
  rc_active=false
  if rc_peer.is_socket_connected():send_controls([0,0,0,0])
  rc_last=[]
func close():
 release()
 rc_peer.close()
 if pid>0:file("stop")
 pid=-1
 mode=""
func start(choice,wind,speed,heading):
 if pid>0:return Voice.text("dispatch_busy")
 var root=ProjectSettings.globalize_path("res://../../").simplify_path()
 var py=root.path_join("blender-4.5.3-windows-x64/4.5/python/bin/python.exe")
 var exe={"wk":"E:/WKDES/walkeraSITL/walkeraSITL.exe","mp":root.path_join("SimEngine/ArduCopter.exe"),"wing":root.path_join("SimEngine/ArduPlane.exe")}
 if not FileAccess.file_exists(py) or (choice!="wk" and not FileAccess.file_exists(exe[choice])):return Voice.text("dispatch_missing")
 folder=ProjectSettings.globalize_path("user://external/%d-%d"%[OS.get_process_id(),Time.get_ticks_usec()])
 if DirAccess.make_dir_recursive_absolute(folder)!=OK or not file("alive"):return Voice.text("dispatch_folder")
 info={}
 var args=PackedStringArray(["-X","utf8",root.path_join("external_sitl.py"),choice,folder,str(wind),str(speed),str(heading),"--training" if training else "--default"])
 args.append("--test-link" if "--test-link" in OS.get_cmdline_user_args() else "--client")
 pid=OS.create_process(py,args,false)
 if pid<=0:return Voice.text("dispatch_failed")
 pulse=0
 mode=choice
 return Voice.text("dispatch_starting")
func tick():
 if pid>0 and Time.get_ticks_msec()>=pulse:
  pulse=Time.get_ticks_msec()+1000
  file("alive")
  var net=folder.path_join("net.json")
  if FileAccess.file_exists(net):
   var obj=JSON.parse_string(FileAccess.get_file_as_string(net))
   if obj is Dictionary:info=obj
  if not OS.is_process_running(pid):
   close()
   return false
 return true

