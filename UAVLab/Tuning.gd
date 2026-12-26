extends RefCounted
# F450 educational rotational plant, SI units, fixed 4 ms steps.
const TABLES=[preload("res://UAVLab/Copter463.gd").ROWS,preload("res://UAVLab/PX415.gd").ROWS]
const VERSION=["Copter 4.6.3","PX4 1.15"]
var file="user://f450_params.cfg"
var cfg=ConfigFile.new()
var firmware=0
var axis=0
var pilot=Vector4.ZERO
const Plant=preload("res://UAVLab/Plant.gd")
var live=preload("res://UAVLab/Live.gd").new()
var ripple=0.
var crossings=0
var settle_error=0.
var motor_data=[]
const Guide=preload("res://UAVLab/ParamGuide.gd")
var notes={}
var guide
var description
var subtext
var plant
var online=false
var realtime=false
var accum=0.
var readout
var msg
var summary
var nums=0
var last_ack=""
var values_box
var req_time=0.
func leave():
 online=false
 realtime=false
 live.stop()
func manual():
 leave()
 accum=0.
 plant=Plant.new()
 plant.configure(self)
 realtime=true
 lab.rebuild()
func bench():
 leave()
 run(false)
 lab.rebuild()
func connect_sim():
 leave()
 firmware=0
 load_table(0)
 online=live.start()
 if not online:
  result.text=live.message
  return
 nums=0
 query=""
 active="ATC_RAT_RLL_P"
 lab.rebuild()
func arm():
 if online:live.command.arm=true
func tick_flight(dt):
 var a=Vector3.ZERO
 var altitude=0.
 var rpm=0.
 if online:
  live.tick(dt,pilot)
  summary.text=live.message
  var d=live.state
  if nums!=live.rows.size():
   nums=live.rows.size()
   var key=active
   filter(query)
   for j in list.item_count:
    if list.get_item_text(j)==key:
     list.select(j)
     list.ensure_current_is_visible()
     select(j)
     break
  if d.is_empty():return
  a=Vector3(d.roll,d.pitch,d.yaw)
  altitude=d.alt
  rpm=0. if not d.armed else 24.+pilot.y*12.
  msg.text=d.info
  if d.ack!=last_ack:
   last_ack=d.ack
   result.text=last_ack
   if " OK " in last_ack and last_ack.begins_with(active+" "):field.text=last_ack.get_slice(" ",2)
 else:
  accum+=minf(dt,.12)
  while accum>=.004:
   plant.step(.004,pilot)
   accum-=.004
  a=plant.attitude
  altitude=plant.position.y
  rpm=plant.motors.dot(Vector4.ONE)*12.
  summary.text=VERSION[firmware]+"    /    本地四轴响应"
  msg.text="角速度波动 %.2f°/s    电机输出变化 %.2f%%    垂直速度 %+.2f m/s"%[plant.vibration,plant.torque_ripple,plant.velocity.y]
 lab.stage.plane.rotation=Vector3(a.y,-a.z,-a.x)
 for i in 4:
  var speed=rpm if online else plant.motors[i]*48.
  lab.stage.get_part("Prop"+str(i+1)).rotate_y(speed*dt*(1 if i%2 else -1))
 readout.text="横滚  %+.1f°      俯仰  %+.1f°      航向  %03.0f°      高度  %.2f m"%[rad_to_deg(a.x),rad_to_deg(a.y),fposmod(rad_to_deg(a.z),360.),altitude]
 values_box.text="偏航  %+.2f      油门  %+.2f      横滚  %+.2f      俯仰  %+.2f"%[pilot.x,pilot.y,pilot.z,pilot.w]

var items={}
var gains={}
var active=""
var list
var field
var header
var limits
var result
var write_btn
var chart
var lab
var query=""
var live_only=true
var data=[]
var clock=0.
var peak=0.
var status
var last=[]
func _init():
 cfg.load(file)
 load_table(0)
func names(a):
 var key=["RLL","PIT","YAW"][a]
 var px=["ROLL","PITCH","YAW"][a]
 var ids=["MC_"+px+"_P" if firmware else "ATC_ANG_"+key+"_P"]
 for s in ["P","I","D","FF","K" if firmware else "IMAX"]:
  ids.append(("MC_"+px+"RATE_" if firmware else "ATC_RAT_"+key+"_")+s)
 if firmware:ids.append(["MC_RR_INT_LIM","MC_PR_INT_LIM","MC_YR_INT_LIM"][a])
 else:
  for suffix in ["FLTT","FLTE","FLTD","D_FF","PDMX"]:ids.append("ATC_RAT_"+key+"_"+suffix)
 return ids
