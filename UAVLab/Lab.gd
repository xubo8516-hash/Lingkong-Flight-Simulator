extends Control
var station_ui=preload("res://UAVLab/Station.gd").new()
const Data=preload("res://UAVLab/Lessons.gd")
const Stage=preload("res://UAVLab/Stage.gd")
const Overlay=preload("res://UAVLab/Overlay.gd")
const Plot=preload("res://UAVLab/Plot.gd")
const fnt=preload("res://UAVLab/Sans.otf")
var ink=Color("18263c")
var mute=Color("63728a")
var blue=Color("1062dc")
var pale=Color("e8f2ff")
var border=Color("dae3ef")
const white=Color.WHITE
var dark=false
var surface=Color.WHITE
var canvas=Color("f2f6fb")
var accent=Color("1062dc")
var hover=Color("ddecff")
func inherit_palette():
 var home=get_tree().current_scene
 if home and home!=self and "dark" in home:dark=home.dark
 if not dark:return
 canvas=Color("0b1220")
 surface=Color("182439")
 ink=Color("eef5ff")
 mute=Color("afc3db")
 pale=Color("243d5b")
 blue=Color("7bc6ff")
 border=Color("324661")
 hover=Color("314e71")
 accent=Color("175ebd")
signal exit_requested
signal lesson_changed(index,section)
signal component_selected(index)
signal practice_completed(index,errors)
@export_range(0,5) var topic=0
@export_range(0,2) var step=1
var mode=0
var selected=-1
var explosion=1.
var zoomed=false
var started=false
var board=Control.new()
var stage=Stage.new()
var back=Overlay.new()
var front=Overlay.new()
var ui=Control.new()
var modal
var bold
var value=62.
var response
var roll=0.
var responses=[]
var elapsed=0.
var flow=0.
var phase=0.
var slow=false
var bias=false
var orbit=false
var labels=true
var thrust=0.
var plot
var metrics=[]
var readout
var tour_time=0.
var paused=false
var badge
var job=-1
var task=0
var tool=0
var hex_size=2.0
var errors=0
var taken=[]
var markers=[]
var reverse=true
var test_state=0
var running=0.
var complete=[false,false,false]
var note
var instruction=""
var near=false
var last_step=[1,0,0,0,0,0]
func loc(n,x,y,w,h):
 n.position=Vector2(x,y)
 n.size=Vector2(w,h)
 return n
func put(p,n,x,y,w,h):
 p.add_child(n)
 return loc(n,x,y,w,h)
func style(c,r=12,edge=Color.TRANSPARENT,shadow=false):
 var s=StyleBoxFlat.new()
 s.bg_color=c
 s.set_corner_radius_all(r)
 if edge.a:s.set_border_width_all(1)
 s.border_color=edge
 if shadow:
  s.shadow_color=Color(.11,.22,.38,.085)
  s.shadow_size=16
  s.shadow_offset=Vector2(0,5)
 return s
func card(p,x,y,w,h,c=surface,r=19,shadow=true):
 var n=put(p,Panel.new(),x,y,w,h)
 n.add_theme_stylebox_override("panel",style(c,r,border if shadow else Color.TRANSPARENT,shadow))
 return n
func label(p,x,y,w,h,s,sz=16,c=ink,strong=false,align=0,wrap=false):
 var l=Label.new()
 l.add_theme_font_override("font",bold if strong else fnt)
 l.add_theme_font_size_override("font_size",sz)
 l.add_theme_color_override("font_color",c)
 l.add_theme_constant_override("line_spacing",4)
 l.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
 l.horizontal_alignment=align
 if wrap:l.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 put(p,l,x,y,w,h)
 l.text=s
 return l
