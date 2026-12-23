extends SceneTree
func _initialize():
 run.call_deferred()
func run():
 var app=load("res://Exam.tscn").instantiate()
 root.add_child(app)
 app.voice=false
 app.wind=0
 app.weather(.1)
 var mode=OS.get_cmdline_user_args()[-1]
 app.select_task(10 if mode=="wing" else 12)
 app.check.ok.fill(true)
 await physics_frame
 app.begin_link(mode)
 print("start ",app.dispatch.folder)
 var samples=0
 var latencies=[]
 var expected=0
 var ready_at=0
 var sent=0
 var applied=false
 var released=false
 var lo=10000.
 var hi=-10000.
 var begin=Time.get_ticks_msec()
 while Time.get_ticks_msec()-begin<21700 and not app.crashed and app.external:
  await physics_frame
  if app.live:
   samples+=1
   if mode!="wing":
    # Inject known deflections at the dispatch boundary, without OS focus.
    var now=Time.get_ticks_msec()
    if app.dispatch.info.get("sim",false) and not ready_at:ready_at=now
    if ready_at and now-ready_at<7200:
     if not expected or (applied and now-sent>260):
      expected=1620 if expected==1580 else 1580
      sent=now
      applied=false
     app.dispatch.rc_active=true
     app.dispatch.rc_send(Vector4(.1,-.96,(expected-1500)/500.,.16))
     app.dispatch.rc_active=false
     if not applied and app.mirror.rc_values==[expected,1420,1020,1550]:
      applied=true
      latencies.append(now-sent)
    elif ready_at and now-ready_at>7750 and latencies and app.mirror.rc_values.size()==4 and app.mirror.rc_values[0]==1500:
     released=true
     break
   lo=minf(app.mirror.pos.y,lo)
   hi=maxf(app.mirror.pos.y,hi)
 latencies.sort()
 print("RC echo ms sorted ",latencies)
 print("samples ",samples," alt ",lo," to ",hi," crashed ",app.crashed," pose ",app.craft.position," stats ",app.dispatch.info)
 print("rc ",app.mirror.rc_values," echoed ",latencies.size()," released ",released)
 app.dispatch.close()
 quit(int(samples<100 or app.crashed or (mode!="wing" and (not released or latencies.size()<10))))
