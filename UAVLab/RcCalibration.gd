extends RefCounted
const NAMES=["油门","俯仰","横滚","偏航"]
const MOVES=["向上推","向前推","向右推","向右推"]
const SLOTS=[[1,3,2,0],[3,1,2,0],[3,1,0,2]]
var conf=ConfigFile.new()
var file="user://sm6_f450.cfg"
var profile=[]
var key=""
var device=-1
var step=-1
var running=false
var info=""
var working=[]
var base=[]
var elapsed=0.
var contender=-1
var lo=0.
var hi=0.
var prior=0.
var raw=[]
func _init():conf.load(file)
func connect_device(id,name):
 device=id
 key=name.sha256_text()
 step=-1
 running=false
 profile=conf.get_value(key,"profile",[]) if id>=0 else []
 if not profile is Array or profile.size()!=4:profile=[]
 var used=[]
 for row in profile:
  if not row is Array or row.size()!=5 or not row[0] is int or row[0] not in range(10) or row[0] in used or row[1] not in [-1,1] or row[2]-row[3]<.3 or row[4]-row[2]<.3:
   profile=[]
   break
  used.append(row[0])
func poll(id,dt):
 if id!=device:connect_device(id,Input.get_joy_guid(id)+Input.get_joy_name(id) if id>=0 else "")
 if id<0:return
 raw=[]
 for i in 10:raw.append(Input.get_joy_axis(id,i))
 if running:sample(raw,dt)
func read(slot,mode):
 var idx=SLOTS[mode].find(slot)
 var row=profile[idx]
 var delta=raw[row[0]]-row[2]
 return clampf(delta/(row[4]-row[2] if delta>=0 else row[2]-row[3])*row[1],-1,1)
func prompt():
 if step<0:return "SM6   /   逐轴绑定与校准"
 if step<4:return "识别"+NAMES[step]+"    "+MOVES[step]
 if step==4:return "双杆置中    同时采集"
 return NAMES[step-5]+"    采集行程"
func begin():
 if device<0:return
 step=0
 running=false
 working=[]
 info="双杆居中，逐一点击识别后推杆。"
func start():
 if running or step<0 or raw.is_empty():return
 base=raw.duplicate()
 running=true
 elapsed=0.
 contender=-1
 if step<4:info=MOVES[step]+"并保持，其他杆静止。"
 elif step==4:info="四通道同步采样中，请保持中立。"
 else:
  lo=working[step-5][2]
  hi=lo
  prior=lo
  info="慢推至两端，分别保持片刻，再回中。"
func sample(values,dt):
 if step<4:
  var best=-1
  var high=.42
  var other=0.
  for i in values.size():
   var v=absf(values[i]-base[i])
   if v>high:
    other=high if best!=-1 else other
    best=i
    high=v
   else:other=maxf(other,v)
  if best==-1 or other>.24 or contender!=best:
   contender=best
   elapsed=0.
   return
  elapsed+=dt
  if elapsed<.16:return
  running=false
  for row in working:
   if row[0]==best:
    info="轴 %d 已绑定，请回中后重新识别。"%best
    return
  working.append([best,1 if values[best]>base[best] else -1,0.,0.,0.])
  step+=1
  info="识别到轴 %d，请将双杆回中后继续。"%best
 elif step==4:
  for row in working:
   var n=row[0]
   if absf(values[n]-base[n])>.035:
    base=values.duplicate()
    elapsed=0.
    return
  elapsed+=dt
  if elapsed<.65:return
  running=false
  for row in working:
   if absf(values[row[0]])>.63:info="偏离中位过大，请回中重试。";return
   row[2]=(values[row[0]]+base[row[0]])*.5
  step+=1
  info="中位已采集，下一步分别采集各通道行程。"
 else:
  var row=working[step-5]
  var v=values[row[0]]
  if absf(prior-v)<.05:
   lo=minf(lo,v)
   hi=maxf(hi,v)
  prior=v
  info="%s   最小 %.2f   最大 %.2f   两端推满后回中"%[NAMES[step-5],lo,hi]
  elapsed=elapsed+dt if absf(v-row[2])<.08 and row[2]-lo>=.35 and hi-row[2]>=.35 else 0.
  if elapsed<.34:return
  row[3]=lo
  row[4]=hi
  running=false
  step+=1
  info="行程已采集。"
  if step==9:
   conf.set_value(key,"profile",working)
   if conf.save(file)!=OK:step=8;info="无法保存，请重试。";return
   profile=working.duplicate(true)
   step=-1
   info="四轴校准已保存并启用。"
func action(id):
 if id=="smexit":
  step=-1
  running=false
  info="已取消，保留原校准。"
 elif id=="smmanual":
  profile=[]
  if conf.has_section(key):conf.erase_section(key)
  conf.save(file)
  info="已恢复手动设置。"
 elif step<0:begin()
 elif running:running=false;info="已停止，请回中重试。"
 else:start()