func button(p,x,y,w,h,s,fn,kind=0,fs=15):
 var b=Button.new()
 b.text=s
 b.mouse_default_cursor_shape=Control.CURSOR_POINTING_HAND
 b.add_theme_font_size_override("font_size",fs)
 b.add_theme_font_override("font",bold if kind in [1,2] else fnt)
 var col=[surface,accent,pale,Color.TRANSPARENT,Color("334e70") if dark else ink][kind]
 var r=10 if h<=40 else 14
 b.add_theme_stylebox_override("normal",style(col,r,border if not kind else Color.TRANSPARENT))
 b.add_theme_stylebox_override("hover",style(Color("2975ed") if kind in [1,4] else hover,r))
 b.add_theme_stylebox_override("pressed",style(Color("0752bc"),r))
 b.add_theme_stylebox_override("focus",StyleBoxEmpty.new())
 for state in ["font_color","font_hover_color","font_focus_color","font_hover_pressed_color","font_pressed_color"]:
  b.add_theme_color_override(state,white if kind in [1,4] or "pressed" in state else (blue if kind==2 or "hover" in state else ink))
 b.add_theme_stylebox_override("disabled",style(pale,r))
 b.add_theme_color_override("font_disabled_color",mute)
 b.pressed.connect(fn)
 b.focus_mode=Control.FOCUS_NONE
 return put(p,b,x,y,w,h)
func slider(p,x,y,w,lo,hi,v,fn):
 var s=HSlider.new()
 s.min_value=lo
 s.max_value=hi
 s.step=1
 s.value=v
 s.focus_mode=Control.FOCUS_NONE
 for k in ["slider","grabber_area","grabber_area_highlight"]:
  var a=style(border if k=="slider" else blue,4)
  a.content_margin_top=3
  a.content_margin_bottom=3
  s.add_theme_stylebox_override(k,a)
 var img=Image.create(20,20,false,Image.FORMAT_RGBA8)
 for i in 20:
  for j in 20:
   var d=Vector2(i-9.5,j-9.5).length()
   if d<=9.9:img.set_pixel(i,j,white if d<5 else blue)
 var icon=ImageTexture.create_from_image(img)
 s.add_theme_icon_override("grabber",icon)
 s.add_theme_icon_override("grabber_highlight",icon)
 s.value_changed.connect(fn)
 return put(p,s,x,y,w,28)
func _ready():
 inherit_palette()
 bold=FontVariation.new()
 bold.base_font=fnt
 bold.variation_embolden=.65
 var bg=ColorRect.new()
 bg.color=canvas
 add_child(bg)
 bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 add_child(board)
 board.size=Vector2(1440,840)
 for n in [back,stage,front,ui]:
  if n!=ui:n.lab=self
  if n!=stage:n.mouse_filter=Control.MOUSE_FILTER_IGNORE
  if n==back:n.under=true
  put(board,n,0,0,1440,840)
 resized.connect(layout)
 layout()
 var args=OS.get_cmdline_user_args()
 var url=""
 if OS.has_feature("web"):url=str(JavaScriptBridge.eval("location.search"))
 for arg in args:url+="&"+arg
 for field in url.trim_prefix("?").split("&"):
  var v=field.get_slice("=",1)
  match field.get_slice("=",0):
   "demo":topic=maxi(0,["prop","motor","esc","batt","fc","gps"].find(v))
   "step":step=v.to_int()
   "view":mode=maxi(0,["principle","exploded","tour","practice","home"].find(v))
 if mode==2:selected=0
 if topic==1:value=1.
 if topic==4:value=18.
 if topic==5:value=6. if step==0 else 56.
 step=clampi(step,0,Data.chapters[topic].size()-1)
 last_step[topic]=step
 rebuild()
 started=true
func layout():
 var f=minf(size.x/1440,size.y/840)
 board.scale=Vector2.ONE*f
 board.position=(size-board.size*f)*.5
func _exit_tree():station_ui.tuning.leave()
func switch(m):
 if mode==6 and m!=6:station_ui.tuning.leave()
 if mode==3 and running>0:return
 if m==3 and mode==3 and job>=0:
  catalog()
  return
 mode=m
 selected=0 if mode==2 else -1
 orbit=false
 zoomed=false
 explosion=1.
 tour_time=0
 paused=false
 rebuild()
func open_lesson(i,j):
 topic=i
 step=clampi(j,0,Data.chapters[i].size()-1)
 last_step[i]=step
 value=([6.,56.][step] if i==5 else (18. if i==4 else (1. if i==1 else 62.)))
 bias=false
 slow=false
 mode=0
 orbit=false
 rebuild()
 lesson_changed.emit(i,step)
