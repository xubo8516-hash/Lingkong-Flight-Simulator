extends "res://Exam.gd"
# SM600 / USB 模拟遥控器适配层。
# 只覆写遥控设置页、轴行程归一化与自动识别向导，不改动 Exam.gd 的飞行、模型与场景逻辑。

const Pad=preload("res://Controller.gd")
const WIZARD_TEXT=["自动识别 1/6：双杆回中，油门放中间","自动识别 2/6：把左杆向右推到底","自动识别 3/6：把左杆向上推到底","自动识别 4/6：把右杆向右推到底","自动识别 5/6：把右杆向上推到底","自动识别 6/6：双杆绕圈，油门最低到最高再回中"]

var spans=[1.,1.,1.,1.]
var joy_signature=""
var wizard_step=-1
var wizard_time=0.
var wizard_pad=-1
var wizard_axes=[0,1,2,3]
var wizard_signs=[1,-1,1,-1]
var wizard_centers=[0.,0.,0.,0.]
var wizard_spans=[1.,1.,1.,1.]
var wizard_sums=[0.,0.,0.,0.,0.,0.,0.,0.]
var wizard_counts=0
var wizard_base=[0.,0.,0.,0.,0.,0.,0.,0.]
var wizard_peak=[0.,0.,0.,0.,0.,0.,0.,0.]
var wizard_lows=[0.,0.,0.,0.,0.,0.,0.,0.]
var wizard_highs=[0.,0.,0.,0.,0.,0.,0.,0.]

func _ready():
 super._ready()
 if cfg.has_section_key("input","spans"):
  var saved=cfg.get_value("input","spans",spans)
  if saved is Array and saved.size()==4:
   for i in 4:spans[i]=clampf(float(saved[i]),.05,1.5)
 refresh_pads()

func test():
 assert(Pad.is_sm600("FS-SM600"))
 assert(Pad.is_sm600("FlySky SM600"))
 assert(not Pad.is_sm600("Xbox Controller"))
 assert(Pad.sm600_index(["Xbox","FlySky FS-SM600"])==1)
 var start=[0.,0.,0.,-1.,0.,0.,0.,0.]
 var d=Pad.detect_axis(start,[0.,0.,0.,0.9,0.,0.,0.,0.])
 assert(d.axis==3 and d.sign>0. and absf(d.travel-1.9)<.01)
 var d2=Pad.detect_axis(start,[0.,0.8,0.,-1.,0.,0.,0.,0.])
 assert(d2.axis==1 and d2.sign>0. and absf(d2.travel-0.8)<.01)
 assert(absf(Pad.axis_value(1.,0.,1.,1.)-1.)<.001)
 assert(absf(Pad.axis_value(-1.,0.,1.,1.)+1.)<.001)
 assert(Pad.axis_value(0.,0.,1.,1.)==0.)
 assert(absf(Pad.center_of(-1.,1.,0.))<.001)
 assert(absf(Pad.span_of(-1.,1.)-1.)<.001)
 assert(absf(Pad.span_of(-.8,.8)-.8)<.001)
 wizard_step=-1
 calibration_text=""
 act("wizard")
 assert(wizard_step==-1 and calibration_text.find("未检测到遥控器")>=0)
 print("CONTROLLER AUTO-MAP PASS")
 super.test()

func _physics_process(dt):
 pad_poll-=dt
 if pad_poll<=0.:
  pad_poll=.5
  refresh_pads()
 wizard_tick(dt)
 super._physics_process(dt)

func pad_names(ids):
 var out=[]
 for id in ids:out.append(Input.get_joy_name(id))
 return out
func short_pad_name(s):
 return s if s.length()<=24 else s.left(23)+"…"
func current_pad_id():
 var ids=Input.get_connected_joypads()
 if ids.is_empty():return -1
 return ids[device%ids.size()]
func read_axes(id):
 var out=[]
 for a in Pad.AXIS_COUNT:
  out.append(Input.get_joy_axis(id,a))
 return out
func save_spans():
 cfg.set_value("input","spans",spans)
 cfg.save("user://trainer.cfg")
func refresh_pads():
 var ids=Input.get_connected_joypads()
 pads=ids
 var sig=""
 for id in ids:sig+=str(id)+"|"+Input.get_joy_name(id)+";"
 if sig==joy_signature:return false
 joy_signature=sig
 if pads.is_empty():
  calibration_id=-1
  wizard_step=-1
  device=0
  return true
 var idx=Pad.sm600_index(pad_names(pads))
 if idx>=0:
  var changed=device%pads.size()!=idx
  device=idx
  if changed and wizard_step<0:
   calibration_text="检测到 SM600：点击“自动识别轴与行程”"
 elif device>=pads.size():
  device=0
 return true
func open_joy_panel():
 if OS.get_name()=="Windows":
  OS.create_process("control.exe",["joy.cpl"])
  calibration_text="已打开系统手柄面板：确认 SM600 出现在列表中并能测试到轴"
 else:
  calibration_text="当前不是 Windows 环境"
