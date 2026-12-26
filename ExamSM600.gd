extends "res://Exam.gd"
# SM600 / USB 模拟遥控器适配层。
# 只覆写遥控设置页、逐通道绑定与逐通道校准，不改动 Exam.gd 的飞行、模型与场景逻辑。
# 通道顺序固定为 偏航 / 油门 / 滚转 / 俯仰（mode=0），每个通道独立绑定原始轴并独立校准。

const Pad=preload("res://Controller.gd")
const CH_NAMES=["偏航","油门","滚转","俯仰"]
const CH_CENTER=["把偏航杆回到中位","把油门放在中位（约一半）","把滚转杆回到中位","把俯仰杆回到中位"]
const CH_PUSH=["把偏航杆向右推到底","把油门推到最大（向上到底）","把滚转杆向右推到底","把俯仰杆向前推到底（向上）"]
const CH_PUSH_NEG=["把偏航杆向左推到底","把油门拉到最小（向下到底）","把滚转杆向左推到底","把俯仰杆向后拉到底（向下）"]
const CAL_CENTER_TIME=1.5
const CAL_MAX_TIME=8.0
const CAL_HOLD_TIME=.45

var bound=[false,false,false,false]
var calibrated=[false,false,false,false]
var spans=[1.,1.,1.,1.]
var span_pos=[1.,1.,1.,1.]
var span_neg=[1.,1.,1.,1.]
var joy_signature=""
# 仅测试用：不依赖实体手柄，注入手柄轴数据
var test_mode=false
var test_raw=[]

# 逐通道绑定状态
var bind_channel=-1
var bind_phase=0
var bind_time=0.
var bind_counts=0
var bind_sums=[0.,0.,0.,0.,0.,0.,0.,0.]
var bind_base=[0.,0.,0.,0.,0.,0.,0.,0.]
var bind_delta=[0.,0.,0.,0.,0.,0.,0.,0.]

# 逐通道校准状态：0=居中，1=往正方向打满，2=往反方向打满
var cal_channel=-1
var cal_stage=0
var cal_time=0.
var cal_counts=0
var cal_sums=0.
var cal_center_raw=0.
var cal_stage1_peak=0.
var cal_stage1_sign=1.
var cal_pos_travel=0.
var cal_neg_travel=0.
var cal_pos_hold=0.
var cal_neg_hold=0.

func _ready():
 super._ready()
 mode=0
 if cfg.has_section_key("input","bound"):
  var saved_bound=cfg.get_value("input","bound",bound)
  if saved_bound is Array and saved_bound.size()==4:
   for i in 4:bound[i]=bool(saved_bound[i])
 if cfg.has_section_key("input","calibrated"):
  var saved_cal=cfg.get_value("input","calibrated",calibrated)
  if saved_cal is Array and saved_cal.size()==4:
   for i in 4:calibrated[i]=bool(saved_cal[i])
 if cfg.has_section_key("input","span_pos"):
  var saved_pos=cfg.get_value("input","span_pos",span_pos)
  if saved_pos is Array and saved_pos.size()==4:
   for i in 4:span_pos[i]=clampf(float(saved_pos[i]),.05,1.6)
 elif cfg.has_section_key("input","spans"):
  var old_spans=cfg.get_value("input","spans",spans)
  if old_spans is Array and old_spans.size()==4:
   for i in 4:span_pos[i]=clampf(float(old_spans[i]),.05,1.6)
 if cfg.has_section_key("input","span_neg"):
  var saved_neg=cfg.get_value("input","span_neg",span_neg)
  if saved_neg is Array and saved_neg.size()==4:
   for i in 4:span_neg[i]=clampf(float(saved_neg[i]),.05,1.6)
 elif cfg.has_section_key("input","spans"):
  var old_neg=cfg.get_value("input","spans",spans)
  if old_neg is Array and old_neg.size()==4:
   for i in 4:span_neg[i]=clampf(float(old_neg[i]),.05,1.6)
 refresh_pads()

