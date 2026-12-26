extends SceneTree
var lab
var count=0
var errors=0
func _initialize():start.call_deferred()
func check(ok,what):
 count+=1
 if not ok:
  errors+=1
  push_error("FAIL "+str(what))
func shot(name):
 if not "--shots" in OS.get_cmdline_user_args():return
 var st=lab.stage
 st.span=st.goal
 st.center=st.target
 st.amount=st.spread
 st.pose()
 for j in 5:await RenderingServer.frame_post_draw
 var img=root.get_texture().get_image()
 print(name," ",img.save_png(OS.get_environment("UAV_VIEWS").path_join(name+".png")))
func start():
 root.mode=Window.MODE_WINDOWED
 root.size=Vector2i(1440,840)
 root.gui_embed_subwindows=true
 lab=load("res://UAVLab/Lab.tscn").instantiate()
 lab.mode=5
 root.add_child(lab)
 await process_frame
 var st=lab.station_ui
 var loom=st.loom
 loom.path="user://test_f450_loom.cfg"
 await shot("assembly")
 for v in 3:
  st.index=0
  st.change(v)
  st.inspect_part(0)
  await shot("board"+str(v))
  var fc=lab.stage.get_part("Controller/Board"+str(v))
  if v!=2:
   var lid=fc.get_node("TopShell")
   for j in lab.stage.model.PORTS[v].size():
    var jack=fc.get_node("Port"+str(j))
    check(absf(jack.position.y+3.45-(lid.position.y+lid.scale.y))<.0001,"flush rim")
  else:
   for j in lab.stage.model.PORTS[2].size():
    var jack=fc.get_node("Port"+str(j))
    check(jack.transform.translated_local(Vector3.UP*3.45).origin.is_equal_approx(lab.stage.model.mini_jack(j).origin),"side rim")
   lab.stage.focus(Vector3(0,.04,-.015),.075,PI-.32,.27)
   await shot("mini_front")
  lab.stage.focus(Vector3(0,.044,-.008),.097,.34,.12)
  await shot("flush"+str(v))
  st.inspect_part(4)
  await shot("pwm_empty"+str(v))
  for i in 21:
   check(not st.apply(-1),[i,"reject"])
   if i==11:
    st.selected=true
    check(not st.apply(1),"reject unverified")
    lab.rebuild()
    loom.open(st)
    if v==0:await shot("wire_start")
    loom.preset(2)
    check(not loom.check(),"TX TX")
    loom.save_map(true)
    check(loom.w!=null,"blocked")
    if v==0:await shot("wire_wrong")
    loom.preset(3)
    check(not loom.check(),"polarity")
    loom.change_profile()
    for j in [0,1,2,5]:
     loom.select_a(j)
     loom.select_b([3,2,1,-1,-1,0][j])
    check(loom.check(),"different order")
    if v==0:await shot("adapter")
    loom.change_profile()
    loom.preset(2)
    loom.select_a(1)
    loom.select_b(1)
    loom.select_a(2)
    loom.select_b(2)
    loom.inspect()
    check(loom.ok,"manual repair")
    loom.save_map(false)
    loom.preset(0)
    loom.restore()
    check(loom.ok,"saved loom")
    if v==0:await shot("wire_fixed")
    loom.save_map(true)
    await process_frame
    check(st.selected,"applied")
   if st.wiring():st.selected=true
   if i==15:
    st.inverted=true
    check(not st.apply(5),"reversed servo lead")
    st.inverted=false
   if i==18:
    lab.rebuild()
    await shot("pwm_guide"+str(v))
   check(st.apply(i-10 if st.wiring() else i),[i,"confirm"])
   if i==11:
    lab.rebuild()
    await shot("connected"+str(v))
  lab.rebuild()
  check(st.index==21,"complete")
  st.inspect_part(4)
  await shot("pwm"+str(v))
  if v in [0,1,2]:
   var bank=lab.stage.get_part("Controller/Board"+str(v)+"/PWM_Bay")
   for i in 4:
    var plug=lab.stage.get_part("Harness"+str(5+i)+"/ServoPlug")
    var slot=lab.stage.model.PWM_ORDER[i]
    var pin=bank.get_node("Pin_%d_0"%[[10,16,12][v]-slot])
    for core in 3:check(plug.get_parent().has_node("Core"+str(core)),"three cores")
    check(absf(pin.global_position.x-plug.global_position.x)<.00001,"aligned")
    check(pin.global_position.z+.00115<bank.global_position.z,"recess")
  st.one_lead(1)
  await shot("three"+str(v))
  st.inspect_part(3)
  if v==0:
   await shot("complete")
   st.inspect_part(1)
   await shot("arm")
   st.inspect_part(2)
   await shot("tx")
  st.undo()
  check(st.index==20,"undo")
 lab.switch(4)
 await shot("hero")
 lab.switch(1)
 await shot("explode")
 lab.open_lesson(0,0)
 await shot("lift")
 lab.open_lesson(1,0)
 await shot("motor")
 lab.switch(6)
 var t=st.tuning
 t.file="user://test_f450_tuning.cfg"
 for i in 2:
  t.change(i,0)
  print(t.VERSION[i]," rows ",t.items.size())
  check(t.items.size()==[4517,2477][i],"metadata")
  check(t.validate(t.active,"3.6")!="","range")
  check(t.validate(t.active,"NaN")!="","invalid")
  for axis in 3:
   t.change(i,axis)
   var prev=t.data.duplicate()
   t.field.text="0.32"
   t.commit()
   check(prev!=t.data,"response")
   t.reset()
  t.change(i,0)
  t.clock=.92
  await shot("tuning"+str(i))
  t.manual()
  t.pilot=Vector4(.21,.4,.35,-.18)
  for k in 75:t.animate(lab,.016)
  check(t.plant.position.y>.2 and absf(t.plant.attitude.z)>.02,"plant dynamics")
  await shot("manual"+str(i))
  t.bench()
 test_rc()
 print("F450 CHECKS ",count," FAILURES ",errors)
 quit(int(errors>0))

func test_rc():
 var r=preload("res://UAVLab/RcCalibration.gd").new()
 r.file="user://test_only_rc.cfg"
 r.connect_device(812,"Synthetic")
 r.begin()
 var a=[0.,0.,0.,0.,0.,0.,0.,0.,0.,0.]
 r.raw=a
 for id in [3,1,2,0]:
  r.start()
  for k in 5:
   a[id]=.01*k
   r.sample(a,.025)
  check(r.running,"ignore jitter")
  if id==1:
   a[3]=.9
   for k in 12:r.sample(a,.02)
   check(not r.running and r.step==1,"duplicate rejection")
   a[3]=0.
   r.start()
  a[id]=-.7 if id==3 else .8
  for k in 12:
   if r.running:r.sample(a,.02)
  a[id]=0.
  check(not r.running,"bind")
 r.start()
 for k in 38:
  if r.running:r.sample(a,.02)
 for id in [3,1,2,0]:
  r.start()
  for v in [-.85,.93,0.]:
   a[id]=v
   for k in 22:
    if r.running:r.sample(a,.02)
 check(r.step==-1 and r.profile.size()==4,"save profile")
 a[3]=-.85
 check(is_equal_approx(r.read(1,0),1.),"normalized throttle")
 r.connect_device(-1,"")
 check(r.profile.is_empty(),"disconnect")