func rebuild():
 close()
 for n in ui.get_children():
  ui.remove_child(n)
  n.queue_free()
 markers.clear()
 metrics.clear()
 note=null
 plot=null
 readout=null
 badge=null
 elapsed=0.
 phase=0.
 if mode==0:simulate()
 stage.setup()
 header()
 if mode==0:lesson_panel()
 if mode in [1,2]:assembly()
 if mode==3:workshop()
 if mode==5:station_ui.page(self)
 if mode==6:station_ui.tuning.page(self)
 if mode==4:
  var p=card(ui,42,265,308,302)
  label(p,24,20,270,46,"DJI Flame Wheel F450",26,ink,true)
  for i in 4:
   label(p,24,78+41*i,117,30,["对角轴距","桨叶规格","电机尺寸","动力电池"][i],15,mute)
   label(p,132,78+41*i,152,30,["450 mm","10 × 4.5 in","2212","3S  2200 mAh"][i],16,ink,true,2)
  button(p,22,246,264,38,"查看部件拆解   →",switch.bind(1),1)
 bottom()
 dynamic()
func header():
 for y in [0,748]:
  var strip=card(ui,0,y,1440,92,canvas,0,false)
  strip.mouse_filter=Control.MOUSE_FILTER_IGNORE
 var logo=card(ui,38,29,48,48,accent,14,false)
 for i in 4:
  var t=card(logo,10+16*(i%2),10+16*int(i/2),12,12,white,6,false)
  card(t,3,3,6,6,accent,3,false)
 for a in [-1,1]:
  var bar=card(logo,22,13,4,22,white,2,false)
  bar.pivot_offset=Vector2(2,11)
  bar.rotation=a*PI/4
 label(ui,101,23,560,37,"无人机三维拆解实验室",25,ink,true)
 label(ui,102,60,500,19,"UAV  LAB     /     F450     ·     交互式学习",12,blue,true)
 if exit_requested.get_connections().size():button(ui,638,32,117,42,"返回主页",exit_requested.emit)
 button(ui,768,32,120,42,"整机装配",switch.bind(5),1 if mode==5 else 0)
 button(ui,900,32,120,42,"闭环调参",switch.bind(6),1 if mode==6 else 0)
 button(ui,1032,32,120,42,"维修实训",switch.bind(3),1 if mode==3 else 4)
 button(ui,1164,32,94,42,"工具箱",toolbox)
 button(ui,1270,32,128,42,"操作与说明",about)
func bottom():
 var p=card(ui,454,755,535,62,surface,22)
 for i in 4:
  var m=[4,1,0,2][i]
  button(p,9+110*i,8,103,46,["整机","拆解","原理","导览"][i],switch.bind(m),1 if m==mode else 3,17)
 button(p,451,9,74,44,"停转" if orbit else "旋转",toggle_orbit,2 if orbit else 0)
 label(ui,42,764,400,39,"左键旋转    /    滚轮缩放    /    右键平移",14,mute)
 button(ui,1090,765,50,41,"−",zoom.bind(1.2),0,23)
 button(ui,1146,765,50,41,"+",zoom.bind(.82),0,22)
 button(ui,1202,765,88,41,"复位",restore)
 button(ui,1296,765,102,41,"标注" if labels else "无标注",toggle_labels,2 if labels else 0)
func toggle_orbit():
 orbit=not orbit
 refresh_bar()
func toggle_labels():
 labels=not labels
 refresh_bar()
func refresh_bar():
 for n in ui.get_children():
  if n.position.y>=755:
   ui.remove_child(n)
   n.queue_free()
 bottom()
func restore():
 orbit=false
 stage.setup()
 if zoomed and mode in [1,2]:stage.single(selected)
 refresh_bar()
