extends SceneTree
var links=[]
func _initialize():
 for port in ([14551] if "--wk" in OS.get_cmdline_user_args() else [14550,14551]):
  var link=preload("res://Telemetry.gd").new()
  link.v2=port==14551
  if "--plane" in OS.get_cmdline_user_args() and port==14550:
   link.set_vehicle(true,[30.,120.,10.])
   link.wing=true
  link.toggle(port)
  links.append(link)
func _process(_dt):
 for link in links:
  link.tick(Vector3(2,3,-1),Vector3(.1,.4,.2),Vector3(0,1,-2),.3,true,false)
 if Time.get_ticks_msec()>(60000 if "--wk" in OS.get_cmdline_user_args() else 3000):
  print(links[0].status())
  quit()

 return false


