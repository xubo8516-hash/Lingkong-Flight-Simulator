extends RefCounted
const FC=["Pixhawk 2.4.8","CUAV V5+","6C Mini A"]
const TASKS=[
 ["下层配电板","Deck1","将长凸耳对准前后。FRONT 指向两条红臂之间，BAT 焊盘在后方白臂一侧。"],
 ["机臂与起落支撑","Arm","红色双臂指向机头，白色双臂在后。四个电机中心的对角距为 450 mm。"],
 ["四套无刷电机","Motor","每臂固定一套 2212。检查轴能自由转动，螺钉不可碰绕组。"],
 ["电调与三相线","ESC","电调固定在机臂下方。三相线接电机，电源线接配电板，核对极性。"],
 ["上板及紧固件","Deck0","理顺线束，再对角锁紧固定件。"],
 ["安装飞控","Controller","减振座位于上板中心，箭头指向两条红臂之间。"],
 ["独立电流计","PowerModule","保持断电，依次点击板上 BAT 正、负焊盘，将电流计 OUT 端红黑粗线焊好。四组电调焊点另用。"],
 ["接收机与发射机","Radio","接收机固定在左侧。两根天线错开角度，远离动力线。"],
 ["定位与安全组件","GNSS","定位天线架高，检查方向标。安全开关和蜂鸣器应保持可触达。"],
 ["数传与尾灯","Telemetry","电台装于右侧，天线避开桨盘。LED 固定在白臂之间，透光面朝机尾。"],
 ["电流计采样线","采样线","将六芯线接到飞控电源口，传递低压供电、电流和电压信号。动力电流走粗线。"],
 ["SiK 数传","UART 线","TX 对 RX、RX 对 TX，共地。确认线序，不能只看插头形状。"],
 ["定位模块","定位线","从定位天线直接接到飞控定位口。"],
 ["机尾 LED","I²C 线","SDA、SCL 不可互换。外置灯为教学配件，需固件驱动支持。"],
 ["接收机","SBUS","接收机输出接遥控输入，区分输入端与舵机输出端。"],
 ["右后电调","PWM 4","本练习按 X 型混控编号，右后电调接输出 4。"],
 ["左后电调","PWM 2","左后接输出 2。"],
 ["左前电调","PWM 3","左前接输出 3。对角电机同向。"],
 ["右前电调","PWM 1","右前接输出 1。输出分配以实际机型配置为准。"],
 ["固定电池","LiPo","电池长边沿机头到机尾方向固定。引线与电流计输入线均从机尾引出，暂不插合。"],
 ["安装正反桨","Prop","断电后安装。相邻桨镜像，对角同向。检查标记和螺母。"],
 ["接入电池","BatteryJoin","模拟插接，不启动电机。电池插头接电流计 IN，OUT 已焊至配电板。若绕过电流计，将无法测到整机电流。"]]
var solder_count=0
func weld(pad):
 if index!=6 or solder_count==2:return false
 if pad!=solder_count:
  note="极性错误。红线接 BAT +，黑线接 BAT −。" if pad<2 else "这是电调焊盘。电流计请接 BAT 专用焊盘。"
  return false
 solder_count+=1
 note="红线已焊好。请继续接黑线。" if solder_count==1 else "正负极已核对，确认固定电流计。"
 return true
func weld_click(pad):
 weld(pad)
 lab.rebuild()

var loom=preload("res://UAVLab/Loom.gd").new()
var fc=0
var index=0
var note=""
var selected=false
var inverted=false
var detail_panel
var lab
var tuning=preload("res://UAVLab/Tuning.gd").new()
func ports():
 return [["POWER","TELEM 1","GPS","I²C","RC IN","MAIN 4","MAIN 2","MAIN 3","MAIN 1"],
 ["POWER 1","TELEM 1","GPS & SAFETY","I²C","RC IN","M4","M2","M3","M1"],
 ["POWER","TELEM 1","GPS 1","I²C","RC IN","MAIN 4","MAIN 2","MAIN 3","MAIN 1"]][fc]
func plugs():
 var plug="DF13" if fc==0 else "GH"
 return [plug+" 6P",plug+" 6P","DF13 6P" if fc==0 else "GH 10P",plug+" 4P","SBUS 3P","PWM 3P","PWM 3P","PWM 3P","PWM 3P"]
