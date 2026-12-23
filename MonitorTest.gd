extends SceneTree
var mirror=preload("res://NativeView.gd").new()
func _process(_delta):
 mirror.poll()
 if not mirror.base.is_empty() and mirror.last>0:
  print("VIEW PASS ",mirror.base," ",mirror.rot," ",mirror.pos)
  quit()
 elif Time.get_ticks_msec()>22000:
  print("No location ",mirror.status()," sys ",mirror.sysid)
  quit(1)
 return false