func zoom(f):stage.goal=clampf(stage.goal*f,.023,2.5)
func lesson_panel():
 var data=Data.chapters[topic]
 var part=data[step]
 var panel=card(ui,38,133,375,572)
 label(panel,24,16,280,39,Data.topics[topic],22,ink,true)
 label(panel,245,20,105,30,"动力系统" if topic<4 else "飞行控制",14,blue,true,2)
 var w=334./data.size()
 for i in data.size():
  button(panel,21+w*i,68,w-6,37,str(i+1)+"   "+data[i][0],open_lesson.bind(topic,i),1 if step==i else 0)
 label(panel,23,119,329,32,part[1],18,ink,true)
 label(panel,23,156,329,74,part[2],15,mute,false,0,true)
 var bg=card(panel,22,246,331,135,canvas,12,false)
 plot=Plot.new()
 plot.lab=self
 put(bg,plot,5,3,321,128)
 plot.mouse_default_cursor_shape=Control.CURSOR_POINTING_HAND
 plot.gui_input.connect(func(e):
  if e is InputEventMouseButton and e.pressed:details(true))
 for j in 2:
  metrics.append(label(panel,23+j*169,388,161,38,"",20,blue,true))
  metrics.append(label(panel,23+j*169,423,161,19,"",13,mute))
 var fixed=step==0 and topic in [0,1,3,4]
 
 readout=label(panel,23,452,213,27,"",15,ink,true)
 if not fixed:
  slider(panel,22,483,329,(-30 if topic==4 else 1),(30 if topic==4 else ((12 if step==0 else 359) if topic==5 else 100)),value,change)
  if topic<4:button(panel,245,449,105,31,"慢放 ×0.1" if slow else "速度 ×1",speed,2,14)
  if (topic==4 and step==2) or (topic==5 and step==1):
   button(panel,245,449,105,31,"关闭偏差" if bias else "加入偏差",offset_bias,2,14)
 else:
  label(panel,23,481,333,24,"点击图示放大查看",14,mute)
 button(panel,21,520,331,36,"查看原理详解    →",details.bind(false),2)
 var p=card(ui,1150,155,252,490)
 label(p,20,15,170,38,"原理清单",20,ink,true)
 label(p,155,18,75,32,"%02d / 06"%(topic+1),14,mute,true,2)
 for j in 2:label(p,21,[66,323][j],210,25,["动力系统","飞行控制系统"][j],14,mute,true)
 for i in 6:
  var y=100+52*i+(48 if i>=4 else 0)
  var b=button(p,12,y,228,46,"",open_lesson.bind(i,last_step[i]),2 if topic==i else 3)
  label(b,13,8,35,29,"%02d"%(i+1),14,blue,true)
  label(b,52,8,170,29,Data.topics[i],16,blue if topic==i else ink,topic==i)
  if i==topic:card(b,209,19,7,7,blue,4,false).mouse_filter=Control.MOUSE_FILTER_IGNORE
 label(ui,1150,652,252,35,"教学模拟    /    数值仅供演示",13,mute,false,1)
func speed():
 slow=not slow
 for b in ui.find_children("*","Button",true,false):
  if "速度" in b.text or "慢放" in b.text:b.text="慢放 ×0.1" if slow else "速度 ×1"
func offset_bias():
 bias=not bias
 simulate()
 elapsed=0.
 for b in ui.find_children("*","Button",true,false):
  if "偏差" in b.text:b.text="关闭偏差" if bias else "加入偏差"
func change(v):
 value=v
 if topic==4:
  elapsed=0
  simulate()
 dynamic()
func simulate():
 responses.clear()
 for j in 3:
  var a=value
  var rate=0.
  var total=0.
  var pts=[]
  for i in 121:
   pts.append(a)
   total+=a/24.
   rate+=(-9*a-(.84 if j==0 else 4.2)*rate-(5*total if j==2 else 0.)+(42 if bias else 0.))/24.
   a+=rate/24.
  responses.append(pts)