func wiring():return index>=10 and index<19
func arrange(l):
 var st=l.stage
 for part in st.parts.get_children():
  var id=str(part.name)
  var step=0
  if id.begins_with("Harness"):step=10+int(id.trim_prefix("Harness"))
  elif id in ["Skid1","Skid2","Skid3","Skid4"]:step=1
  elif id.begins_with("Fix"):step=4
  elif id=="Transmitter":step=7
  elif id in ["Switch","Piezo"]:step=8
  elif id=="LED":step=9
  else:
   for k in TASKS.size():
    if id.begins_with(TASKS[k][1]):step=k
  part.visible=step<index
  if step==index and not wiring() and index!=6:
   part.visible=true
   part.position+=part.get_meta("explode")*.37
   st.mark(part)
 st.model.power_state(index>=TASKS.size(),index>6 or solder_count>=1,index>6 or solder_count>=2)
 if index==6:
  st.isolate(["Deck1","PowerModule","ESC1","ESC2","ESC3","ESC4"])
  st.focus(Vector3(0,-.004,.064),.118,1.47,1.19)
 elif index in [19,21]:
  st.isolate(["LiPo","PowerModule","Deck1"])
  if index==19:
   st.get_part("LiPo").position.y=-45
   st.focus(Vector3(-.034,-.026,.043),.421,PI,-1.38)
  else:st.focus(Vector3(.016,-.015,.096),.208,.37,1.07)
 elif wiring():
  st.focus(Vector3(0,.04,0),.207,.06,1.33)
  if index>=15:
   # Keep installed leads attached while isolating the PWM bank.
   st.isolate(["Controller"])
   for j in range(5,index-9):
    st.get_part("Harness"+str(j)).visible=true
   var x=st.model.pwm_x(fc,st.model.PWM_ORDER[index-15])
   st.focus(Vector3(x*.001+.004,.036,st.model.lip(fc)*.001+.008),.067,-.71 if index in [17,18] else .71,.31)
  elif selected:
   var wire=st.get_part("Harness"+str(index-10))
   wire.visible=true
   wire.position.y=14
   st.mark(wire)
 elif index in [5,6,8,9]:st.focus(Vector3(0,.05,0),.42,.28,.77)
 elif index in [0,1]:st.focus(Vector3(.022,-.012,.005),.294,0.,1.39)
 elif index==4:st.focus(Vector3(0,.017,0),.272,.2,1.02)
 else:st.focus(Vector3(-.015,0,0),.94,.2,.68)
func change(i):
 if index>5 and i!=fc:
  note="请先拆回飞控安装步骤，再换板。"
 else:
  fc=i
  note=""
 lab.rebuild()
func undo():
 if index==6 and solder_count>0:
  solder_count-=1
  note="已移除一处焊点。"
  lab.rebuild()
  return
 if index==7:solder_count=2
 inverted=false
 index=maxi(0,index-1)
 selected=false
 note="已退回上一步"
 lab.rebuild()
func apply(choice):
 if index>=TASKS.size():return false
 if index==6 and solder_count<2:
  note="两根输出线都焊好后才能继续。"
  return false
 if index==21 and choice!=21:
  note="不能越过电流计直连配电板。请接电流计 IN。"
  return false
 if index==11 and (loom.applied.is_empty() or loom.applied[0]!=fc):
  note="先打开线束窗口，检查并应用线序。"
  return false
 if index>=15 and index<=18 and inverted:
  note="插头反向。按壳体的 S、+、− 标记对齐后重试。"
  return false
 if wiring() and not selected:
  note="先选择待插线头。"
  return false
 if choice!=(index-10 if wiring() else index):
  note="端口不匹配，请核对 "+plugs()[index-10]+" 与信号用途。" if wiring() else "零件不匹配，请按当前步骤操作。"
  return false
 index+=1
 note="整机装配完成" if index==TASKS.size() else "已完成上一步"
 selected=false
 return true
func click(choice):
 if index in [15,16,17,18]:selected=true
 var pwm=ports()[index-10] if index in [15,16,17,18] else ""
 if apply(choice) and pwm!="":note=pwm+" 已插好，三芯已对齐。"
 lab.rebuild()
func flip():
 inverted=not inverted
 selected=true
 note="插头已翻转，请核对三芯。"
 lab.rebuild()
func grab():
 if index in [15,16,17,18]:
  click(index-10)
  return
 selected=not selected
 note="在右侧选择目标接口" if selected else ""
 lab.rebuild()
func picked(n):
 if index>=TASKS.size():return
 if index==6 and n.name in ["BATPlus","BATMinus"]:
  weld_click(0 if n.name=="BATPlus" else 1)
  return
 if index==21:
  click(21 if str(n.name) in ["LiPo","PowerModule"] else -1)
  return
 if wiring():
  if str(n.name).begins_with("Harness"):
   var j=int(str(n.name).trim_prefix("Harness"))
   if index>=15:click(j)
   elif j==index-10:grab()
  return
 click(index if str(n.name).begins_with(TASKS[index][1]) else -1)
