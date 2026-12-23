extends SceneTree
var scene
var high=0.
var distance=0.
var tilt=0.
func _initialize():
 scene=load("res://Exam.tscn").instantiate()
 root.add_child(scene)
 launch.call_deferred()
func launch():
 scene.voice=false
 scene.wind=0
 scene.select_task(12)
 scene.act("mp" if "--mp" in OS.get_cmdline_user_args() else "wk")
 print("Worker ",scene.dispatch.pid," ",scene.dispatch.folder)
func _process(_dt):
 if not scene.is_node_ready() or scene.task!=12:return false
 var p=scene.craft.position-scene.origin()
 high=maxf(high,p.y)
 distance=maxf(distance,Vector2(p.x,p.z).length())
 tilt=maxf(tilt,absf(scene.craft.rotation.x))
 if high>1. and not scene.armed and scene.live and p.y<.3 or Time.get_ticks_msec()>140000 or not scene.external:
  var ok=high>2. and distance>2 and distance<9 and tilt>.01 and scene.live and not scene.armed and p.y<.3
  print("SYNC ",ok," peak ",high," travel ",distance," pitch ",tilt," seq ",scene.mirror.seq_wp," pos ",p)
  scene.dispatch.close()
  quit(0 if ok else 1)
 return false