func dynamic():
 if mode!=0:return
 var key=topic*10+step
 var u=value/100.
 var amps=.45+14.4*u*u
 var total=amps*4+.32
 var volts=11.85-total*.03
 thrust=34.9*u*u
 roll=responses[2][int(fmod(elapsed,5)*24)] if key==42 else value
 var values=[]
 var desc="油门   %d %%"%int(value)
 match key:
  0:
   values=["254 mm","桨盘直径","13.4°","60% 半径安装角"]
   desc="截面示意   /   非等比例"
  1:values=["%.1f N"%thrust,"四桨总升力","%d rpm"%round(9200*u),"单桨转速"]
  10:
   values=["12 槽","定子绕组","14 极","转子磁极"]
   desc="轴向分解   /   2212"
  11,20,21,22:
   values=["%d μs"%(1100+8*value),"信号脉宽    ·   %.1f V"%(11.1*u),"%d rpm"%round(9200*u),"单路电流   %.1f A"%amps]
  30:
   values=["11.1 V","标称电压","24.42 Wh","标称能量"]
   desc="3S   /   串联示意"
  31,32:values=["%.1f V"%volts,"总电流   %.1f A"%total,"%.1f min"%(132/total),"功率   %.1f W"%(volts*total)]
  40:
   values=["IMU","惯性测量","MAG / BARO","航向与气压辅助"]
   desc="四种传感器"
  41,42:
   values=["%+.1f°"%roll,"误差  %+.1f°"%(-roll),"%d / %d"%[1500-7*roll,1500+7*roll],"左 / 右输出  μs"]
   desc=("初始滚转" if step==2 else "滚转角")+"   %+.0f°"%value
  50:
   values=["%d 颗"%int(value),"可见卫星","可定位" if value>=4 else "约束不足","理想几何分布"]
   desc="卫星数量"
  51:
   values=["%03d°"%int(value),"真实航向","%03d°"%posmod(int(value)+(20 if bias else 0),360),"罗盘读数"]
   desc="机头方向"
 for i in metrics.size():metrics[i].text=values[i]
 if readout:readout.text=desc
 if plot:plot.queue_redraw()

func assembly():
 var p=card(ui,1145,109,260,627)
 label(p,18,13,172,35,"部件清单",20,ink,true)
 label(p,173,13,65,35,str(Data.parts.size())+" 项",14,mute,false,2)
 for i in Data.parts.size():
  var y=52+32*i+28*(1+int(i>=5)+int(i>=10))
  if i in [0,5,10]:
   label(p,20,y-29,215,26,["飞行平台","飞行控制","动力系统"][int(i/5)],13,mute,true)
  var b=button(p,11,y,238,32,"",choose.bind(i),2 if i==selected else 3)
  label(b,10,1,32,30,"%02d"%(i+1),13,blue,true)
  label(b,49,1,185,30,Data.parts[i][0],15,blue if i==selected else ink,i==selected)
 var q=card(ui,38,232,347,369)
 label(q,22,16,306,30,"结构导览    /    %02d · %d"%[selected+1,Data.parts.size()] if mode==2 else "分解视图    /    F450",14,blue,true)
 label(q,22,52,309,43,"整机分解" if selected<0 else Data.parts[selected][0],23,ink,true)
 label(q,22,99,303,104,"从清单选择一组零件，或直接点击模型。拖动下方滑块，让各部件沿安装方向分开。" if selected<0 else Data.parts[selected][1],16,mute,false,0,true)
 if not zoomed:
  label(q,22,218,300,26,"展开程度",14,mute)
  slider(q,22,246,303,0,100,explosion*100,split)
 else:label(q,22,216,302,53,"已隔离展示单个样件",15,blue)
 button(q,21,294,81,44,"上一件",advance.bind(-1))
 button(q,111,294,123,44,("继续" if paused else "暂停") if mode==2 else ("查看全部" if zoomed else "单独观察"),primary,1)
 button(q,243,294,81,44,"下一件",advance.bind(1))
 if mode==2:badge=label(ui,600,684,333,44,"",16,blue,true,1)
func split(v):
 explosion=v/100.
 stage.spread=explosion
 stage.goal=.91+.36*explosion
func primary():
 if mode==2:paused=not paused
 else:
  if selected==-1:selected=0
  zoomed=not zoomed
 var old=tour_time
 rebuild()
 if zoomed:stage.single(selected)
 tour_time=old
func choose(idx):
 selected=idx
 tour_time=0
 rebuild()
 if zoomed:stage.single(idx)
 component_selected.emit(idx)
func advance(i):choose(posmod(selected+i,Data.parts.size()))
func picked(n):
 if mode==5:
  if n:station_ui.picked(n)
  return
 if mode==6:return
 if not n:return
 var g=n.get_meta("group")
 if mode==4:switch(1)
 if mode in [1,2]:choose(g)
 elif mode==0:
  if g==14:
   open_lesson(3,1)
   return
  var idx=[10,11,12,13,5,6].find(g)
  if idx>=0 and idx!=topic:open_lesson(idx,0)
  else:popup_info(Data.parts[g][0],Data.parts[g][1])
 elif mode==3 and job>=0:
  for m in markers:
   if n.name==m[2] and m[3] not in ["线","螺钉"]:
    action(m[2],m[3])
    return
  wrong("请对准当前步骤的蓝色操作点。")
