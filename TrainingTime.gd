extends RefCounted
# One file per app session. No account, network or device identifier.
const SUBJECTS=[1,2,3,8]
var folder=""
var file=""
var total=0.
var current=0.
var pending=0.
var by_task={}
var saved=true
var stamp=0
func open(path):
 folder=path
 if DirAccess.make_dir_recursive_absolute(path)!=OK:
  saved=false
  return
 var dir=DirAccess.open(path)
 if not dir:
  saved=false
  return
 for name in dir.get_files():
  if not name.begins_with("training-") or not name.ends_with(".json"):continue
  var data=JSON.parse_string(FileAccess.get_file_as_string(path.path_join(name)))
  if not data is Dictionary or data.get("version")!=1 or not data.get("active_ms") is Dictionary:continue
  for id in SUBJECTS:
   var ms=data.active_ms.get(str(id),0)
   if (ms is float or ms is int) and is_finite(ms) and ms>0:total+=ms*.001
 stamp=int(Time.get_unix_time_from_system())
 file=path.path_join("training-%d-%d-%d.json"%[stamp,OS.get_process_id(),Time.get_ticks_usec()])
func display(seconds):
 var n=floori(seconds+.000001)
 return "%02d:%02d:%02d"%[floori(n/3600.),floori(n/60.)%60,n%60]
func reset():
 flush()
 current=0.
func tick(g,dt):
 if not g.task in SUBJECTS or g.external or g.demo or not g.armed or not g.released or g.state!="飞行" or g.menu!="" or g.physics.on_ground or g.crashed:
  if pending>0 and (g.physics.on_ground or not g.armed or g.menu!=""):flush()
  return
 var u=g.channels()
 var v=g.velocity
 # Require real paired control and motion. Wind drift alone and stick noise are not practice.
 var yawing=absf(u.x)>.06 and absf(g.rate)>deg_to_rad(.7)
 var vertical=absf(u.y)>.06 and absf(v.y)>.035
 var horizontal=Vector2(u.z,u.w).length()>.06 and Vector2(v.x,v.z).length()>.045
 if not (yawing or vertical or horizontal):return
 total+=dt
 current+=dt
 pending+=dt
 var key=str(g.task)
 by_task[key]=by_task.get(key,0.)+dt
 if pending>=5.:flush()
func flush():
 if pending<=0 or file.is_empty():return
 var values={}
 for key in by_task:values[key]=roundi(by_task[key]*1000.)
 var f=FileAccess.open(file+".tmp",FileAccess.WRITE)
 if not f:
  saved=false
  return
 f.store_string(JSON.stringify({"version":1,"session_start":stamp,"active_ms":values}))
 f.flush()
 var ok=f.get_error()==OK
 f.close()
 saved=ok and DirAccess.rename_absolute(file+".tmp",file)==OK
 if saved:pending=0.
