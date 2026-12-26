extends RefCounted
var root=""
var pid=-1
var state={}
var rows={}
var counter=0
var sent=0.
var command={}
var param_time=0.
var saved=0.
var message=""
func start():
 var dir=ProjectSettings.globalize_path("res://SITL")
 if not FileAccess.file_exists(dir.path_join("python/python.exe")):
  var dispatch=load("res://Dispatch.gd").new()
  if dispatch.prepare():dir=dispatch.runtime_root
 if not FileAccess.file_exists(dir.path_join("f450.py")) and FileAccess.file_exists("res://SITL/f450.py") and FileAccess.file_exists(dir.path_join("station.py")):
  var helper=FileAccess.open(dir.path_join("f450.py"),FileAccess.WRITE)
  if helper:
   helper.store_buffer(FileAccess.get_file_as_bytes("res://SITL/f450.py"))
   helper.close()
 if not FileAccess.file_exists(dir.path_join("f450.py")) or not FileAccess.file_exists(dir.path_join("SimEngine/ArduCopter.exe")):
  message="缺少 SITL 运行时，请查看装调说明。"
  return false
 root=ProjectSettings.globalize_path("user://f450_"+str(Time.get_ticks_usec()))
 if DirAccess.make_dir_recursive_absolute(root)!=OK:return false
 pid=OS.create_process(dir.path_join("python/python.exe"),[dir.path_join("f450.py"),root])
 rows={}
 state={}
 message="正在启动隔离仿真"
 return pid>0
func stop():
 if pid>0:
  var f=FileAccess.open(root.path_join("stop"),FileAccess.WRITE)
  if f:f.close()
  pid=-1
 command.clear()
func read_file(name):
 var path=root.path_join(name)
 if not FileAccess.file_exists(path):return null
 var f=FileAccess.open(path,FileAccess.READ)
 if not f:return null
 var obj=JSON.parse_string(f.get_as_text())
 return obj
func tick(dt,stick):
 if pid<0:return
 sent+=dt
 param_time+=dt
 saved+=dt
 if sent<.035:return
 sent=0.
 if not OS.is_process_running(pid):
  message="仿真已停止   "+str(read_file("error"))
  pid=-1
  return
 counter+=1
 var f=FileAccess.open(root.path_join("input"),FileAccess.WRITE)
 if f:
  command.id=counter
  command.pilot=[stick.x,stick.y,stick.z,stick.w]
  f.store_string(JSON.stringify(command))
  f.close()
  command={}
 var packet=read_file("state")
 if packet is Dictionary:
  state=packet
  message="Copter "+packet.version+"   /   %d ÷ %d   "%[packet.count,packet.total]+("已解锁" if packet.armed else "已锁定")
 if param_time>.55:
  param_time=0.
  var dict=read_file("params")
  if dict is Dictionary:rows=dict
