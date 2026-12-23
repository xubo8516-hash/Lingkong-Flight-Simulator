extends SceneTree
func _initialize():
 run.call_deferred()
func run():
 var app=load("res://Exam.tscn").instantiate()
 root.add_child(app)
 app.voice=false
 app.hour=14
 app.wind=0
 app.climate=0
 app.select_task(3)
 app.until=0
 for i in 45:await process_frame
 var prev
 print("FOLIAGE ",app.field.foliage.size()," air ",app.air," cam ",app.cam.position)
 var xbins=[]
 xbins.resize(20)
 xbins.fill(0)
 var peak=[0,0]
 var total=[0,0]
 for n in 30:
  var changed=0
  await RenderingServer.frame_post_draw
  var frame=root.get_texture().get_image()
  if n:
   for band in 2:
    for y in range(0 if band==0 else 42,26 if band==0 else 130,3):
     for x in range(0,frame.get_width(),5):
      var a=frame.get_pixel(x,y)
      var b=prev.get_pixel(x,y)
      total[band]+=1
      if absf(a.r-b.r)+absf(a.g-b.g)+absf(a.b-b.b)>.12:
       peak[band]+=1
       xbins[int(x*20./frame.get_width())]+=1
       changed+=1
  if changed>0:print("diff ",n," ",changed)
  prev=frame
 print("REGIONS ",xbins)
 print("STATIONARY ",root.size," top / fence band changed samples ",peak," of ",total)
 # Sweep a runway view, looking for narrow transient scanlines unlike both neighbouring rows.
 app.select_task(10)
 app.view=3
 app.until=0
 app.craft.position+=Vector3.UP*24
 app.craft.reset_physics_interpolation()
 var anomalous=0
 var widest=0
 var rows=0
 for frame_id in 80:
  app.craft.rotation=Vector3(.08*sin(frame_id*.095),-PI*.5+frame_id*.005,.13*cos(frame_id*.067))
  app.craft.position.x+=.2
  app.craft.reset_physics_interpolation()
  await RenderingServer.frame_post_draw
  var image=root.get_texture().get_image()
  if frame_id>=5:
   for row in range(1,54):
    var outliers=0
    var width=image.get_width()
    for x in range(0,width,12):
     var a=image.get_pixel(x,row)
     var b=image.get_pixel(x,row-1)
     var c=image.get_pixel(x,row+1)
     var d=prev.get_pixel(x,row)
     var v=Vector3(a.r,a.g,a.b)
     if v.distance_to(Vector3(b.r,b.g,b.b))>.12 and v.distance_to(Vector3(c.r,c.g,c.b))>.12 and v.distance_to(Vector3(d.r,d.g,d.b))>.12:outliers+=1
    rows+=1
    widest=maxi(widest,outliers)
    if outliers*12>width*.38:anomalous+=1
  prev=image
 print("MOVING top rows: ",rows," anomalous ",anomalous," peak outliers ",widest," per ",ceili(root.size.x/12.))
 app.select_task(11)
 var event=InputEventKey.new()
 event.keycode=KEY_W
 event.pressed=true
 Input.parse_input_event(event)
 var start=app.pilot.position
 for i in 55:await physics_frame
 event.pressed=false
 Input.parse_input_event(event)
 var walk=app.pilot.position.distance_to(start)
 for i in 55:await physics_frame
 print("PILOT torso bones ",app.pilot.torso.size()," distance ",walk," rest ",app.pilot.gait)
 quit(int(anomalous>0 or walk<.5 or app.pilot.gait>.02 or app.pilot.torso.size()!=4))
