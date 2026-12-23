extends SceneTree
var game
var count=0
var failures=0
func check(b,label):
 print("PASS " if b else "FAIL ",label)
 if not b:failures+=1
func _initialize():
 game=load("res://Exam.tscn").instantiate()
 root.add_child(game)
func _physics_process(dt):
 count+=1
 if count<6:return false
 if count>6:return false
 game.set_physics_process(false)
 game.voice=false
 game.wind=0
 game.random_dir=false
 game.weather(.1)
 game.select_task(3)
 game.gps=true
 game.update_tail()
 check(game.rear_lights.size()>0,"T1600S rear lights bound")
 var led=game.rear_lights[0]
 check(led.emission.g>.9 and led.emission.b<.5,"green GPS tail")
 game.act("gps")
 check(led.emission.b>.9 and led.emission.g<.5 and led.albedo_color.b>.9,"blue attitude tail")
 game.physics.on_ground=false
 game.craft.position.y+=1.5
 game.assess(dt)
 game.act("gps")
 game.assess(dt)
 game.replay()
 game.update_tail()
 check(led.emission.b>.9 and led.emission.g<.5,"replay restores attitude")
 game.cursor=1
 game.update_tail()
 check(led.emission.g>.9 and led.emission.b<.5,"replay restores GPS")
 game.select_task(12)
 game.live=true
 game.mirror.flight_mode=2
 game.update_tail()
 check(led.emission.b>.9,"SITL attitude blue")
 game.mirror.flight_mode=3
 game.update_tail()
 check(led.emission.g>.9,"SITL automatic green")
 game.live=false
 game.select_task(9)
 var w=game.impact
 var h=w.ground(Vector3(0,.4,-10))
 check(abs(h-.08)<.015,"court %.3f"%h)
 check(abs(w.ground(Vector3(470,.4,0))-.05)<.01,"runway")
 var home=Transform3D(Basis.IDENTITY,game.Judge.BASE)
 var air=home.translated(Vector3.UP*2)
 check(not w.contact(home,air,false),"T1600S launch clear")
 var base=Transform3D(Basis(Vector3.UP,-PI*.5),game.Airframe.BASE)
 check(not w.contact(base,base.translated(Vector3.UP*4),true),"F350 launch clear")
 var start=Transform3D(Basis.IDENTITY,Vector3(0,1,-10))
 check(w.contact(start,start.translated(Vector3.BACK*9),false),"fence swept")
 check(w.contact(Transform3D(Basis.IDENTITY,Vector3(408,2,-50)),Transform3D(Basis.IDENTITY,Vector3(408,2,-80)),false),"hangar")
 var tree=false
 var building=false
 for group in w.get_child(0).get_children():
  for c in group.get_children():
   if not tree and str(c.name).begins_with("VEG_TREE"):
    var t=Transform3D(Basis.IDENTITY,c.position+Vector3.UP*.7)
    tree=w.contact(t.translated(Vector3.LEFT*3),t.translated(Vector3.RIGHT*3),false)
   if not building and str(c.name).begins_with("BLD_"):
    var t=Transform3D(Basis.IDENTITY,c.position+Vector3.UP*3)
    building=w.contact(t.translated(Vector3.LEFT*50),t.translated(Vector3.RIGHT*50),false)
   if tree and building:break
  if tree and building:break
 check(tree and building,"tree and repeated buildings")
 for subject in [9,10]:
  game.select_task(subject)
  game.check.ok.fill(true)
  game.arm()
  game.released=true
  game.judge.started=true
  game.craft.position=game.origin()+Vector3.UP*.018
  game.physics.velocity=Vector3(1.,-3.,0.)
  game.physics.on_ground=false
  game._physics_process(dt)
  check(game.physics.on_ground and not game.crashed and game.armed and game.landed_idle,"gear touchdown "+str(subject))
  game.act("enter")
  check(game.armed,"enter cannot bypass lock "+str(subject))
  game.mode=0 if subject==9 else 1
  var throttle=1 if game.mode==0 else 3
  game.sticks.fill(0.)
  game.sticks[throttle]=-1.
  for i in 179:game.landing_step(false,1./60.)
  check(game.armed and game.lock_hold>2.95,"still idling before 3 seconds "+str(subject))
  game.sticks[throttle]=-.5
  game.landing_step(false,dt)
  check(game.armed and game.lock_hold==0.,"partial throttle cancels lock "+str(subject))
  game.sticks[throttle]=-1.
  for i in 100:game.landing_step(false,1./60.)
  game.physics.on_ground=false
  game.landing_step(false,dt)
  check(game.armed and not game.landed_idle and game.lock_hold==0.,"liftoff cancels timer "+str(subject))
  game.physics.on_ground=true
  game.landing_step(true,dt)
  for i in 180:game.landing_step(false,1./60.)
  check(not game.armed and game.rpm==0. and game.state=="准备","three seconds to lock "+str(subject))
  var arrival=game.craft.transform.translated(Vector3.UP*.2)
  check(not game.unsafe_contact(arrival,true,true,false),"remote rotor landing "+str(subject))
  if subject==10:check(game.unsafe_contact(arrival,true,true,true),"cruise impact")
  var tilted=Transform3D(Basis(Vector3.FORWARD,1.),arrival.origin)
  check(game.unsafe_contact(tilted,false,true,false),"blade or wing strike "+str(subject))
 game.mode=0
 game.select_task(2)
 game.arm()
 game.released=true
 game.craft.position=game.origin()+Vector3.UP*.02
 game.physics.on_ground=false
 game.assess(dt)
 game.physics.velocity=Vector3.DOWN*3.
 game._physics_process(dt)
 check(game.armed and game.landed_idle and game.judge.done=="提前着陆","early training landing idles")
 game.sticks[1]=-1.
 for i in 180:game.landing_step(false,1./60.)
 check(not game.armed and game.state=="成绩" and game.reason=="提前着陆","early landing scored on lock")
 game.select_task(9)
 game.arm()
 game.released=true
 game.craft.position=Vector3(0,1,-6.)
 game.physics.on_ground=false
 game._physics_process(dt)
 check(game.crashed and w.burst.visible and not game.armed,"fence impact, explosion and disarm")
 game.reset()
 check(not game.crashed and not w.burst.visible,"reset")
 game.select_task(10)
 var p=game.plane
 p.animate(.1,Vector4.ONE,72.)
 check(p.surfaces[0][0].basis.is_equal_approx(p.surfaces[0][1]),"rotor mode neutral aileron")
 game.check.ok.fill(true)
 game.arm()
 game.released=true
 game._physics_process(dt)
 game.sticks=[0.,1.,.4,0.]
 for i in 120:game.fly(1./60.)
 print("Motor test ",game.craft.position, " angular speeds ",p.speeds)
 check(game.craft.position.y>1. and not is_equal_approx(p.speeds[0],p.speeds[1]),"differential rpm")
 p.blend=1.
 p.cruise=true
 p.animate(.1,Vector4.ONE,72.)
 check(not p.surfaces[0][0].basis.is_equal_approx(p.surfaces[0][1]),"cruise aileron")
 print("WORLD FAILURES ",failures)
 quit(failures)
 return false