func close():
 if is_instance_valid(modal):
  board.remove_child(modal)
  modal.queue_free()
 modal=null
func dialog(title,h=422):
 close()
 modal=put(board,ColorRect.new(),0,0,1440,840)
 modal.color=Color(.05,.105,.21,.39)
 modal.gui_input.connect(func(e):
  if e is InputEventMouseButton and e.pressed:close())
 var p=card(modal,366,(840-h)/2,708,h)
 label(p,35,20,560,53,title,24,ink,true)
 button(p,628,24,48,42,"×",close,0,25)
 return p
func popup_info(title,s):
 var p=dialog(title,313)
 label(p,36,76,632,147,s,17,mute,false,0,true)
 button(p,36,242,636,44,"返回模型",close,1)
func details(big):
 var part=Data.chapters[topic][step]
 var p=dialog(part[1],650)
 var graph=Plot.new()
 graph.lab=self
 var bg=card(p,36,90,636,256,canvas,12,false)
 put(bg,graph,16,4,604,248)
 label(p,38,362,632,199,part[3] if not big else part[2]+"\n\n"+part[3].split("\n\n")[0],17,ink,false,0,true)
 button(p,36,578,636,44,"查看图示说明" if not big else "查看原理详解",details.bind(not big),2)
func toolbox():
 var p=dialog("工具箱  /  用途速查",542)
 for i in 8:
  label(p,38,87+54*i,159,41,"%02d    "%(i+1)+Data.tools[i],17,blue,true)
  label(p,208,87+54*i,456,41,Data.tips[i],16,mute)
func about():
 var p=dialog("操作与说明",530)
 label(p,36,77,635,349,"拖动模型旋转视角，滚轮缩放，右键拖动平移。按 R 复位，Esc 关闭浮窗或返回整机。\n\n原理学习　右侧切换专题，左侧切换步骤。点击曲线或翼型图可放大。\n部件拆解　点击模型或清单，拖动滑块分离部件。导览每 7 秒切换一项。\n动手拆装　选择任务和工具，再点击蓝色操作点。\n\n本模型与读数仅用于虚拟教学，不能用于真实维修、调参或飞行决策。\n交互参考 uavtune.cn，模型、文字与 Godot 实现独立制作。",17,mute,false,0,true)
 button(p,36,451,635,46,"返回实验室",close,1)
func start_job(j):
 job=j
 task=0
 taken.clear()
 errors=0
 tool=0
 hex_size=2.
 reverse=true
 test_state=0
 running=0
 near=false
 instruction=""
 rebuild()
