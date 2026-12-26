extends SceneTree
var lab
var st
var view
var errors=0
var cases=0
func _initialize():start.call_deferred()
func test(ok,detail):
 cases+=1
 if not ok:
  errors+=1
  push_error("FAIL "+str(detail))
func shot(key):
 view.center=view.target
 view.span=view.goal
 view.pose()
 if "--shots" not in OS.get_cmdline_user_args():return
 for k in 3:await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png(OS.get_environment("UAV_VIEWS").path_join(key+".png"))
func mouse(pos):
 var m=InputEventMouseMotion.new()
 m.position=pos
 root.push_input(m,true)
 for pressed in [true,false]:
  var e=InputEventMouseButton.new()
  e.position=pos
  e.button_index=MOUSE_BUTTON_LEFT
  e.pressed=pressed
  root.push_input(e,true)
func click_button(title):
 for b in lab.ui.find_children("*","Button",true,false):
  if b.text==title:
   mouse(b.get_global_rect().get_center())
   return
 test(false,title)
func start():
 root.mode=Window.MODE_WINDOWED
 root.size=Vector2i(1440,840)
 root.gui_embed_subwindows=true
 for dark in [true,false]:
  lab=load("res://UAVLab/Lab.tscn").instantiate()
  lab.mode=5
  lab.dark=dark
  root.add_child(lab)
  st=lab.station_ui
  view=lab.stage
  await process_frame
  test(lab.canvas.get_luminance()<.2 if dark else lab.canvas.get_luminance()>.7,"palette")
  st.index=13
  lab.rebuild()
  view.isolate(["GNSS","Controller","Harness2"])
  view.focus(Vector3(.018,.071,-.02),.172,-.46,.46)
  await shot("gps_"+str(dark))
  for v in 3:
   st.fc=v
   st.index=15
   st.inverted=false
   lab.rebuild()
   for j in 4:
    var ix=15+j
    var channel=view.model.PWM_ORDER[j]
    var wire=view.get_part("Harness"+str(5+j))
    await shot("pending_"+str(v)+"_"+str(j) if dark else "day_"+str(j))
    var plug=wire.get_node("ServoPlug")
    test(wire.visible and absf(plug.position.z-view.model.lip(v)-12)<.01,"open")
    if j==0:
     st.flip()
     click_button("插入 "+st.ports()[5]+"   ·   三芯")
     test(st.index==ix and "反向" in st.note,"reject reverse")
     st.flip()
     st.click(6)
     test(st.index==ix and "不匹配" in st.note,"reject wrong")
     plug=wire.get_node("ServoPlug")
    if j==0 or j==3:
     var pos=view.screen(plug,Vector3(0,0,3))
     mouse(view.get_global_transform()*pos)
    elif j==1:
     var bank=view.get_part("Controller/Board"+str(v)+"/PWM_Bay")
     mouse(view.get_global_transform()*view.screen(bank,Vector3(view.model.pwm_x(v,channel),0,-1.4)))
    else:click_button("插入 "+st.ports()[5+j]+"   ·   三芯")
    test(st.index==ix+1,[dark,v,j,"click",st.note])
    if st.index!=ix+1:
     print("Abort missing insertion at ",ix)
     quit(1)
     return
    test(absf(wire.get_node("ServoPlug").position.z-view.model.lip(v))<.01,"seated")
   st.inspect_part(4)
   await shot("done_"+str(v)+"_"+str(dark))
  if dark:
   st.index=11
   lab.rebuild()
   st.loom.open(st)
   st.loom.preset(2)
   st.loom.inspect()
   await shot("dark_loom")
   st.loom.close()
  lab.switch(6)
  var t=st.tuning
  t.file="user://isolated_interaction.cfg"
  for f in 2:
   t.cfg.clear()
   t.change(f,0)
   for id in t.items:
    var row=t.explain(id)
    if row[0]=="" or row[1]=="":test(false,id)
   for id in t.gains:test(id in t.notes,id)
   t.filter("横滚")
   test(t.list.item_count>=6,"Chinese search")
   t.filter(t.names(0)[1])
   var old=t.ripple
   t.field.text="0.5"
   t.commit()
   print("STEP ",f," ripple ",old," -> ",t.ripple," ",t.diagnosis())
   test(t.ripple>old+.3 and t.crossings>=3,"oscillations")
   t.clock=1.4
   await shot("osc_"+str(f)+"_"+str(dark))
   t.manual()
   t.pilot=Vector4(.1,.33,.4,.15)
   for k in 36:t.animate(lab,.016)
   var old_plant=t.plant
   var old_angle=t.plant.attitude
   t.field.text="0.17"
   t.commit()
   test(t.plant==old_plant and t.plant.attitude==old_angle and absf(t.plant.gains[0][1]-.17)<.0001,"live gains")
   t.animate(lab,.016)
   await shot("hot_"+str(f)+"_"+str(dark))
   t.bench()
  lab.queue_free()
  await process_frame
 print("INTERACTIONS ",cases," FAILURES ",errors)
 quit(int(errors>0))
