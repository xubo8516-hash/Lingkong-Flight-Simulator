extends SceneTree
const Judge=preload("res://Judge.gd")
var failures=0
var g
func check(ok,title):
 print("PASS " if ok else "FAIL ",title)
 if not ok:failures+=1
func _initialize():
 run.call_deferred()
func run():
 g=load("res://Exam.tscn").instantiate()
 root.add_child(g)
 g.set_physics_process(false)
 g.voice=false
 g.wind=0
 g.random_dir=false
 await physics_frame
 for offset in [-1.,1.]:
  var spin=Judge.new()
  spin.configure(2,g.DEFAULTS)
  var edge=Judge.CENTER+Vector3.RIGHT*offset*2.
  spin.tick(edge-Vector3.UP*.01,0,Vector3.ZERO,0,false,0,.016)
  check(spin.phase==0,"1.49 m remains below start")
  spin.tick(edge,0,Vector3.ZERO,0,false,0,.016)
  check(spin.phase==2 and spin.base_alt==1.5,"1.50 m and exactly 2 m from centre ready immediately")
  var start=edge-Vector3.RIGHT*offset*.17
  spin.tick(start,0,Vector3.ZERO,0,false,0,.016)
  for i in 620:
   var pos=start if i==0 else start+Vector3.RIGHT*offset*2.
   spin.tick(pos,(i+1)*TAU/610.,Vector3.ZERO,0,false,0,1./60.)
  check(spin.done=="完成" and absf(spin.spin_x-start.x)<.0001,"drift within two metres of actual rotation start accepted")
  var miss=Judge.new()
  miss.configure(2,g.DEFAULTS)
  for i in 50:miss.tick(start,i*.01,Vector3.ZERO,0,false,0,.016)
  for i in 3:miss.tick(start-Vector3.RIGHT*offset*2.01,.5,Vector3.ZERO,0,false,0,.016)
  check(miss.code=="20104","drift outside pivot but inside original cylinder rejected")
 for subject in [2,3,4,5,6,7,8]:
  g.select_task(subject)
  var original=g.gps
  g.act("gps")
  check(g.gps!=original,"manual mode toggle "+str(subject))
  g.act("gps")
 var rapid=Judge.new()
 rapid.configure(4,g.DEFAULTS)
 for i in 90:rapid.tick(Judge.CENTER,i*.02,Vector3.ZERO,0,false,0,.016)
 check(rapid.code=="20107","default angular speed check")
 var pull=Judge.new()
 pull.configure(3,g.DEFAULTS)
 for i in 186:pull.tick(Judge.CENTER,0.,Vector3.ZERO,0,false,0,1./60.)
 for i in 4:pull.tick(Judge.CENTER+Vector3(6,0,-6),-PI/2+i*.01,Vector3.RIGHT,0,false,0,1./60.)
 check(pull.code=="20208","default pullback check")
 g.select_task(11)
 g.pilot.look_delta(Vector2(106,34))
 check(g.pilot.course<0 and g.pilot.pitch<0,"mouse controls yaw and pitch")
 g.act("view")
 var prior=g.pilot.course
 g.pilot.look_delta(Vector2(-35,0))
 check(g.pilot.course>prior,"same first person mouse rule")
 g.act("view")
 g.pilot.reset_motion()
 g.select_task(0)
 var j=Judge.new()
 j.configure(4,g.DEFAULTS)
 for i in 186:j.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,1./60.)
 check(j.phase==2 and j.logs.is_empty(),"spin ready after entry")
 for i in 601:j.tick(Judge.CENTER,i*TAU/600.,Vector3.ZERO,0,false,0,1./60.)
 check(j.next==3 and j.results.size()==1 and j.results[0].passed,"automatic exam transition")
 for i in 186:j.tick(Judge.CENTER,0,Vector3.ZERO,0,false,0,1./60.)
 var pos=Judge.CENTER+Vector3(6,0,-6)
 for i in 3:j.tick(pos,-PI/2,Vector3.RIGHT*4.,0,false,0,.1)
 check(j.done=="","two consecutive samples tolerated")
 j.tick(pos,-PI/2,Vector3.RIGHT*3.,0,false,0,.1)
 check(j.counts.fast==0,"valid speed resets counter")
 for i in 3:j.tick(pos,-PI/2,Vector3.RIGHT*.2,0,false,0,.1)
 check(j.code=="20202" and j.total_score()==50. and j.results.size()==2,"first fault terminates and mean 50")
 j.tick(pos,-PI/2,Vector3.RIGHT*4.,0,false,0,.1)
 check(j.code=="20202" and j.results.size()==2,"immutable end state")
 for wing in [false,true]:
  g.demonstrate(wing)
  var high=0.
  var maxbank=0.
  var phases=[]
  for i in 7200:
   g._physics_process(1./60.)
   high=maxf(high,g.craft.position.y)
   maxbank=maxf(maxbank,absf(g.craft.rotation.z))
   if not g.demo or g.crashed:break
   if not phases.has(g.demo.caption):phases.append(g.demo.caption)
   if g.demo.finished:break
  print("DEMO ",wing," ",g.state," reason ",g.reason," step ",g.judge.step," position ",g.craft.position," peak ",high," max bank ",maxbank," ",phases)
  check(g.demo!=null and g.demo.finished and not g.crashed and (g.reason=="完成" if not wing else g.craft.position.distance_to(g.origin())<.05 and phases.size()>=10),"demo completed")
  if not wing:
   check(g.craft.position.distance_to(Judge.CENTER)<.001 and g.total==100.,"demo closes at centre with 100")
   var track=[]
   for frame in g.frames:
    var p0=frame[0].origin
    track.append({"ts_ms":roundi(frame[6]*1000),"x":p0.x,"y":Judge.CENTER.z-p0.z,"alt":p0.y-Judge.BASE.y,"yaw":-rad_to_deg(frame[0].basis.get_euler().y),"speed":Vector2(frame[1].x,frame[1].z).length()})
   var output=FileAccess.open("res://../../audit/demo9-track.json",FileAccess.WRITE)
   output.store_string(JSON.stringify(track))
   output.close()
   print("DEMO verdict ",g.judge.last_ms," ms, last recorded frame ",track.back().ts_ms)
 g.act("demoR")
 for k in 3800:
  g._physics_process(1./60.)
  if g.demo.finished:break
 check(g.demo.finished and g.total==100. and g.judge.side_start==1 and g.frames[565][0].origin.z < Judge.CENTER.z,"northbound right-first demo scores 100")
 g.select_task(3)
 g.arm()
 g.released=true
 g.physics.on_ground=false
 g.craft.position=Judge.CENTER
 for i in 190:g.assess(1./60.)
 g.craft.position+=Vector3(6.,0.,-6.)
 g.yaw=-PI/2
 g.velocity=Vector3.RIGHT*3.2
 for i in 4:g.assess(1./60.)
 check(g.state=="成绩" and g.total==0 and g.judge.code=="20203" and g.frames[-3][4] and not g.frames[-4][4],"failure and red replay window")
 g.act("reset")
 check(g.judge.attempt==2,"explicit repeat starts new attempt")
 g.select_task(2)
 g.arm()
 g.physics.on_ground=false
 g.craft.position=Judge.CENTER
 g.assess(.02)
 g.finish("提前结束")
 check(g.state=="成绩" and not g.judge.results[0].completed and not g.judge.results[0].passed and g.total==100.,"incomplete item remains unpassed with no deduction")
 g.select_task(11)
 var p=g.pilot
 var box=StaticBody3D.new()
 box.collision_layer=4
 var shape=CollisionShape3D.new()
 shape.shape=BoxShape3D.new()
 shape.shape.size=Vector3(7,3,.2)
 box.add_child(shape)
 g.add_child(box)
 box.position=Vector3(4,1.4,-14)
 p.position=Vector3(3,.08,-13)
 await physics_frame
 p.velocity=Vector3(0,0,-3)
 for i in 30:
  p.velocity=Vector3(0,0,-3)
  p.move_and_slide()
 var at=p.position
 for i in 30:
  p.velocity=Vector3(2,0,-2)
  p.move_and_slide()
 var along=p.position
 for i in 20:
  p.velocity=Vector3(0,0,2)
  p.move_and_slide()
 print("WALK ",at," ",along," ",p.position)
 check(at.z> -14 and along.x>at.x+.6 and p.position.z>along.z+.4,"wall gliding and retreat")
 check(g.ambience.loops.size()==5,"five sound layers")
 g.select_task(9)
 g.armed=true
 g.rpm=86.
 g.velocity=Vector3.ZERO
 for k in 85:g.ambience.update(g,1./60.)
 var pitch=g.ambience.loops.lift.pitch_scale
 g.velocity=Vector3.FORWARD*8.
 for k in 85:g.ambience.update(g,1./60.)
 check(g.ambience.loops.lift.pitch_scale>pitch,"rpm pitch follows speed")
 g.armed=false
 g.velocity=Vector3.ZERO
 for k in 120:g.ambience.update(g,1./60.)
 check(g.ambience.loops.lift.volume_linear<.001,"motors silent when disarmed")
 g.judge.correction=Vector3.LEFT
 g.craft.rotation.y=0.
 check(g.coach(1)=="向左打副翼","body left")
 g.craft.rotation.y=PI
 check(g.coach(1)=="向右打副翼","body reversed")
 var feed=preload("res://NativeView.gd").new()
 var home=g.Airframe.BASE
 feed.pos=Vector3(0,.02,0)
 feed.target(.1,home)
 feed.armed=true
 feed.pos.y=34
 feed.target(.15,home)
 check(feed.airborne,"SITL climbing")
 feed.reported_landed=true
 feed.pos.y=9.2
 var ground=feed.target(.1,home)
 check(not feed.airborne and absf(ground.y-home.y)<.01,"landed state with baro offset")
 print("REVISION FAILURES ",failures)
 quit(failures)