func workshop():
 if job<0:
  var p=card(ui,38,216,348,404)
  label(p,22,20,312,48,"动手拆装",24,ink,true)
  label(p,22,72,312,39,"在模型上依次选择工具和操作点。",15,mute)
  for i in 3:
   button(p,21,129+80*i,304,61,"T–0%d    "%(i+1)+Data.jobs[i]+("   ✓" if complete[i] else ""),start_job.bind(i),2 if complete[i] else 0,17)
  return
 var p=card(ui,36,143,337,503)
 label(p,20,16,300,32,"T–0%d   /   实操训练"%(job+1),14,blue,true)
 label(p,20,52,300,40,Data.jobs[job],23,ink,true)
 for i in Data.steps[job].size():
  var t=Data.steps[job][i]
  label(p,21,101+36*i,293,33,("✓    " if i<task else "%02d    "%(i+1))+t,15,blue if i==task else mute,i==task)
 note=label(p,22,324,292,85,instruction if instruction else hint(),15,ink,false,0,true)
 button(p,20,427,141,44,"重置任务",start_job.bind(job))
 button(p,172,427,143,44,"任务清单",catalog)
 var q=card(ui,1154,132,248,559)
 label(q,19,13,214,38,"选择工具",19,ink,true)
 for i in 7:button(q,15,59+45*i,218,40,Data.tools[i],select_tool.bind(i),2 if tool==i else 3)
 if tool==1:
  for i in 5:
   var v=1.+i*.5
   button(q,13+i*45,384,42,35,"%.1f"%v,select_hex.bind(v),1 if v==hex_size else 0,13)
  label(q,16,426,215,27,"规格  /  mm",13,mute)
 button(q,16,471,104,44,"远景" if near else "近看",toggle_near)
 button(q,128,471,105,44,"引导",about)
 if task>=Data.steps[job].size():
  complete[job]=true
  var end=dialog("练习完成",325)
  label(end,36,90,630,84,Data.jobs[job]+"   /   已完成全部步骤\n需要纠正的操作   %d 次"%errors,19,blue,true)
  button(end,35,228,305,53,"重新练习",start_job.bind(job))
  button(end,357,228,312,53,"返回任务清单",catalog,1)
  return
 if task==0:
  button(ui,611,659,324,54,"已模拟断电，开始检查",next_task,1,17)
 elif job==2 and task==2:
  button(ui,505,654,255,53,"顺时针桨   CW",next_task,1)
  button(ui,775,654,255,53,"逆时针桨   CCW",wrong.bind("4 号位从上方看为顺时针，请重新选择。"))
 elif job==1 and task==4:
  button(ui,596,661,356,52,"打开模拟地面站",station,1,17)
 else:spawn_markers()
func hint():
 if task>=Data.steps[job].size():return "已完成。"
 if task==0:return "仅操作虚拟模型。确认动力已断开，检查当前桨位后再开始。"
 if is_pins():return "使用 2.5 mm 内六角，点击底部螺钉。装回时按对角顺序。"
 if is_wires():return "切换到徒手，依次点选三根相线中段。"
 if job==1 and task==4:return "确认四个桨位均为空，再执行模拟点转。4 号应为顺时针。"
 if job==2 and task==2:return "4 号位为顺时针。按俯视方向选择配套的替换桨。"
 return "选择徒手，再点击模型上的蓝色操作点。"
func select_tool(i):
 tool=i
 instruction=Data.tips[i]
 rebuild()
func select_hex(v):
 hex_size=v
 instruction="已选用 %.1f mm 内六角。"%v
 rebuild()
func toggle_near():
 near=not near
 stage.setup()
 rebuild()
func catalog():
 job=-1
 rebuild()
func is_pins():return (job==0 and task==3) or (job==1 and task==2)
func is_wires():return (job==0 and task==2) or (job==1 and task==3)
func practice_pose():
 if job<0:return
 var st=stage
 var m=st.get_part("Motor4")
 var at=m.position*.001
 for i in 4:
  var n="Prop"+str(i+1)
  var show=true
  if job==0:show=task<2 and n not in taken
  if job==1:show=task>5 or (task==5 and n in taken)
  if job==2 and i==3:show=task<2 or task>3
  st.get_part(n).visible=show
  var pin="Fix4/Pin"+str(i)
  st.get_part(pin).visible=(task<4 and pin not in taken) if job==0 else ((task>2 or pin in taken) if job==1 else true)
 for i in 3:
  var line="ESC4/Phase"+str(i)
  st.get_part(line).visible=(task<3 and line not in taken) if job==0 else ((task>3 or line in taken) if job==1 else true)
 m.visible=(job!=0 or task<5) and (job!=1 or task>0)
 if job==1 and task==1:m.position.y+=55
 if is_pins():st.focus(at-Vector3.UP*.012,.071,.15,-1.43)
 elif is_wires():st.focus(at+Vector3(-.033,-.026,.033),.105,-.78,-1.23)
 elif (job==0 and task==4) or (job==1 and task in [1,4]) or (job==2 and task>0):
  st.focus(at+Vector3.UP*.024,.32,.65,.79)
 else:st.focus(Vector3.ZERO,.97,.07,.96)
 if near:st.goal*=.72
