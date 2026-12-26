extends SceneTree
func _initialize():start.call_deferred()
func start():
 root.mode=Window.MODE_WINDOWED
 root.size=Vector2i(1440,840)
 var lab=load("res://UAVLab/Lab.tscn").instantiate()
 lab.mode=6
 root.add_child(lab)
 await process_frame
 var t=lab.station_ui.tuning
 t.connect_sim()
 var now=Time.get_ticks_msec()
 var sent=false
 var armed_at=0
 var last_arm=0
 var success=false
 while t.online and t.live.pid>0 and Time.get_ticks_msec()-now<52000:
  await create_timer(.08).timeout
  var s=t.live.state
  if s.is_empty():continue
  if s.total==0 or t.live.rows.size()<s.total:continue
  if not sent:
   t.filter("ATC_RAT_RLL_P")
   if t.active!="ATC_RAT_RLL_P":break
   t.field.text="0.151"
   t.commit()
   sent=true
  if not " OK " in s.ack:continue
  if not s.armed:
   if Time.get_ticks_msec()-last_arm>2500:
    last_arm=Time.get_ticks_msec()
    t.arm()
   continue
  if armed_at==0:armed_at=Time.get_ticks_msec()
  var sec=(Time.get_ticks_msec()-armed_at)*.001
  t.pilot=Vector4(.13 if sec>2.1 else 0.,.4 if sec<2.3 else .05,.24 if sec>2.1 else 0.,.12 if sec>2.1 else 0.)
  if s.alt>1. and abs(s.roll)>.05:
   print("F450 SITL PASS ",s)
   if "--shots" in OS.get_cmdline_user_args():
    await RenderingServer.frame_post_draw
    root.get_texture().get_image().save_png(OS.get_environment("UAV_VIEWS").path_join("sitl.png"))
   success=true
   break
 if not success:print("F450 SITL failed ",t.live.state,t.live.message)
 lab.switch(5)
 quit(0 if success else 1)