func load_table(f):
 firmware=f
 items.clear()
 gains.clear()
 for row in TABLES[f].split("\n",false):
  var cols=row.strip_edges().split("|")
  items[cols[0]]=cols
 for a in 3:
  var ids=names(a)
  for j in ids.size():
   var key=ids[j]
   gains[key]=float(items[key][3]) if f else ([4.5,.135,.135,.0036,0.,.5,20.,0.,20.,0.,0.] if a!=2 else [4.5,.2,.02,0.,0.,.5,15.,2.5,20.,0.,0.])[j]
 if firmware:
  for id in Plant.PX:gains[id]=float(items[id][3])
 else:gains.merge(Plant.AP)
 notes=Guide.make(self)
 for id in gains:
  if notes.has(id):items[id][6]=notes[id][0]
 active=names(axis)[1]
 query=""
 last=[]
 run()
func val(id):
 return cfg.get_value(VERSION[firmware],id,gains.get(id,items[id][3]))
func validate(id,s):
 var r=items[id]
 if "R" in r[5]:return "只读参数"
 if not s.is_valid_float() or not is_finite(s.to_float()):return "请输入有限数值"
 if "I" in r[5] and not s.is_valid_int():return "仅接受整数"
 if r[1].is_valid_float() and s.to_float()<float(r[1]):return "低于下限"
 if r[2].is_valid_float() and s.to_float()>float(r[2]):return "高于上限"
 return ""
func response():
 var bench_model=Plant.new()
 bench_model.configure(self)
 var out=[]
 motor_data=[]
 peak=0.
 crossings=0
 var high=-INF
 var low=INF
 var sign_last=0
 for i in 1000:
  var demand=deg_to_rad(15.) if i>=50 and i<550 else 0.
  bench_model.step(.004,Vector4.ZERO,axis,demand)
  var angle=rad_to_deg(bench_model.attitude[axis])
  out.append(angle)
  motor_data.append(bench_model.motors)
  if i<550:peak=maxf(peak,angle)
  if i>=300 and i<550:
   high=maxf(high,angle)
   low=minf(low,angle)
   var diff=angle-15.
   if absf(diff)>.1:
    var direction=signf(diff)
    if sign_last!=0 and direction!=sign_last:crossings+=1
    sign_last=direction
 ripple=high-low
 settle_error=absf(out[-1])
 return out
func diagnosis():
 if crossings>=3 and ripple>.4:return "持续振荡"
 if peak>17.:return "超调明显"
 if settle_error>1. or peak<13.5:return "跟随偏慢"
 return "响应平稳"
func run(compare=true):
 clock=0.
 if compare:last=data
 data=response()
 if is_instance_valid(chart):chart.queue_redraw()
func change(f,a):
 leave()
 axis=a
 load_table(f)
 last=[]
 lab.rebuild()
func toggle():
 live_only=not live_only
 lab.rebuild()
func explain(id):
 var row=items.get(id,[])
 if row.is_empty():return ["固件扩展参数","当前固件新增或更名的参数，离线目录没有对应定义。请核对固件版本。"]
 if gains.has(id) and notes.has(id):return notes[id]
 return [row[6],Guide.effect(id,row)]
func filter(s):
 query=s
 list.clear()
 for id in (live.rows if online else (gains if live_only else items)):
  var name_cn=items[id][6] if id in items else ""
  if s.is_empty() or s.to_upper() in id.to_upper() or s in name_cn or ("PID"==s.to_upper() and id in gains and id in names(0)+names(1)+names(2)):
   list.add_item(id)
   list.set_item_tooltip(list.item_count-1,name_cn)
 if s.to_upper() in live.rows and online:
  for k in list.item_count:
   if list.get_item_text(k)==s.to_upper():list.select(k);select(k);return
 if list.item_count:
  list.select(0)
  select(0)
 else:
  guide.text=""
  description.text=""
  subtext.text=""
  header.text="正在枚举运行参数" if online and live.rows.is_empty() else "无匹配参数"
  limits.text=""
  field.text=""
  write_btn.disabled=true
  result.text=""
func select(i):
 active=list.get_item_text(i)
 var info=explain(active)
 guide.text=info[0]
 guide.tooltip_text=info[0]
 description.text=info[1]
 subtext.text=("固件回读  ·  硬件相关项依赖实际配置" if online else ("四轴模式可实时改值，观察变化" if active in gains else "目录参考  ·  离线保存不改变机身"))
 if online:
  var row=live.rows[active]
  header.text=active
  var flags=items.get(active,["","","","","",""])[5]
  field.text=str(row[0])
  write_btn.disabled="R" in flags
  field.editable=not write_btn.disabled
  limits.text="实时值    "+("整数" if row[1]<9 else "浮点")+"    "+("只读" if "R" in flags else "写入后回读")+"\n"+("参考表标注需要重启" if "B" in flags else "效果取决于当前固件与外设")
  result.text=""
  return
 var r=items[active]
 header.text=active
 var flag=r[5]
 limits.text="范围   %s  ~  %s   %s   %s\n%s%s"%[r[1] if r[1]!="" else "?",r[2] if r[2]!="" else "?",r[4],"整数" if "I" in flag else "", ("阶跃与四轴生效" if active in names(0)+names(1)+names(2) else "仅四轴操控生效") if gains.has(active) else ("硬件相关 · 仅记录" if active.begins_with("BRD_") or active.begins_with("CAL_") or active.begins_with("SERIAL") else "仅记录 · 未接入模型"),"   /   重启项" if "B" in flag else ""]
 field.text=str(val(active))
 field.editable=not "R" in flag
 write_btn.disabled=not field.editable
 result.text="只读" if "R" in flag else ("未提供初值" if field.text=="" else "")
