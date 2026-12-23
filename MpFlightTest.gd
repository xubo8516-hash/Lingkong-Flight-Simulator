extends SceneTree
func _initialize():
 run.call_deferred()
func run():
 var g=load("res://Exam.tscn").instantiate()
 root.add_child(g)
 g.voice=false
 g.wind=0
 g.random_dir=false
 g.select_task(10)
 g.air=Vector3.ZERO
 for k in 5:
  g.check.begin(k,g.craft.rotation.y)
  for i in 250:g.check.step(g.craft,g.plane,g.air,.02)
 assert(g.check.ready(g.air,g.craft.rotation.y))
 g.begin_link("wing")
 print("MP wing ",g.dispatch.folder)
 var peak=0.
 var speed=0.
 var seq=0
 var time=Time.get_ticks_msec()
 var last=0
 var p=Vector3.ZERO
 var landed=false
 var published=false
 while g.external and not g.crashed and Time.get_ticks_msec()-time<290000:
  await physics_frame
  if not g.external:break
  if not published and g.dispatch.info.get("sim",false) and g.live:
   var f=FileAccess.open("res://../../audit/mpJob.txt",FileAccess.WRITE)
   if f:
    f.store_string(g.dispatch.folder)
    f.close()
    published=true
  p=g.craft.position-g.origin()
  seq=maxi(seq,g.mirror.seq_wp)
  peak=maxf(peak,p.y)
  speed=maxf(speed,g.velocity.length())
  if Time.get_ticks_msec()>last:
   last=Time.get_ticks_msec()+3000
   print("flight ",g.live," ",g.armed," #",g.mirror.seq_wp," ",p," speed ",g.velocity.length()," wing ",g.plane.blend," ",g.dispatch.info.get("text",""))
  if peak>10 and g.live and not g.armed and p.y<1:
   landed=true
   break
  if FileAccess.file_exists("res://../../audit/mpAbort"):break
 var ok=landed and peak>20 and speed>12 and seq>=7 and absf(p.x-100)<22 and not g.crashed
 print("MP RESULT ",ok," peak ",peak," speed ",speed," sequence ",seq," final ",p," crashed ",g.crashed," landed ",landed," ",g.dispatch.info)
 g.dispatch.close()
 quit(int(not ok))