func test():
 assert(Pad.is_sm600("FS-SM600"))
 assert(Pad.is_sm600("FlySky SM600"))
 assert(not Pad.is_sm600("Xbox Controller"))
 assert(Pad.sm600_index(["Xbox","FlySky FS-SM600"])==1)
 assert(absf(Pad.axis_value_range(.8,0.,.9,1.1,1.)-((.8/1.1-.06)/.94))<.001)
 assert(absf(Pad.axis_value_range(-.8,0.,.9,1.1,1.)+(.8/.9-.06)/.94)<.001)
 assert(Pad.axis_value_range(0.,0.,.9,1.1,1.)==0.)
 assert(absf(Pad.axis_value_range(.8,0.,.9,1.1,-1.)+(.8/.9-.06)/.94)<.001)
 bound=[false,false,false,false]
 calibrated=[false,false,false,false]
 bind_channel=-1
 cal_channel=-1
 calibration_text=""
 act("bind1")
 assert(bind_channel==-1 and calibration_text.find("未检测到手柄")>=0)
 calibration_text=""
 act("cal1")
 assert(cal_channel==-1 and calibration_text.find("请先")>=0)
 # 模拟逐通道绑定与逐通道校准（不依赖实体手柄）
 test_mode=true
 test_raw=[0.,0.,0.,0.,0.,0.,0.,0.]
 menu="遥控"
 bound=[false,false,false,false]
 calibrated=[false,false,false,false]
 # 绑定油门到轴2（正向推动）
 start_bind(1)
 assert(bind_channel==1)
 for i in 8:bind_tick(.05)
 assert(bind_phase==1)
 test_raw[2]=.9
 for i in 10:bind_tick(.05)
 assert(bound[1] and axes[1]==2 and signs[1]==1. and not calibrated[1])
 # 重复绑定轴应被拒绝
 start_bind(0)
 for i in 8:bind_tick(.05)
 test_raw[2]=-.9
 for i in 10:bind_tick(.05)
 assert(not bound[0] and calibration_text.find("已绑定给「油门」")>=0)
 # 单通道校准：居中 -> 往一边打满 -> 往另一边打满
 test_raw[2]=0.
 signs[1]=-1. # 模拟绑定时方向记反，校准应自动按“打满”方向纠正
 start_channel_cal(1)
 assert(cal_channel==1 and cal_stage==0)
 for i in 30:cal_tick(.05)
 assert(cal_stage==1)
 test_raw[2]=.8
 for i in 15:cal_tick(.05)
 assert(cal_stage==2)
 test_raw[2]=-.9
 for i in 15:cal_tick(.05)
 assert(cal_channel==-1 and calibrated[1])
 assert(signs[1]==1.)
 assert(absf(centers[1])<.001 and absf(span_pos[1]-.8)<.001 and absf(span_neg[1]-.9)<.001)
 # 校准后直接读通道值
 pads=[0]
 device=0
 test_raw[2]=.8
 controls()
 assert(sticks[1]>.9)
 # 标定后“反向”开关：正/反行程交换，端点保持，方向反转
 act("s1")
 assert(signs[1]==-1. and absf(span_pos[1]-.9)<.001 and absf(span_neg[1]-.8)<.001)
 controls()
 assert(sticks[1]<-.85)
 assert(absf(Pad.axis_value_range(.8,centers[1],span_neg[1],span_pos[1],signs[1])+1.)<.001)
 assert(Pad.axis_value_range(-.9,centers[1],span_neg[1],span_pos[1],signs[1])>.99)
 # 未校准时不允许调反向
 test_raw[2]=0.
 start_bind(0)
 for i in 8:bind_tick(.05)
 test_raw[0]=-.8
 for i in 10:bind_tick(.05)
 assert(bound[0] and axes[0]==0 and signs[0]==-1. and not calibrated[0])
 act("s0")
 assert(signs[0]==-1. and calibration_text.find("先完成")>=0)
 # 单通道校准长时间不动应超时失败，不影响其他通道
 test_raw[0]=0.
 start_channel_cal(0)
 for i in 30:cal_tick(.05)
 assert(cal_stage==1)
 for i in 170:cal_tick(.05)
 assert(cal_channel==-1 and not calibrated[0] and calibrated[1])
 assert(calibration_text.find("没有检测到打满")>=0)
 test_mode=false
 pads=[]
 menu=""
 print("CONTROLLER CHANNEL BIND PASS")
 super.test()

func _physics_process(dt):
 pad_poll-=dt
 if pad_poll<=0.:
  pad_poll=.5
  refresh_pads()
 if bind_channel>=0:bind_tick(dt)
 elif cal_channel>=0:cal_tick(dt)
 super._physics_process(dt)