func page(l):
 lab=l
 for i in 6:l.button(l.ui,357+i*122,678,117,40,["飞控特写","电机与机臂","遥控器","整机","PWM 插座","电流计"][i],inspect_part.bind(i),2)
 var left=l.card(l.ui,32,111,308,616)
 l.label(left,19,16,270,38,"装配工位   /   F450",21,l.ink,true)
 for i in 3:l.button(left,19,65+i*45,268,38,FC[i],change.bind(i),1 if fc==i else 0)
 l.label(left,20,210,269,34,"装配进度    %02d / %02d"%[index,TASKS.size()],17,l.blue,true)
 var done=index==TASKS.size()
 l.label(left,20,253,265,45,"整机完成" if done else TASKS[index][0],23,l.ink,true)
 var brief="可逆序拆卸，或进入闭环调参台。所有连接仅用于虚拟教学。" if done else TASKS[index][2]
 if index<=11:l.button(left,20,418,268,40,"打开双端线束窗口",loom.open.bind(self),1 if index==11 else 2)
 if index==12:brief+=" 定位模块直连 GPS 口，本练习不另接外置罗盘。" if fc==0 else " 这里使用集成定位、安全开关的十针线束。"
 if index>=15 and index<19:
  brief+=" 点击悬空插头、目标排针或右侧插入按钮。红线为公共电源轨。"
  l.button(left,20,421,266,38,"翻转插头   /   "+("倒置" if inverted else "正向"),flip,2)
  var panel=l.card(l.ui,371,113,337,130,Color("15243d"))
  l.label(panel,15,5,305,26,"正视尾部   /   "+ports()[index-10],15,l.white,true)
  for line in 3:
   var pin=2-line if fc==2 else line
   var strand=2-pin if inverted else pin
   l.card(panel,18,40+line*28,49,9,[Color("505b6b"),Color("f24c56"),Color("ff9b22")][strand],4,false)
   l.label(panel,86,30+line*28,232,28,["黑   地线","红   电源","橙   信号"][strand]+"    →    "+["−  GND","+  V+","S  PWM"][pin],15,l.white)
 if index==5:brief+=[" 采用 DF13 版，克隆板需另核对。"," 雷迅 V5+ 使用组合定位接口。"," 6C Mini A 使用前端 GPS1，尾部内置排针。"][fc]
 l.label(left,20,300,268,116,brief,16,l.mute,false,0,true)
 l.label(left,20,459,268,60,note,15,l.blue,true,0,true)
 l.button(left,20,542,268,46,"拆下上一件 / 拔线",undo)
 var r=l.card(l.ui,1110,111,300,616)
 if index==6:
  l.label(r,18,17,268,36,"电流计 OUT  →  配电板",19,l.ink,true)
  l.label(r,18,77,264,45,["红线   /   选择正极焊盘","黑线   /   选择负极焊盘","两处焊点已完成"][solder_count],18,l.blue,true)
  for j in 3:
   var b=l.button(r,18,152+j*61,264,48,["BAT +    正极","BAT −    负极","ESC    电调焊盘"][j],weld_click.bind(j),2 if j<solder_count else 0)
   b.disabled=solder_count==2
  l.label(r,20,354,260,113,"IN 端留给电池插头。OUT 端接在四路电调分流之前，才能检测四路的总电流。",16,l.mute,false,0,true)
  var ok=l.button(r,18,513,264,55,"确认安装电流计",click.bind(6),1)
  ok.disabled=solder_count!=2
 elif index==21:
  l.label(r,18,18,268,36,"电池 XT60  →  选择接口",19,l.ink,true)
  l.button(r,18,105,264,49,"电流计   /   IN",click.bind(21),2)
  l.button(r,18,174,264,49,"直接接配电板",click.bind(-1))
  l.label(r,18,272,264,116,"仅做断电插合示意。真实设备台架调试时保持拆桨。",16,l.mute,false,0,true)
 elif wiring():
  var k=index-10
  l.label(r,18,12,264,36,"线头  →  飞控接口",19,l.ink,true)
  var btn_title="插入 "+ports()[k]+"   ·   三芯" if k>=5 else TASKS[index][1]+"   "+plugs()[k]
  l.button(r,16,56,268,45,btn_title,grab,1 if selected or k>=5 else 2)
  l.label(r,18,110,265,32,"目标   "+ports()[k],16,l.blue,true)
  for i in 9:
   var j=[4,2,0,1,3,8,6,7,5][i]
   var b=l.button(r,17,151+49*i,266,41,ports()[j]+("  ·  已接" if j<k else ""),click.bind(j),2 if j<k else 0)
   b.disabled=j<k
 else:
  l.label(r,19,20,260,36,"组件清单",20,l.ink,true)
  for i in 12:
   var j=i if i<10 else i+9
   var b=l.button(r,17,67+i*43,266,36,("✓  " if j<index else "")+TASKS[j][0],click.bind(j),1 if index==j else 0)
   b.disabled=j<index
  l.label(r,17,580,265,20,"点击对应零件完成安装",15,l.mute)