func commit():
 if write_btn.disabled or not field.editable:return
 if online:
  var s=field.text.strip_edges()
  if not live.rows.has(active) or not s.is_valid_float() or not is_finite(s.to_float()) or (live.rows[active][1]<9 and not s.is_valid_int()):
   result.text="请核对数值与类型"
   return
  if active in items and validate(active,s)!="":
   result.text=validate(active,s)
   return
  if live.state.get("armed",false):
   result.text="请先锁定仿真电机"
   return
  last_ack=""
  live.command["set"]=[active,s.to_float()]
  result.text="等待固件回读"
  return
 var error=validate(active,field.text.strip_edges())
 if error!="":
  result.text=error
  return
 if firmware==1 and active in ["MPC_THR_MIN","MPC_THR_MAX"]:
  var other="MPC_THR_MIN" if active=="MPC_THR_MAX" else "MPC_THR_MAX"
  if (active=="MPC_THR_MIN" and field.text.to_float()>float(val(other))) or (active=="MPC_THR_MAX" and field.text.to_float()<float(val(other))):
   result.text="推力下限不得大于上限"
   return
 if active in gains and absf(field.text.to_float())>100000.:
  result.text="超出台架数值保护范围"
  return
 var old=val(active)
 cfg.set_value(VERSION[firmware],active,field.text.to_float())
 if cfg.save(file)!=OK:
  cfg.set_value(VERSION[firmware],active,old)
  result.text="保存失败"
  return
 result.text="已保存 · 未模拟"
 if gains.has(active):
  result.text="已重算闭环响应"
  for a in 3:
   if active in names(a):axis=a
  if realtime:
   plant.configure(self)
   result.text="已更新 · 保留当前飞行状态"
   field.release_focus()
   return
  if active in names(axis):
   run()
   field.release_focus()
   result.text="已应用 · "+diagnosis()
   lab.rebuild()
   result.text="已应用 · "+diagnosis()
  else:
   manual()
   result.text="已应用到四轴台架"
func reset():
 for id in names(axis):
  if cfg.has_section_key(VERSION[firmware],id):cfg.erase_section_key(VERSION[firmware],id)
 if cfg.save(file)!=OK:result.text="保存失败";return
 if realtime:
  plant.configure(self)
  if not list.get_selected_items().is_empty():select(list.get_selected_items()[0])
  return
 run()
 lab.rebuild()
func line(p,x,y,w):
 var input=lab.put(p,LineEdit.new(),x,y,w,40)
 input.add_theme_stylebox_override("normal",lab.style(Color("213755"),9))
 input.add_theme_font_override("font",lab.fnt)
 input.add_theme_font_size_override("font_size",16)
 return input