func pad_names(ids):
 var out=[]
 for id in ids:out.append(Input.get_joy_name(id))
 return out
func short_pad_name(s):
 return s if s.length()<=24 else s.left(23)+"…"
func current_pad_id():
 var ids=live_ids()
 if ids.is_empty():return -1
 return ids[device%ids.size()]
func live_ids():
 if test_mode:return [0]
 return Input.get_connected_joypads()
func live_axis(id,a):
 if test_mode:return float(test_raw[a])
 return Input.get_joy_axis(id,a)
func read_axes(id):
 var out=[]
 for a in Pad.AXIS_COUNT:
  out.append(live_axis(id,a))
 return out
func save_input():
 if test_mode:return
 for key in ["axes","signs","centers","spans","span_pos","span_neg","bound","calibrated","mode"]:
  cfg.set_value("input",key,get(key))
 cfg.save("user://trainer.cfg")
func swap_span(ch:int):
 var t=span_pos[ch]
 span_pos[ch]=span_neg[ch]
 span_neg[ch]=t
 spans[ch]=maxf(span_pos[ch],span_neg[ch])
func refresh_pads():
 var ids=live_ids()
 pads=ids
 var sig=""
 for id in ids:sig+=str(id)+"|"+Input.get_joy_name(id)+";"
 if sig==joy_signature:return false
 joy_signature=sig
 if pads.is_empty():
  if bind_channel>=0 or cal_channel>=0:calibration_text="手柄已断开，请重新连接后再试"
  bind_channel=-1
  cal_channel=-1
  device=0
  return true
 var idx=Pad.sm600_index(pad_names(pads))
 if idx>=0:
  var changed=device%pads.size()!=idx
  device=idx
  if changed and bind_channel<0 and cal_channel<0:
   calibration_text="检测到 SM600：请逐个点击通道「点击绑定」，再逐通道「校准」"
 elif device>=pads.size():
  device=0
 return true
func open_joy_panel():
 if OS.get_name()=="Windows":
  OS.create_process("control.exe",["joy.cpl"])
  calibration_text="已打开系统手柄面板：确认 SM600 出现在列表中并能测试到轴"
 else:
  calibration_text="当前不是 Windows 环境"
func axis(i):
 if pads.is_empty():return 0.
 return live_axis(pads[device%pads.size()],axes[i])
func controls():
 if not test_mode and not sm6.profile.is_empty() and not sm6.raw.is_empty():
  super.controls()
  return
 var keys=[[KEY_A,KEY_D],[KEY_S,KEY_W],[KEY_LEFT,KEY_RIGHT],[KEY_DOWN,KEY_UP]]
 for i in 4:
  var v=0.
  if bound[i] and not pads.is_empty():
   v=Pad.axis_value_range(axis(i),centers[i],span_neg[i],span_pos[i],signs[i])
  var key=int(Input.is_key_pressed(keys[i][1]))-int(Input.is_key_pressed(keys[i][0]))
  var scale=.53 if Input.is_key_pressed(KEY_SHIFT) else 1.
  sticks[i]=clampf(v+scale*key,-1,1)

func start_bind(i:int):
 if i<0 or i>3:return
 if bind_channel==i:
  bind_channel=-1
  calibration_text="已取消绑定「%s」"%CH_NAMES[i]
  return
 var ids=live_ids()
 if ids.is_empty():
  bind_channel=-1
  calibration_text="未检测到手柄：先把 SM600 拨到 Reflex XTR，关机再开机"
  return
 cal_channel=-1
 bind_channel=i
 bind_phase=0
 bind_time=0.
 bind_counts=0
 for a in Pad.AXIS_COUNT:
  bind_sums[a]=0.
  bind_base[a]=0.
  bind_delta[a]=0.
 calibration_text="绑定「%s」：先松开摇杆静止一下……"%CH_NAMES[i]
