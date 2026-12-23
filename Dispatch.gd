extends RefCounted
const Voice=preload("res://Voice.gd")
const RUNTIME_VERSION="linwan-sitl-2026-12-24"
const SITL_RES="res://SITL"
var info={}
var pid=-1
var training=false
var folder=""
var mode=""
var pulse=0
var runtime_root=""
var runtime_python=""
var runtime_script=""
var runtime_engine=""
var legacy_root=""
var search_dirs=[]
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
func _norm(path):
 return String(path).replace("\\","/").simplify_path()
func _add_dir(path):
 var dir=_norm(path)
 if dir!="" and not dir in search_dirs:search_dirs.append(dir)
func _absolute(path):
 var p=String(path).replace("\\","/")
 if not p.is_absolute_path():return ""
 return _norm(p)
func _runtime_ok(root):
 if root=="" or not String(root).is_absolute_path():return false
 return FileAccess.file_exists(root.path_join("external_sitl.py")) and FileAccess.file_exists(root.path_join("station.py")) and FileAccess.file_exists(root.path_join("python/python.exe")) and FileAccess.file_exists(root.path_join("SimEngine/ArduCopter.exe")) and FileAccess.file_exists(root.path_join("SimEngine/ArduPlane.exe"))
func _legacy_ok(root):
 if root=="" or not String(root).is_absolute_path():return false
 return FileAccess.file_exists(root.path_join("external_sitl.py")) and FileAccess.file_exists(root.path_join("station.py")) and FileAccess.file_exists(root.path_join("blender-4.5.3-windows-x64/4.5/python/bin/python.exe")) and FileAccess.file_exists(root.path_join("SimEngine/ArduCopter.exe")) and FileAccess.file_exists(root.path_join("SimEngine/ArduPlane.exe"))
func _use(root,py):
 runtime_root=root
 runtime_python=py
 runtime_script=root.path_join("external_sitl.py")
 runtime_engine=root.path_join("SimEngine")
 _add_dir(root)
 _add_dir(root.get_base_dir())
func _writable(dir):
 if DirAccess.make_dir_recursive_absolute(dir)!=OK and not DirAccess.dir_exists_absolute(dir):return false
 var probe=dir.path_join(".write_probe")
 var f=FileAccess.open(probe,FileAccess.WRITE)
 if f==null:return false
 f.store_string("1")
 f.close()
 DirAccess.remove_absolute(probe)
 return true
func _copy_tree(src,dst):
 var dir=DirAccess.open(src)
 if dir==null:return false
 if DirAccess.make_dir_recursive_absolute(dst)!=OK and not DirAccess.dir_exists_absolute(dst):return false
 dir.list_dir_begin()
 var name=dir.get_next()
 while name!="":
  if name!="." and name!="..":
   var from=src.path_join(name)
   var to=dst.path_join(name)
   if dir.current_is_dir():
    if not _copy_tree(from,to):return false
   else:
    var input=FileAccess.open(from,FileAccess.READ)
    if input==null:return false
    var data=input.get_buffer(input.get_length())
    var output=FileAccess.open(to,FileAccess.WRITE)
    if output==null:return false
    output.store_buffer(data)
    output.close()
  name=dir.get_next()
 dir.list_dir_end()
 return true
func _extract_embedded(target):
 var stamp=target.path_join(".stamp")
 if FileAccess.file_exists(stamp) and FileAccess.get_file_as_string(stamp).strip_edges()==RUNTIME_VERSION and _runtime_ok(target):return true
 if not _writable(target):return false
 if not _copy_tree(SITL_RES,target):return false
 var f=FileAccess.open(stamp,FileAccess.WRITE)
 if f==null:return false
 f.store_string(RUNTIME_VERSION)
 f.close()
 return _runtime_ok(target)
func prepare():
 if runtime_root!="" and FileAccess.file_exists(runtime_script) and FileAccess.file_exists(runtime_python):return true
 runtime_root=""
 runtime_python=""
 runtime_script=""
 runtime_engine=""
 search_dirs=[]
 var exe_dir=_norm(OS.get_executable_path().get_base_dir())
 var legacy=_absolute(ProjectSettings.globalize_path("res://../../"))
 if legacy=="":legacy=_norm(exe_dir.path_join("../.."))
 legacy_root=legacy
 _add_dir(OS.get_environment("LINGKONG_SITL_ROOT"))
 _add_dir(exe_dir)
 _add_dir(exe_dir.path_join(".."))
 _add_dir(legacy_root)
 var res_sitl=_absolute(ProjectSettings.globalize_path(SITL_RES))
 var env_root=_absolute(OS.get_environment("LINGKONG_SITL_ROOT"))
 var candidates=[env_root,res_sitl,exe_dir.path_join("runtime"),exe_dir.path_join("../runtime"),legacy_root.path_join("runtime"),exe_dir.path_join("SITL"),legacy_root.path_join("SITL")]
 for c in candidates:
  if c==null or String(c)=="":continue
  var dir=_norm(String(c))
  if _runtime_ok(dir):
   _use(dir,dir.path_join("python/python.exe"))
   return true
 var embedded=false
 if FileAccess.file_exists(SITL_RES.path_join("external_sitl.py")):
  embedded=DirAccess.open(SITL_RES)!=null
 if embedded:
  var user_runtime=_absolute(ProjectSettings.globalize_path("user://runtime"))
  if user_runtime=="":user_runtime=_norm(OS.get_user_data_dir().path_join("runtime"))
  for target in [exe_dir.path_join("runtime"),user_runtime]:
   if _extract_embedded(target):
    _use(target,target.path_join("python/python.exe"))
    return true
 if _legacy_ok(legacy_root):
  _use(legacy_root,legacy_root.path_join("blender-4.5.3-windows-x64/4.5/python/bin/python.exe"))
  return true
 return false
func probe():
 var ok=prepare()
 return {"ok":ok,"runtime":runtime_root,"python":runtime_python,"script":runtime_script,"engine":runtime_engine,"legacy":legacy_root,"search":search_dirs.duplicate(),"embedded":FileAccess.file_exists(SITL_RES.path_join("external_sitl.py"))}
func start(choice,wind,speed,heading):
 if pid>0:return Voice.text("dispatch_busy")
 if not prepare():return Voice.text("dispatch_missing")
 if runtime_python=="" or not FileAccess.file_exists(runtime_python):return Voice.text("dispatch_missing")
 var exe={"wk":"","mp":runtime_engine.path_join("ArduCopter.exe"),"wing":runtime_engine.path_join("ArduPlane.exe")}
 if not exe.has(choice):return Voice.text("dispatch_missing")
 if choice!="wk" and not FileAccess.file_exists(exe[choice]):return Voice.text("dispatch_missing")
 folder=ProjectSettings.globalize_path("user://external/%d-%d"%[OS.get_process_id(),Time.get_ticks_usec()])
 if DirAccess.make_dir_recursive_absolute(folder)!=OK or not file("alive"):return Voice.text("dispatch_folder")
 info={}
 var args=PackedStringArray(["-X","utf8",runtime_script,choice,folder,str(wind),str(speed),str(heading),"--training" if training else "--default"])
 args.append("--test-link" if "--test-link" in OS.get_cmdline_user_args() else "--client")
 for d in search_dirs:args.append("--search-dir="+d)
 pid=OS.create_process(runtime_python,args,false)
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
