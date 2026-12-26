extends Control
var lab
const blue=Color("1265db")
const orange=Color("ea6838")
const teal=Color("0eaa98")
const grey=Color("65738b")
func line(a,b,c=blue,w=2.):draw_line(a,b,c,w,true)
func arrow(a,b,c):
 line(a,b,c,1.5)
 var d=(a-b).normalized()
 line(b,b+d.rotated(.46)*5,c,1.4)
 line(b,b+d.rotated(-.46)*5,c,1.4)
func txt(p,s,c=grey,w=110):
 draw_string(lab.fnt,p,s,HORIZONTAL_ALIGNMENT_CENTER,w,12,lab.mute if c==grey else c)
func _draw():
 if not lab:return
 draw_set_transform(Vector2.ZERO,0,size/Vector2(300,124))
 var u=lab.value/100.
 var phase=lab.phase
 var key=10*lab.topic+lab.step
 if key<2:
  var points=PackedVector2Array()
  for i in range(61):
   var t=i/60.
   points.push_back(Vector2(26+249*t,65-35*sqrt(t)*(1-t)+7*t))
  for i in range(60,-1,-1):
   var t=i/60.
   points.push_back(Vector2(26+249*t,65+7*sqrt(t)*(1-t)+7*t))
  draw_colored_polygon(points,Color("dbe7f6"))
  draw_polyline(points,Color("283c5b"),1.6,true)
  for i in range(1,12):
   var t=i/12.
   var p=Vector2(26+249*t,65-35*sqrt(t)*(1-t)+7*t)
   arrow(p-Vector2(0,3),p-Vector2(3,(1-t)*17+9),blue)
   p.y=65+7*sqrt(t)*(1-t)+7*t
   arrow(p+Vector2(0,4),p+Vector2(-2,(1-t)*12+9),orange)
  txt(Vector2(64,20),"上表面低压",blue)
  txt(Vector2(67,111),"下表面高压",orange)
  arrow(Vector2(220,59),Vector2(220,12),teal)
  txt(Vector2(223,26),"升力",teal,42)
 elif key==10 or key==30 or key==31 or key==40:
  var labels={10:["外壳","磁片","绕组","铁芯"],30:["3.7 V","3.7 V","3.7 V"],31:["1 号","2 号","3 号","4 号"],40:["角速度","比力","磁场","气压"]}[key]
  var n=labels.size()
  var dx=280./n
  txt(Vector2(25,27),{10:"外转子    /    定子",30:"3S   ·   11.1 V",31:"电池   →   分电板",40:"姿态与高度估计"}[key],blue,250)
  line(Vector2(10+dx*.5,49),Vector2(290-dx*.5,49))
  line(Vector2(150,33),Vector2(150,49))
  for i in n:
   var x=10+dx*(i+.5)
   arrow(Vector2(x,49),Vector2(x,67),blue)
   draw_rect(Rect2(x-30,72,60,31),Color("d8e8ff"))
   txt(Vector2(x-30,92),labels[i],blue,60)
 elif key in [11,21]:
  for i in 3:
   txt(Vector2(0,28+i*39),["A","B","C"][i],grey,30)
   var last=Vector2.ZERO
   for j in 6:
    var q=Vector2(31+42*j,24+i*39-12*[1,1,0,-1,-1,0][posmod(j-2*i,6)])
    var c=[blue,orange,teal][i]
    if j:line(last,q,c)
    last=q+Vector2(42,0)
    line(q,last,c)
  var x=31+252*fposmod(phase,1.)
  line(Vector2(x,4),Vector2(x,120),grey,1)
 elif key==20:
  for j in 2:
   var x=12+j*140
   var d=(1100+800*u)/2500*140
   draw_rect(Rect2(x,23,d,59),Color("d5e8ff"))
   draw_polyline(PackedVector2Array([Vector2(x,82),Vector2(x,23),Vector2(x+d,23),Vector2(x+d,82),Vector2(x+140,82)]),blue,2,true)
  txt(Vector2(10,109),"PWM    /    400 Hz     ·     T = 2500 μs",grey,280)
 elif key in [50,51,41]:
  var a=Vector2(150,65)
  if key==50:
   for j in int(lab.value):
    var b=a+Vector2(114,0).rotated(TAU*j/lab.value)*Vector2(1,.44)
    line(a,b,Color("99bfef"))
    draw_circle(b,4,blue)
   draw_circle(a,8,teal if lab.value>=4 else orange)
  else:
   var r=deg_to_rad(lab.value)
   draw_arc(a,48,0,TAU,64,Color("cbdaf0"),1.5,true)
   draw_dashed_line(a-Vector2(121,0),a+Vector2(121,0),grey,1,5)
   if key==51:
    arrow(a,a+Vector2(0,-43).rotated(r),blue)
    if lab.bias:arrow(a,a+Vector2(0,-43).rotated(r+.349),orange)
    txt(Vector2(167,22),"N",grey,20)
   else:
    var d=Vector2(106,0).rotated(r)
    line(a-d,a+d,blue,4)
    draw_circle(a,5,orange)
 else:
  for j in 5:line(Vector2(14,j*20+14),Vector2(286,j*20+14),Color("dae2ef"),1.)
  for j in (3 if key==42 else 2):
   var pts=PackedVector2Array()
   for i in 121:
    var t=i/120.
    var y=91-72*(t if j==0 else t*t)
    if key==32:y=19+43*t+16*pow(t,9)+j*(1+24*u*u)
    if key==42:y=55-lab.responses[j][i]*1.23
    pts.append(Vector2(14+t*272,y))
   draw_polyline(pts,[blue,orange,teal][j if key!=42 else 2-j],2,true)
  var x=14+272*(fmod(lab.elapsed,5)/5 if key==42 else u)
  if key!=32:line(Vector2(x,10),Vector2(x,96),grey,1)
  txt(Vector2(5,116),{22:"蓝  转速       橙  电流",32:"蓝  开路电压       橙  带载电压",42:"绿  P      橙  PD      蓝  PID    /    5 s"}[key],grey,290)