func bind_tick(dt):
 if bind_channel<0:return
 var ids=live_ids()
 if menu!="遥控" or ids.is_empty():
  bind_channel=-1
  calibration_text="已取消绑定"
  return
 var raw=read_axes(ids[device%ids.size()])
 if bind_phase==0:
  for a in Pad.AXIS_COUNT:bind_sums[a]+=float(raw[a])
  bind_counts+=1
  bind_time+=dt
  if bind_time>=.35:
   for a in Pad.AXIS_COUNT:
    bind_base[a]=bind_sums[a]/maxf(1.,float(bind_counts))
    bind_delta[a]=0.
   bind_phase=1
   bind_time=0.
   calibration_text="绑定「%s」：%s，并保持一下"%[CH_NAMES[bind_channel],CH_PUSH[bind_channel]]
  return
 for a in Pad.AXIS_COUNT:
  var d=float(raw[a])-bind_base[a]
  if absf(d)>absf(bind_delta[a]):bind_delta[a]=d
 var best_axis=-1
 var best_travel=0.
 for a in Pad.AXIS_COUNT:
  if absf(bind_delta[a])>best_travel:
   best_travel=absf(bind_delta[a])
   best_axis=a
 bind_time+=dt
 if best_axis>=0 and best_travel>=.55 and bind_time>=.45:
  finish_bind(best_axis,best_travel)
 elif bind_time>=3.0:
  if best_axis>=0 and best_travel>=.30:
   finish_bind(best_axis,best_travel)
  else:
   var ch=bind_channel
   bind_channel=-1
   calibration_text="没有检测到「%s」的明显动作，请重新点「点击绑定」并推动对应摇杆"%CH_NAMES[ch]
func finish_bind(axis_idx:int,travel:float):
 var ch=bind_channel
 var dup=-1
 for j in 4:
  if j!=ch and bound[j] and axes[j]==axis_idx:dup=j
 if dup>=0:
  bind_channel=-1
  calibration_text="轴 %d 已绑定给「%s」；请换一个轴，或先重新绑定「%s」"%[axis_idx,CH_NAMES[dup],CH_NAMES[dup]]
  return
 var delta=float(bind_delta[axis_idx])
 var sgn=1. if delta>=0. else -1.
 axes[ch]=axis_idx
 signs[ch]=sgn
 bound[ch]=true
 calibrated[ch]=false
 centers[ch]=float(bind_base[axis_idx])
 span_pos[ch]=1.
 span_neg[ch]=1.
 spans[ch]=1.
 bind_channel=-1
 save_input()
 calibration_text="已绑定「%s」→ 轴 %d（%s）。接着点该通道「校准」"%[CH_NAMES[ch],axis_idx,"正向" if sgn>0. else "反向"]

func start_channel_cal(i:int):
 if i<0 or i>3:return
 if cal_channel==i:
  cal_channel=-1
  calibration_text="已取消校准「%s」"%CH_NAMES[i]
  return
 if not bound[i]:
  calibration_text="请先点「点击绑定」把「%s」绑定到遥控器轴，再校准"%CH_NAMES[i]
  return
 var ids=live_ids()
 if ids.is_empty():
  cal_channel=-1
  calibration_text="未检测到手柄：先把 SM600 拨到 Reflex XTR，关机再开机"
  return
 bind_channel=-1
 cal_channel=i
 cal_stage=0
 cal_time=0.
 cal_counts=0
 cal_sums=0.
 cal_center_raw=0.
 cal_stage1_peak=0.
 cal_stage1_sign=1.
 cal_pos_travel=0.
 cal_neg_travel=0.
 cal_pos_hold=0.
 cal_neg_hold=0.
 calibration_text="校准「%s」1/3：%s，保持不动"%[CH_NAMES[i],CH_CENTER[i]]
