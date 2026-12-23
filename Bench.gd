extends SceneTree
var app
func _initialize():
 app=load("res://Exam.tscn").instantiate()
 root.add_child(app)
 run.call_deferred()
func run():
 app.voice=false
 app.hour=14
 app.wind=0
 app.climate=0
 root.mode=Window.MODE_WINDOWED
 await process_frame
 root.size=Vector2i(1280,720)
 for id in [3,10,11]:
  app.select_task(id)
  for n in 26:await process_frame
  var times=[]
  var start=Time.get_ticks_usec()
  var prev=start
  for j in 108:
   await process_frame
   var now=Time.get_ticks_usec()
   times.append((now-prev)/1000.)
   prev=now
  times.sort()
  print("BENCH ",root.size," scene ",id," FPS %.2f p95 %.1f ms"%[108000000./(prev-start),times[102]]," draws ",RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME))
 quit()