func spawn_markers():
 if is_pins():
  for i in 4:
   var id="Fix4/Pin"+str(i)
   marker(id,"螺钉",Vector3.DOWN*3,str(i+1))
 elif is_wires():
  for i in 3:marker("ESC4/Phase"+str(i),"线",Vector3(42,5,(i-1)*6),["A","B","C"][i])
 elif (job==0 and task==4) or (job==1 and task==1):
  marker("Motor4","电机",Vector3.UP*20,"4")
 elif job==2:
  marker("Prop4","桨",Vector3.ZERO,"4")
 else:
  for i in 4:marker("Prop"+str(i+1),"桨",Vector3.ZERO,str(i+1))
func marker(id,kind,offset,s):
 if id in taken:return
 var b=button(ui,0,0,36,36,s,action.bind(id,kind),1,16)
 markers.append([b,offset,id,kind])
func action(id,kind):
 if kind=="螺钉":
  if tool!=1 or hex_size!=2.5:
   wrong("工具规格不匹配，请选 2.5 mm 内六角。")
   return
  if job==1 and taken.size()%2==1 and int(id.right(1))+int(taken[-1].right(1))!=3:
   wrong("请先安装对角位置的螺钉。")
   return
 elif tool!=0:
  wrong("这个操作需要切回徒手。")
  return
 taken.append(id)
 var count=3 if is_wires() else (1 if kind=="电机" or job==2 else 4)
 if taken.size()>=count:next_task()
 else:
  instruction="已完成 %d / %d   ·   继续选择操作点。"%[taken.size(),count]
  rebuild()
func next_task():
 if job==1 and task==4 and (test_state!=3 or running>0):return
 task+=1
 near=false
 taken.clear()
 instruction=""
 if task==Data.steps[job].size():practice_completed.emit(job,errors)
 rebuild()
func wrong(s):
 errors+=1
 instruction=s
 if note:
  note.text=s
  note.add_theme_color_override("font_color",Color("c95335"))
func station():
 if running>0 or job!=1 or task!=4:return
 var p=dialog("模拟地面站    /    4 号电机",353)
 var msg=["四个桨位已清空。点转观察旋转方向。","逆时针，方向不符。停转后模拟交换两相。","已交换两相，请重新点转。","顺时针，方向正确。已模拟断电。"][test_state]
 label(p,36,87,629,77,msg,18,blue,true)
 button(p,36,190,306,51,"无桨点转",test_spin,1)
 button(p,359,190,310,51,"模拟交换两相",swap)
 if test_state==3:button(p,36,267,633,46,"确认通过，返回装桨",next_task,1)
func test_spin():
 if running>0:return
 running=1.5
 test_state=1 if reverse else 3
 close()
 note.text="模拟点转中 …"
func swap():
 if test_state!=1 or running>0:return
 reverse=false
 test_state=2
 station()
func _process(dt):
 if not started:return
 if not modal:
  elapsed+=dt
  flow+=dt*(.27+.008*value)
  phase+=dt*(9200*value/6000.)*7*(.1 if slow else 1.)
  if mode==0:dynamic()
  if mode==2 and not paused:
   tour_time+=dt
   if tour_time>7:advance(1)
  if mode==2 and badge:badge.text="导览暂停" if paused else "自动导览    ·    %d 秒后切换"%ceili(7-tour_time)
  stage.update_model(dt)
  if mode==6:station_ui.tuning.animate(self,dt)
  if mode==3 and job>=0:
   for m in markers:
    var p=stage.screen(stage.get_part(m[2]),m[1])
    m[0].position=p-Vector2(18,18)
    m[0].visible=Rect2(398,105,723,612).has_point(p)
   if running>0:
    running-=dt
    stage.get_part("Motor4/Bell").rotate_y(dt*(7 if reverse else -7))
    if running<=0:station()
  back.queue_redraw()
  front.queue_redraw()
func _unhandled_key_input(e):
 if get_viewport().gui_get_focus_owner() is LineEdit:return
 if not e.pressed or e.echo:return
 if e.keycode==KEY_ESCAPE:
  if modal:close()
  elif mode==3 and job>=0:catalog()
  else:switch(4)
 elif not modal:
  if e.keycode==KEY_R:restore()
  if mode in [1,2] and e.keycode in [KEY_LEFT,KEY_RIGHT]:advance(-1 if e.keycode==KEY_LEFT else 1)
  if mode==2 and e.keycode==KEY_SPACE:primary()