func cal_tick(dt):
 if cal_channel<0:return
 var ids=live_ids()
 if menu!="遥控" or ids.is_empty():
  cal_channel=-1
  calibration_text="已取消校准"
  return
 var ch=cal_channel
 var raw=live_axis(ids[device%ids.size()],axes[ch])
 cal_time+=dt
 if cal_stage==0:
  cal_sums+=raw
  cal_counts+=1
  if cal_time>=CAL_CENTER_TIME:
   cal_center_raw=cal_sums/maxf(1.,float(cal_counts))
   cal_stage=1
   cal_time=0.
   cal_stage1_peak=0.
   cal_pos_travel=0.
   cal_pos_hold=0.
   calibration_text="校准「%s」2/3：%s，打满后保持一下"%[CH_NAMES[ch],CH_PUSH[ch]]
  return
 if cal_stage==1:
  var d=raw-cal_center_raw
  if absf(d)>absf(cal_stage1_peak)+.005:
   cal_stage1_peak=d
   cal_pos_hold=0.
  else:
   cal_pos_hold+=dt
  cal_pos_travel=absf(cal_stage1_peak)
  if (cal_pos_travel>=.45 and cal_pos_hold>=CAL_HOLD_TIME) or cal_time>=CAL_MAX_TIME:
   if cal_pos_travel<.25:
    cal_channel=-1
    calibration_text="「%s」没有检测到打满动作，请重新点「校准」"%CH_NAMES[ch]
    return
   cal_stage1_sign=1. if cal_stage1_peak>=0. else -1.
   cal_stage=2
   cal_time=0.
   cal_neg_travel=0.
   cal_neg_hold=0.
   calibration_text="校准「%s」3/3：%s，打满后保持一下"%[CH_NAMES[ch],CH_PUSH_NEG[ch]]
  return
 var d2=-(raw-cal_center_raw)*cal_stage1_sign
 if d2>cal_neg_travel+.005:
  cal_neg_travel=d2
  cal_neg_hold=0.
 else:
  cal_neg_hold+=dt
 if (cal_neg_travel>=.45 and cal_neg_hold>=CAL_HOLD_TIME) or cal_time>=CAL_MAX_TIME:
  if cal_neg_travel<.25:
   cal_channel=-1
   calibration_text="「%s」没有检测到反方向打满，请重新点「校准」"%CH_NAMES[ch]
   return
  centers[ch]=cal_center_raw
  span_pos[ch]=clampf(cal_pos_travel,.15,1.6)
  span_neg[ch]=clampf(cal_neg_travel,.15,1.6)
  spans[ch]=maxf(span_pos[ch],span_neg[ch])
  signs[ch]=cal_stage1_sign
  calibrated[ch]=true
  cal_channel=-1
  save_input()
  calibration_text="校准完成：「%s」居中 %+.2f，正向 %.2f，反向 %.2f，方向 %s"%[CH_NAMES[ch],centers[ch],span_pos[ch],span_neg[ch],"正向" if signs[ch]>0. else "反向"]

func raw_axis_line(ids):
 if ids.is_empty():return ""
 var id=ids[device%ids.size()]
 var parts=[]
 for a in Pad.AXIS_COUNT:parts.append("%+.2f"%live_axis(id,a))
 return "    原始轴 0–7： "+" ".join(parts)