func inspect_part(i):
 if is_instance_valid(detail_panel):
  detail_panel.hide()
  detail_panel.queue_free()
  detail_panel=null
 var st=lab.stage
 var saved=index
 index=TASKS.size()
 st.reset()
 st.model.configure(fc,loom.applied)
 for v in 3:st.get_part("Controller/Board"+str(v)).visible=v==fc
 st.floor_mesh.hide()
 if i==0:
  st.isolate(["Controller"])
  st.focus(Vector3(0,.034,0),.152,.48,.94)
 elif i==1:
  st.isolate(["Arm4","Motor4","Fix4","ESC4"])
  st.focus(Vector3(.134,.013,-.134),.149,.7,.52)
 elif i==2:
  st.isolate(["Transmitter"])
  st.focus(Vector3(-.339,.017,.119),.33,-.22,1.1)
 elif i==5:
  st.model.power_state(true)
  detail_panel=lab.card(lab.ui,375,573,708,90)
  lab.label(detail_panel,8,3,692,35,"电池   →   XT60   →   电流计   →   BAT 焊盘   →   四路电调     /     示意预览",15,lab.ink,true,1)
  for j in 5:lab.button(detail_panel,12+j*138,42,132,36,["供电全貌","焊盘特写","分离 XT60","插合 XT60","机腹电池"][j],power_view.bind(j),2)
  power_view(4 if saved==19 else 0)
 elif i==4:
  st.isolate(["Controller","Harness5","Harness6","Harness7","Harness8"])
  if saved in [15,16,17,18]:st.model.configure(fc,loom.applied,saved-10 if inverted else -1,saved-10)
  for j in 4:st.get_part("Harness"+str(5+j)).visible=saved>=15+j
  st.focus(Vector3(.002,.035,.027 if fc==2 else .041),.095,.27,.245)
  detail_panel=lab.card(lab.ui,378,574,690,90)
  lab.label(detail_panel,16,4,650,35,"黑   −   GND          红   +   电源轨          橙   S   PWM 信号     /     选择通道可单独观察",15,lab.ink,true,1)
  for k in 5:lab.button(detail_panel,13+134*k,42,126,36,"排针全貌" if k==0 else "查看  M"+str(k)+"  三芯",one_lead.bind(k),2)
 else:
  st.model.power_state(true)
  st.focus(Vector3(-.044,.003,0),1.03,.18,.72)
 index=saved

func one_lead(k):
 if k==0:
  inspect_part(4)
  return
 var st=lab.stage
 var wire=st.model.PWM_ORDER.find(k)+5
 st.model.configure(fc,loom.applied)
 st.isolate(["Controller","Harness"+str(wire)])
 st.get_part("Harness"+str(wire)).position=Vector3.ZERO
 var x=st.model.pwm_x(fc,k)*.001
 st.focus(Vector3(x,.037,st.model.lip(fc)*.001+.003),.047,-.49 if k in [1,4] else .49,.21)
 for item in detail_panel.get_children():
  if str(item.name).begins_with("Single"):item.queue_free()
 lab.label(detail_panel,15,-34,660,30,"单线预览    /    M%d    ·    不改变装配进度"%k,15,lab.blue,true,1).name="Single"+str(k)

func power_view(k):
 var st=lab.stage
 st.model.power_state(k!=2)
 st.isolate(["LiPo","PowerModule","Deck1","ESC1","ESC2","ESC3","ESC4"] if k==0 else ["LiPo","PowerModule","Deck1"])
 if k==0:st.focus(Vector3(.043,-.017,.055),.654,0.,1.08)
 elif k==1:st.focus(Vector3(.005,-.006,.061),.103,1.42,1.24)
 elif k==4:st.focus(Vector3(-.037,-.019,.069),.472,PI,-1.44)
 else:st.focus(Vector3(.015,-.021,.139),.137,-.68,.63)
