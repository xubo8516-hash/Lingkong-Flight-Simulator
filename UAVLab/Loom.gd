extends RefCounted
# Signal names are always LOCAL to that device. Indices in the saved map are zero-based.
const A=["5V","TX","RX","CTS","RTS","GND"]
const B=["5V","RX","TX","RTS","CTS","GND"]
const ALT=["GND","TX","RX","5V"]
const COLORS=[0xe9404e,0x0088ed,0xfc9e12,0x8f65ed,0x13ad84,0x30394c]
const WHY=["5 V 由飞控供给电台。3.3 V 是逻辑电平，不能作为 5 V 电源使用。","飞控 TX 发送，电台 RX 采样。按本端方向命名，针号相同也能实现收发互接。","飞控 RX 监听电台 TX，接两个输入时没有信号源，数据无法返回。","飞控 CTS 读取电台 RTS，判断对端是否允许发送。","飞控 RTS 通知电台 CTS 本端是否可以接收。关闭流控时两根都要留空。","共地给双方提供一致的电平参考，否则接收端可能误判高低电平。"]
var path="user://f450_looms.cfg"
var mapping=[-1,-1,-1,-1,-1,-1]
var applied=[]
var adapter=false
var flow=true
var current=-1
var message=""
var ok=false
var w
var l
var owner
var screen
var changed=false
func pins():return ALT if adapter else B
func mate(i):return -1 if not flow and i in [3,4] else pins().find(B[i])
func explain(i):
 var j=mapping[i]
 var target=mate(i)
 var prefix="A%d %s  →  "%[i+1,A[i]]
 if target<0:return prefix+("留空正确。未启用硬件流控。" if j==-1 else "请拔除。当前关闭硬件流控，保留此线可能干扰发送。")
 var fix="请接 B%d %s。"%[target+1,B[i]]
 if j<0 or j>=pins().size():return prefix+"断路。"+fix
 var dest_signal=pins()[j]
 prefix+="B%d %s    "%[j+1,dest_signal]
 if j==target:return prefix+WHY[i]
 if dest_signal in ["5V","GND"] and A[i] in ["5V","GND"]:return prefix+"极性反接，有短路风险，已禁止上电。"+fix
 if "5V" in [dest_signal,A[i]]:return prefix+"电源误接信号，可能损坏 3.3 V 接口。"+fix
 if "GND" in [dest_signal,A[i]]:return prefix+"信号被接地，可能造成输出短路。"+fix
 if A[i] in ["TX","RTS"] and dest_signal in ["TX","RTS"]:return prefix+"两个输出争用，电平冲突。"+fix
 if A[i] in ["RX","CTS"] and dest_signal in ["RX","CTS"]:return prefix+"两端都是输入，没有驱动源。"+fix
 return prefix+"数据线与流控线混接，串口无法正常工作。"+fix
func check():
 for i in [0,5,1,2,3,4]:
  if mapping[i]!=mate(i):
   current=i
   message=explain(i)
   ok=false
   return false
 message="通过    供电方向、共地、双向收发和流控均匹配。可保存并应用到装配。"
 ok=true
 return true
func assign(i,j):
 if i<0 or i>=6 or j>=pins().size() or j< -1:return
 if j!=-1 and mapping.has(j):mapping[mapping.find(j)]=-1
 mapping[i]=j
 current=i
 changed=true
 ok=j==mate(i)
 message=explain(i)
func select_a(i):
 current=i
 message=explain(i)
 ok=mapping[i]==mate(i)
 paint()
func select_b(j):
 if current>=0:assign(current,j)
 else:message="先点选左侧 A 端，再指定 B 端针号。"
 paint()
func preset(i):
 mapping=[[-1,-1,-1,-1,-1,-1],[0,1,2,3,4,5],[0,2,1,3,4,5],[5,4,3,2,1,0]][i].duplicate()
 if adapter and i!=0:mapping=[0,1,2,-1,-1,3]
 if not flow:mapping[3]=-1;mapping[4]=-1
 current=-1
 changed=true
 message="点击两端针位逐芯连接，重新选针即可改线。检查前禁止模拟上电。"
 ok=false
 paint()
func change_profile():
 adapter=not adapter
 flow=not adapter
 preset(0)
func toggle_flow():
 flow=not flow
 mapping[3]=-1
 mapping[4]=-1
 changed=true
 inspect()
func inspect():
 check()
 paint()
func save_map(apply):
 if apply and not check():paint();return
 var cfg=ConfigFile.new()
 cfg.load(path)
 cfg.set_value(str(owner.fc),"map",[adapter,flow,mapping])
 if cfg.save(path)!=OK:
  message="无法保存，请检查用户目录。"
  paint()
  return
 message="已保存此板卡的线束草稿。"
 if apply:
  applied=[owner.fc,adapter,flow,mapping.duplicate()]
  owner.selected=owner.index==11
  owner.note="线序已验证，请插入 TELEM 1。" if owner.selected else "线束已保存，装到数传时选择线头。"
  close()
  owner.lab.rebuild()
 else:paint()