func remote_panel():
 if sm6.step>=0 or not sm6.profile.is_empty():
  super.remote_panel()
  return
 var ids=live_ids()
 var label="未检测到手柄    ·    点击刷新"
 if not ids.is_empty():label="当前设备："+short_pad_name(Input.get_joy_name(ids[device%ids.size()]))+"    ·    点击切换"
 btn(382,168,760,label,"device")
 btn(1155,168,335,sm6.prompt(),"smstep",true)
 box(382,228,1108,348)
 for i in 4:
  var x=398+floori(i%2)*550
  var y=246+floori(i/2.)*166
  box(x,y,530,154)
  txt(x+18,y+34,CH_NAMES[i],24)
  var status="未绑定"
  if bound[i] and calibrated[i]:status="已校准 轴 %d · %s"%[axes[i],"正向" if signs[i]>0 else "反向"]
  elif bound[i]:status="已绑定 轴 %d · 待校准"%axes[i]
  txt(x+92,y+33,status,18,GREEN if bound[i] else CYAN)
  txt(x+310,y+33,"当前 %+4d"%roundi(sticks[i]*100),19,GREEN if bound[i] else CYAN)
  hud.draw_rect(Rect2(x+310,y+45,190,8),Color(CYAN,.18))
  var mid=x+405.
  var v=clampf(sticks[i],-1.,1.)
  if absf(v)>.02:
   if v>0.:hud.draw_rect(Rect2(mid,y+45,v*90.,8),GREEN)
   else:hud.draw_rect(Rect2(mid+v*90.,y+45,-v*90.,8),GREEN)
  var hint="先点「点击绑定」，再推动对应摇杆"
  if bind_channel==i:
   var best_axis=-1
   var best_delta=0.
   for a in Pad.AXIS_COUNT:
    if absf(bind_delta[a])>best_delta:
     best_delta=absf(bind_delta[a])
     best_axis=a
   hint="正在监听…… "+("推动该通道摇杆" if best_delta<.05 else "检测到轴 %d  %+.2f"%[best_axis,bind_delta[best_axis]])
  elif cal_channel==i:hint="校准第 %d/3 步：%s"%[cal_stage+1,("保持中位" if cal_stage==0 else ("往一边打满" if cal_stage==1 else "往另一边打满"))]
  elif bound[i] and calibrated[i]:hint="中位 %+.2f ・ 行程 正 %.2f / 反 %.2f"%[centers[i],span_pos[i],span_neg[i]]
  elif bound[i]:hint="已绑定，点「校准」：先居中，再往两边打满"
  txt(x+18,y+70,hint,15,CYAN)
  btn(x+14,y+92,154,"取消绑定" if bind_channel==i else ("重新绑定" if bound[i] else "点击绑定"),"bind"+str(i),bind_channel==i)
  btn(x+180,y+92,154,"校准中…" if cal_channel==i else "校准","cal"+str(i),cal_channel==i)
  btn(x+346,y+92,150,"反向："+(("开" if signs[i]<0 else "关") if calibrated[i] else "—"),"s"+str(i),calibrated[i] and signs[i]<0)
 var msg=calibration_text if calibration_text!="" else "先逐个绑定偏航 / 油门 / 滚转 / 俯仰，再逐个通道「校准」：居中 → 两边打满"
 txt(388,606,msg,20,GREEN if (bind_channel>=0 or cal_channel>=0) else CYAN)
 var sub="每个通道单独绑定、单独校准；绑定后测中心位置和两侧行程。"
 if bind_channel>=0:
  sub="正在绑定「%s」：%s    %.1f 秒"%[CH_NAMES[bind_channel],("请先松开摇杆静止…" if bind_phase==0 else "推动对应摇杆并保持…"),maxf(0.,(0.35 if bind_phase==0 else 3.0)-bind_time)]
 elif cal_channel>=0:
  sub="正在校准「%s」：第 %d/3 步    等待 %.1f 秒"%[CH_NAMES[cal_channel],cal_stage+1,maxf(0.,(CAL_CENTER_TIME if cal_stage==0 else CAL_MAX_TIME)-cal_time)]
 txt(388,638,sub,16,CYAN)
 if ids.is_empty():
  txt(388,674,"未检测到手柄：SM600 拨到 Reflex XTR → 关机再开机 → 换 USB 2.0 口",15,RED)
 else:
  var name=Input.get_joy_name(ids[device%ids.size()])
  var kind="SM600" if Pad.is_sm600(name) else "通用手柄"
  txt(388,674,"设备："+short_pad_name(name)+"（"+kind+"）"+raw_axis_line(ids),15,GREEN if kind=="SM600" else CYAN)

func act(id):
 if id in ["smstep","smexit","smmanual"]:
  bind_channel=-1
  cal_channel=-1
  super.act(id)
  return
 if id.begins_with("bind") and id.length()==5 and id.substr(4).is_valid_int():
  start_bind(int(id.substr(4)))
 elif id.begins_with("cal") and id.length()==4 and id.right(1).is_valid_int():
  start_channel_cal(int(id.right(1)))
 elif id=="device":
  refresh_pads()
  if pads.is_empty():
   calibration_text="未检测到手柄：确认 joy.cpl 能看到 SM600（档位 Reflex XTR，关机再开机）"
  else:
   device=(device+1)%pads.size()
   bind_channel=-1
   cal_channel=-1
   calibration_text="已切换设备："+short_pad_name(Input.get_joy_name(pads[device]))
 elif id=="joycpl":
  open_joy_panel()
 elif id.begins_with("s") and id.length()==2 and id.right(1).is_valid_int():
  var i=int(id.right(1))
  if i>=0 and i<4:
   if not calibrated[i]:
    calibration_text="请先完成「%s」的绑定和校准，再调整反向"%CH_NAMES[i]
   else:
    signs[i]*=-1.
    swap_span(i)
    save_input()
    calibration_text="「%s」方向已反转（%s）"%[CH_NAMES[i],"正向" if signs[i]>0 else "反向"]
 elif id=="menu":
  bind_channel=-1
  cal_channel=-1
  super.act(id)
  save_input()
  return
 else:
  super.act(id)
  return
 ui_dirty=true
 hud.queue_redraw()