func page(l):
 lab=l
 var p=l.card(l.ui,32,110,334,618)
 for j in 2:l.button(p,15+155*j,17,148,40,VERSION[j],change.bind(j,axis),1 if firmware==j else 0)
 if online:l.button(p,15,66,304,38,"退出实时 SITL   /   返回台架",bench,2)
 else:l.button(p,15,66,304,38,"模拟 %d 项   /   查看全部 %d 项"%[gains.size(),items.size()] if live_only else "全部 %d 项    /    仅看模拟"%items.size(),toggle,2)
 var search=line(p,15,113,304)
 search.placeholder_text="搜英文编号或中文含义"
 search.text=query
 search.text_changed.connect(filter)
 list=l.put(p,ItemList.new(),15,162,304,433)
 list.add_theme_font_override("font",l.fnt)
 list.add_theme_stylebox_override("panel",l.style(Color("142a48"),10))
 list.item_selected.connect(select)
 list.add_theme_font_size_override("font_size",15)
 list.add_theme_constant_override("v_separation",9)
 var r=l.card(l.ui,1075,110,333,618)
 header=l.label(r,17,18,305,35,"",16,l.ink,true)
 limits=l.label(r,17,58,300,64,"",15,l.mute)
 field=line(r,16,133,178)
 write_btn=l.button(r,201,133,115,40,"写入",commit,1)
 result=l.label(r,18,178,300,30,"",15,l.blue)
 field.text_submitted.connect(func(_s):commit())
 var help=l.card(r,15,218,303,230,l.pale,13,false)
 guide=l.label(help,13,8,277,58,"",17,l.ink,true,0,true)
 guide.clip_text=true
 description=l.label(help,13,69,277,119,"",15,l.ink,false,0,true)
 subtext=l.label(help,13,192,279,29,"",13,l.blue,true)
 l.button(l.ui,397,111,195,40,"单轴阶跃",bench,1 if not realtime and not online else 2)
 l.button(l.ui,610,111,195,40,"四轴操控",manual,1 if realtime else 2)
 l.button(l.ui,822,111,219,40,"ArduCopter SITL",connect_sim,1 if online else 2)
 if online or realtime:
  l.label(r,17,457,300,75,"预检后解锁，锁定后再写入。每项写入均等待固件回读。" if online else "改值后直接生效，保留当前姿态。短推横滚杆后回中，观察有无持续振荡。",15,l.mute,false,0,true)
  if online:l.button(r,16,538,300,49,"解锁 / 锁定仿真电机",arm,1)
  else:l.button(r,16,538,300,49,"重置台架",manual,1)
  var flight=l.card(l.ui,391,537,660,191,Color("11233f"))
  summary=l.label(flight,22,13,614,34,"正在准备",19,Color.WHITE,true)
  readout=l.label(flight,22,58,615,31,"",16,Color("a1ebef"))
  values_box=l.label(flight,22,96,615,30,"",16,Color.WHITE)
  msg=l.label(flight,22,134,615,38,"",15,Color("b5cee9"))
  restore_selection()
  l.stage.focus(Vector3(0,-.139,0),1.17,.25,.45)
  return
 for i in 3:l.button(r,16+i*102,465,95,43,["横滚","俯仰","偏航"][i],change.bind(firmware,i),1 if axis==i else 0)
 l.button(r,16,538,146,49,"恢复本轴",reset)
 l.button(r,171,538,146,49,"重放响应",run.bind(false),1)
 var box=l.card(l.ui,391,529,660,199,Color("11233f"))
 status=l.label(box,16,7,628,35,"",15,Color.WHITE,true)
 chart=l.put(box,Control.new(),20,49,617,105)
 chart.draw.connect(draw)
 l.label(box,16,157,632,31,"蓝色 仿真角度    绿色 15° 目标    灰色 上次    /    4 秒虚拟台架    ·    稳段 1.2–2.2 秒",14,Color("b5cee9"))
 restore_selection()
 l.stage.focus(Vector3(0,-.151,0),1.02,.25,.45)
func restore_selection():
 var id=active
 filter(query)
 for i in list.item_count:
  if list.get_item_text(i)==id:
   list.select(i)
   list.ensure_current_is_visible()
   select(i)
   break
func draw():
 var c=chart
 for i in 5:c.draw_line(Vector2(0,25*i),Vector2(616,25*i),Color("284461"))
 var low=minf(-6.,data.min())
 var high=maxf(24.,data.max())
 if not last.is_empty():
  low=minf(low,last.min())
  high=maxf(high,last.max())
 var scale_y=99./maxf(.1,high-low)
 var zero=3.+high*scale_y
 var goal=zero-15.*scale_y
 c.draw_polyline(PackedVector2Array([Vector2(0,zero),Vector2(31,zero),Vector2(31,goal),Vector2(339,goal),Vector2(339,zero),Vector2(616,zero)]),Color("5cd1a6"),1.6,true)
 for arr in [last,data]:
  if arr.is_empty():continue
  var points=PackedVector2Array()
  for i in range(0,1000,2):points.append(Vector2(i*.616,clampf(zero-arr[i]*scale_y,0,104)))
  c.draw_polyline(points,Color("4fbaff") if arr==data else Color("8d989f"),2.,true)
 c.draw_line(Vector2(clock*154,0),Vector2(clock*154,104),Color.WHITE,1.4)
func animate(l,dt):
 if online or realtime:tick_flight(dt);return
 if not is_instance_valid(status):return
 clock=minf(clock+dt,3.999)
 var y=data[int(clock*250)]
 l.stage.plane.rotation=[Vector3.FORWARD,Vector3.RIGHT,Vector3.DOWN][axis]*deg_to_rad(y)
 for i in 4:
  var speed=motor_data[int(clock*250)][i]
  l.stage.get_part("Prop"+str(i+1)).rotate_y(speed*48.*dt*(1 if i%2 else -1))
 status.text="%s   %s    角度 %.1f°    超调 %.1f%%    稳段峰峰值 %.2f°"%[["横滚","俯仰","偏航"][axis],diagnosis(),y,maxf(0.,peak-15)*100/15.,ripple]
 chart.queue_redraw()
