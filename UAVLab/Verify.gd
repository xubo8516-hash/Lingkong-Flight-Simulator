extends SceneTree
var lab
var args
var count=0
func _initialize():call_deferred("start")
func snap(file):
 if not file in args:return
 lab.stage.center=lab.stage.target
 lab.stage.span=lab.stage.goal
 lab.stage.amount=lab.stage.spread
 lab.stage.pose()
 for i in 5:await RenderingServer.frame_post_draw
 var im=root.get_texture().get_image()
 var dest=OS.get_environment("UAV_VIEWS").path_join(file+".png")
 print(file," ",im.save_png(dest)," ",im.get_size())
func check(ok,what):
 if not ok:
  push_error("failed "+str(what))
  quit(1)
 count+=1
func start():
 root.size=Vector2i(1440,840)
 args=OS.get_cmdline_user_args()
 lab=load("res://UAVLab/Lab.tscn").instantiate()
 root.add_child(lab)
 await process_frame
 await process_frame
 await snap("Lift")
 for i in 6:
  for j in lab.Data.chapters[i].size():
   lab.open_lesson(i,j)
   check(lab.metrics.size()==4,[i,j])
   await process_frame
   await snap(["Foil","Motor","ESC","Battery","Attitude","GPS"][i]+str(j))
   lab.details(false)
   await process_frame
   lab.close()
 lab.switch(4)
 await snap("Home")
 lab.switch(1)
 for i in 14:
  lab.choose(i)
  await process_frame
  if i==11:await snap("Explode")
  lab.primary()
  await process_frame
  lab.primary()
 lab.switch(2)
 lab.primary()
 check(lab.paused,"pause")
 lab.primary()
 lab.switch(3)
 for j in 3:
  lab.start_job(j)
  lab.next_task()
  while lab.task<lab.Data.steps[j].size():
   await process_frame
   var t=lab.task
   if j==1 and t==4:
    lab.station()
    lab.test_spin()
    lab._process(1.6)
    lab.swap()
    lab.test_spin()
    lab._process(1.6)
    check(lab.test_state==3,"station")
    lab.next_task()
   elif j==2 and t==2:lab.next_task()
   else:
    if lab.is_pins():
     lab.select_tool(1)
     lab.select_hex(2.5)
    else:lab.select_tool(0)
    lab.stage.span=lab.stage.goal
    lab.stage.center=lab.stage.target
    lab._process(.02)
    await snap("T"+str(j+1)+"_"+str(t))
    check(lab.markers.size()>0,[j,t])
    for a in lab.markers:
     check(a[0].visible,[j,t,a[2],a[0].position])
    var item=lab.markers[-1] if lab.is_pins() and lab.taken.size()%2 else lab.markers[0]
    lab.action(item[2],item[3])
  check(lab.complete[j],"done")
 print("CHECKS ",count)
 quit()