func start_calibration():
 calibration_samples.clear()
 calibration_time=0.
 wizard_step=-1
 var ids=Input.get_connected_joypads()
 if ids.is_empty():
  calibration_id=-1
  calibration_text="未检测到遥控器：先把 SM600 拨到 Reflex XTR，关机再开机"
  return
 if axes.duplicate().size()!=4 or axes.any(func(a):return axes.count(a)>1):
  calibration_text="通道重复，请先选择四个不同的轴"
  calibration_id=-1
  return
 calibration_id=ids[device%ids.size()]
 calibration_text="采集中，请保持双杆居中"
func sample_calibration(dt):
 if calibration_id<0:return
 var ids=Input.get_connected_joypads()
 if menu!="遥控" or ids.is_empty() or ids[device%ids.size()]!=calibration_id:
  calibration_text="已取消校准"
  calibration_id=-1
  return
 calibration_time+=dt
 calibration_samples.append(Vector4(axis(0),axis(1),axis(2),axis(3)))
 if calibration_time<.8:return
 calibration_id=-1
 var avg=Vector4.ZERO
 for s in calibration_samples:avg+=s
 avg/=calibration_samples.size()
 for s in calibration_samples:
  if (s-avg).length()>.07:
   calibration_text="摇杆未稳定，请回中后重试"
   return
 for i in 4:
  if absf(avg[i])>.6:
   calibration_text="偏离中位过大：油门不回中的手柄请用“自动识别轴与行程”"
   return
 for i in 4:centers[i]=avg[i]
 calibration_text="校准完成，四轴中位已保存"
 cfg.set_value("input","centers",centers)
 cfg.set_value("input","spans",spans)
 cfg.set_value("input","axes",axes)
 cfg.save("user://trainer.cfg")
func start_wizard():
 calibration_id=-1
 var ids=Input.get_connected_joypads()
 if ids.is_empty():
  wizard_step=-1
  calibration_text="未检测到遥控器：请先确认系统 joy.cpl 能看到 SM600"
  return
 wizard_pad=ids[device%ids.size()]
 wizard_step=0
 wizard_time=0.
 wizard_counts=0
 wizard_axes=[0,1,2,3]
 wizard_signs=[1,-1,1,-1]
 wizard_centers=[0.,0.,0.,0.]
 wizard_spans=[1.,1.,1.,1.]
 for a in Pad.AXIS_COUNT:
  wizard_sums[a]=0.
  wizard_base[a]=0.
  wizard_peak[a]=0.
  wizard_lows[a]=0.
  wizard_highs[a]=0.
 calibration_text=WIZARD_TEXT[0]
func wizard_tick(dt):
 if wizard_step<0:return
 var ids=Input.get_connected_joypads()
 if menu!="遥控" or ids.is_empty() or not wizard_pad in ids:
  wizard_step=-1
  calibration_text="已取消自动识别"
  return
 wizard_time+=dt
 var raw=read_axes(wizard_pad)
 if wizard_step==0:
  for a in Pad.AXIS_COUNT:wizard_sums[a]+=float(raw[a])
  wizard_counts+=1
  if wizard_time>=.9:
   for a in Pad.AXIS_COUNT:
    wizard_base[a]=wizard_sums[a]/maxf(1.,float(wizard_counts))
    wizard_peak[a]=wizard_base[a]
   wizard_step=1
   wizard_time=0.
   calibration_text=WIZARD_TEXT[1]
  return
 if wizard_step<=4:
  for a in Pad.AXIS_COUNT:
   if absf(float(raw[a])-wizard_base[a])>absf(float(wizard_peak[a])-wizard_base[a]):wizard_peak[a]=raw[a]
  if wizard_time>=1.25:
   var d=Pad.detect_axis(wizard_base,wizard_peak)
   var i=wizard_step-1
   wizard_axes[i]=int(d.axis)
   wizard_signs[i]=float(d.sign)
   wizard_centers[i]=float(wizard_base[int(d.axis)])
   wizard_step+=1
   wizard_time=0.
   if wizard_step<=5:
    calibration_text=WIZARD_TEXT[wizard_step]
    if wizard_step==5:
     for a in Pad.AXIS_COUNT:
      wizard_lows[a]=float(raw[a])
      wizard_highs[a]=float(raw[a])
    else:
     for a in Pad.AXIS_COUNT:wizard_peak[a]=wizard_base[a]
  return
 for a in Pad.AXIS_COUNT:
  wizard_lows[a]=minf(wizard_lows[a],float(raw[a]))
  wizard_highs[a]=maxf(wizard_highs[a],float(raw[a]))
 if wizard_time>=4.5:
  var dup=false
  for i in 4:
   for j in range(i+1,4):
    if wizard_axes[i]==wizard_axes[j]:dup=true
  if dup:
   wizard_step=-1
   calibration_text="轴识别重复：请按提示把对应摇杆推到底后重试"
   return
  for i in 4:
   var a=wizard_axes[i]
   wizard_spans[i]=Pad.span_of(wizard_lows[a],wizard_highs[a],1.)
   wizard_centers[i]=Pad.center_of(wizard_lows[a],wizard_highs[a],wizard_centers[i])
  axes=wizard_axes.duplicate()
  signs=wizard_signs.duplicate()
  centers=wizard_centers.duplicate()
  spans=wizard_spans.duplicate()
  for key in ["axes","signs","centers","spans","mode"]:
   cfg.set_value("input",key,get(key))
  cfg.save("user://trainer.cfg")
  wizard_step=-1
  calibration_text="识别完成：轴 %s，反向 %s"%[str(axes),str(signs)]