func restore():
 var cfg=ConfigFile.new()
 cfg.load(path)
 var row=cfg.get_value(str(owner.fc),"map",[])
 if row.size()==3 and row[2] is Array and row[2].size()==6:
  adapter=row[0]
  flow=row[1] and not adapter
  mapping=row[2].duplicate()
  for i in 6:
   if not mapping[i] is int or mapping[i]<-1 or mapping[i]>=pins().size():mapping[i]=-1
  inspect()
 else:
  message="该板卡还没有保存的线束。"
  paint()
func close():
 if is_instance_valid(w):w.queue_free()
 w=null
 screen=null
func open(station):
 if is_instance_valid(w):return
 owner=station
 l=owner.lab
 w=Window.new()
 w.title="凌空     /     F450     ·     双端线束实验室"
 w.size=Vector2i(1090,690)
 w.content_scale_size=w.size
 w.content_scale_mode=Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
 w.transient=true
 w.exclusive=true
 w.visible=false
 l.add_child(w)
 w.close_requested.connect(close)
 if applied.size()>0 and applied[0]==owner.fc:
  adapter=applied[1]
  flow=applied[2]
  mapping=applied[3].duplicate()
  inspect()
 else:
  adapter=false
  flow=true
  preset(0)
 w.popup_centered_clamped(w.size,.94)
func color(i):return Color.hex((COLORS[i]<<8)+255)
func face(x,labels,a):
 var c=l.card(screen,x,148,264,55,Color("233750"),9,false)
 for j in labels.size():
  var u=12+j*40
  var cell=l.card(c,u,8,37,39,l.surface,4,false)
  l.card(cell,11,4,14,10,Color("d39948"),2,false)
  l.label(cell,0,14,37,22,str(j+1),14,l.blue if j==0 else l.ink,true,1)
 l.card(c,97,-5,70,9,Color("233750"),2,false)
 l.card(c,10,48,39,4,Color("ef4255"),2,false)
 for i in labels.size():
  var s=labels[i]
  var voltage="5 V" if s=="5V" else ("0 V" if s=="GND" else "3.3 V")
  var io="" if s=="GND" else ("输出" if s in ["TX","RTS"] or (s=="5V" and a) else "输入")
  var txt="%s%d    %-4s    %s   %s"%["A" if a else "B",i+1,s,voltage,io]
  l.button(screen,x,218+i*46,264,39,txt,select_a.bind(i) if a else select_b.bind(i),1 if current>=0 and (i==current if a else mapping[current]==i) else 0,15)
func lines():
 if not is_instance_valid(screen):return
 for i in 6:
  var j=mapping[i]
  var p=Vector2(313,237+i*46)
  screen.draw_circle(p,6,color(i))
  if j<0:continue
  var q=Vector2(776,237+j*46)
  var path2=PackedVector2Array()
  for k in 41:path2.append(p.bezier_interpolate(p+Vector2(215,0),q-Vector2(215,0),q,k/40.))
  screen.draw_polyline(path2,Color.WHITE,8,true)
  screen.draw_polyline(path2,color(i),4,true)
  screen.draw_circle(q,6,color(i))
func paint():
 if not is_instance_valid(w):return
 if is_instance_valid(screen):
  w.remove_child(screen)
  screen.queue_free()
 screen=l.card(w,0,0,1090,690,l.canvas,0,false)
 screen.draw.connect(lines)
 l.label(screen,34,14,700,40,"数传线束    /    双端配线",23,l.ink,true)
 l.button(screen,697,15,205,38,"教学转接板 4P" if adapter else "3DR SiK Air  6P",change_profile,2)
 l.button(screen,915,15,143,38,"硬件流控   "+("开" if flow else "关"),toggle_flow,1 if flow else 0).disabled=adapter
 l.label(screen,35,56,1030,30,"端视示意    从配合面看，卡扣在上，红线标 1 脚。图中按针号展开，从线背看会镜像。颜色用于教学，按信号核对。",15,l.mute)
 l.label(screen,35,99,470,34,owner.FC[owner.fc]+"   /   TELEM 1   ·   "+("DF13" if owner.fc==0 else "JST-GH")+" 6P",17,l.ink,true)
 l.label(screen,660,99,395,34,"自定义过渡板   /   2.54 mm 4P" if adapter else "3DR SiK Air    /    JST-GH 6P",17,l.ink,true,2)
 for i in 4:
  if adapter and i>1:continue
  l.button(screen,340+i*103,154,96,36,["清空","同序","交换 2/3","反序"][i],preset.bind(i),0,14)
 face(34,A,true)
 face(792,pins(),false)
 var foot=l.card(screen,34,499,1022,89,(Color("173f39") if ok else Color("492f35")) if l.dark else (Color("dcefe9") if ok else Color("ffece7")),10,false)
 l.label(foot,17,5,987,79,message,17,(Color("8ef6d6") if ok else Color("ffc6b6")) if l.dark else (Color("076350") if ok else Color("9a4027")),true,0,true)
 for i in 6:l.button(screen,34+174*i,608,154,49,["取消","拔出本芯","读入","保存草稿","检查","检查并应用"][i],[close,select_b.bind(-1),restore,save_map.bind(false),inspect,save_map.bind(true)][i],1 if i==5 else 2 if i==4 else 0)