func controls():
 var keys=[[KEY_A,KEY_D],[KEY_S,KEY_W],[KEY_LEFT,KEY_RIGHT],[KEY_DOWN,KEY_UP]]
 for i in 4:
  var v=Pad.axis_value(axis(i),centers[i],spans[i],signs[i]) if not pads.is_empty() else 0.
  var key=int(Input.is_key_pressed(keys[i][1]))-int(Input.is_key_pressed(keys[i][0]))
  var scale=.53 if Input.is_key_pressed(KEY_SHIFT) else 1.
  sticks[i]=clampf(v+scale*key,-1,1)

func raw_axis_line(ids):
 if ids.is_empty():return ""
 var id=ids[device%ids.size()]
 var parts=[]
 for a in Pad.AXIS_COUNT:parts.append("%+.2f"%Input.get_joy_axis(id,a))
 return "    原始轴 0–7： "+" ".join(parts)
func remote_panel():
 for i in 3:btn(382+i*172,168,161,MODES[i],"m"+str(i),mode==i)
 var ids=Input.get_connected_joypads()
 var label="未检测到手柄    ·    点击刷新"
 if not ids.is_empty():label="切换设备    "+short_pad_name(Input.get_joy_name(ids[device%ids.size()]))
 btn(920,168,568,label,"device")
 box(382,241,1106,362)
 stick_scope(Vector2(663,399),0)
 stick_scope(Vector2(1203,399),1)
 hud.draw_line(Vector2(935,267),Vector2(935,576),Color(CYAN,.3),1.5)
 for i in 4:
  var y=623+floori(i%2)*58
  var x=384+floori(i/2.)*552
  txt(x+6,y+28,["左横","左纵","右横","右纵"][i]+"   "+[["偏航","油门","滚转","俯仰"],["偏航","俯仰","滚转","油门"],["滚转","俯仰","偏航","油门"]][mode][i],18)
  btn(x+142,y,126,"轴  "+str(axes[i]),"a"+str(i))
  btn(x+280,y,114,"反向","s"+str(i),signs[i]<0)
  txt(x+419,y+28,"%+d"%roundi(sticks[i]*100),18,GREEN)
 btn(382,761,250,"正在采样…" if calibration_id>=0 else "双杆居中校准","cal",true)
 btn(642,761,300,"正在识别…" if wizard_step>=0 else "自动识别轴与行程","wizard",true)
 btn(952,761,250,"操纵响应    "+["柔和","标准","灵敏"][response],"response")
 btn(1212,761,276,"打开系统手柄测试","joycpl")
 var msg=calibration_text if calibration_text!="" else "将两根摇杆置于中位，保持稳定后开始校准。"
 if wizard_step>=0:msg+="    %.1f / %.1f 秒"%[wizard_time,(.9 if wizard_step==0 else 1.25 if wizard_step<=4 else 4.5)]
 txt(388,812,msg,17,GREEN if wizard_step>=0 else CYAN)
 if ids.is_empty():
  txt(388,842,"未检测到手柄：SM600 拨到 Reflex XTR → 关机再开机 → 换 USB 2.0 口",15,RED)
 else:
  var name=Input.get_joy_name(ids[device%ids.size()])
  var kind="SM600" if Pad.is_sm600(name) else "通用手柄"
  txt(388,842,"设备："+short_pad_name(name)+"（"+kind+"）"+raw_axis_line(ids),15,GREEN if kind=="SM600" else CYAN)

func act(id):
 if id=="wizard":
  start_wizard()
 elif id=="joycpl":
  open_joy_panel()
 elif id=="device":
  refresh_pads()
  if pads.is_empty():
   calibration_text="未检测到手柄：确认 joy.cpl 能看到 SM600（档位 Reflex XTR，关机再开机）"
  else:
   device=(device+1)%pads.size()
   wizard_step=-1
   calibration_text="已切换设备："+short_pad_name(Input.get_joy_name(pads[device]))
 elif id=="cal":
  start_calibration()
 elif id=="menu":
  super.act(id)
  save_spans()
  return
 elif id.begins_with("a") and id.length()==2 and id.right(1).is_valid_int():
  super.act(id)
  var i=int(id.right(1))
  if i>=0 and i<4:
   spans[i]=1.
   save_spans()
 else:
  super.act(id)
  return
 ui_dirty=true
 hud.queue_redraw()
