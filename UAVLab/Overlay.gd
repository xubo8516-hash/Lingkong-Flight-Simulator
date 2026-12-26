extends Control
var lab
var under=false
const blue=Color("1264db")
const ink=Color("263957")
func tag(p,s,col=blue):
 var width=lab.fnt.get_string_size(s,HORIZONTAL_ALIGNMENT_LEFT,-1,14).x+38
 p.x=clampf(p.x,425,1160-width)
 p.y=clampf(p.y,106,710)
 var bg=lab.style(lab.surface,15,lab.border,true)
 draw_style_box(bg,Rect2(p,Vector2(width,31)))
 draw_circle(p+Vector2(15,16),4,col,true,-1,true)
 draw_string(lab.fnt,p+Vector2(26,21),s,HORIZONTAL_ALIGNMENT_LEFT,-1,14,lab.ink)
func _draw():
 if not lab or not lab.stage:return
 var st=lab.stage
 var key=10*lab.topic+lab.step
 var cam=st.cam
 if under:
  for x in range(20,1440,25):
   for y in range(103,797,25):
    draw_circle(Vector2(x,y),1,Color(.42,.57,.73,.16),true,-1,true)
  if lab.mode==0 and key==1:
   for i in 4:
    var n=st.get_part("Prop"+str(i+1))
    var h=.14+lab.value*.00144
    var bottom=n.global_position-Vector3.UP*h
    var path=PackedVector2Array()
    for j in 2:
     for k in 62:
      var t=TAU*k/62
      path.append(cam.unproject_position((n.global_position if not j else bottom)+Vector3(cos(t),0,sin(t))*(.126 if not j else .091)))
    draw_colored_polygon(Geometry2D.convex_hull(path),Color(.13,.55,1,.063))
    for j in 4:
     var progress=fmod(lab.flow+j*.25,1)
     var pts=PackedVector2Array()
     for k in 81:
      var t=TAU*k/80
      pts.append(cam.unproject_position(n.global_position+Vector3(cos(t)*(.126-progress*.035),-progress*h,sin(t)*(.126-progress*.035))))
     draw_polyline(pts,Color(.07,.45,.97,.34*(1-progress)+.07),1.8,true)
  return
 if lab.mode!=0 or not lab.labels:return
 match key:
  1:
   var a=cam.unproject_position(Vector3(0,.055,0))
   var b=Vector2(a.x,maxf(113,a.y-(123+lab.value*1.5)*.92/st.span))
   if a.y-b.y>26:
    draw_line(a,b+Vector2(0,15),blue,5,true)
    draw_colored_polygon(PackedVector2Array([b,b+Vector2(-10,27),b+Vector2(10,27)]),blue)
   tag(b+Vector2(14,-4),"总升力  %.1f N"%lab.thrust)
   var nearest=st.get_part("Prop1")
   for i in 4:
    var p=st.get_part("Prop"+str(i+1))
    if st.screen(p).y>st.screen(nearest).y:nearest=p
   tag(st.screen(nearest,Vector3(0,-142,0))+Vector2(25,6),"下洗气流",Color("05a99a"))
  0:tag(st.screen(st.get_part("Prop4"))+Vector2(-73,-77),"1045    /    254 mm")
  10,11:
   for a in [["Bell","外转子"],["Stator","定子绕组"],["Bearing5","下轴承"]]:
    var p=st.screen(st.get_part("Motor4/"+a[0]))
    var sign=1 if a[0]!="Stator" else -1
    var q=p+Vector2(sign*169,-18)
    draw_line(p,q,Color("749cc8"),1.5,true)
    tag(q+Vector2(-91 if sign<0 else 0,-15),a[1])
  20,21,22:tag(st.screen(st.get_part("ESC4"))+Vector2(-84,-118),"三相桥   /   6 × MOSFET")
  30:
   for i in 3:tag(st.screen(st.get_part("LiPo/Cell"+str(i)))+Vector2(195,-14),"%.1f V"%3.7)
  31,32:tag(st.screen(st.get_part("LiPo"))+Vector2(-47,77),"3S    /    2.2 Ah")
  40:
   for i in 4:
    var p=st.screen(st.get_part("Controller/IMU"+str(i)))
    tag(p+Vector2(-149 if i%2==0 else 46,-28),["陀螺仪","加速度计","磁力计","气压计"][i])
  41,42:
   var p=cam.unproject_position(Vector3.ZERO)
   draw_dashed_line(p-Vector2(300,0),p+Vector2(300,0),Color("719bc4"),2,8)
   tag(p+Vector2(-70,-170),"滚转   %+.1f°"%lab.roll)
  50:
   var p=st.screen(st.get_part("GNSS"))
   for i in int(lab.value):
    var t=i*TAU/lab.value
    var q=Vector2(781+282*cos(t),245+113*sin(t))
    draw_dashed_line(p,q,Color(.1,.47,.84,.5),1.6,7)
    draw_circle(q,8,blue,true,-1,true)
    for side in [-1,1]:draw_rect(Rect2(q+Vector2(13*side-5,-5),Vector2(10,10)),ink)
   tag(p+Vector2(24,18),"定位可用" if lab.value>=4 else "约束不足")
  51:
   var p=cam.unproject_position(Vector3.ZERO)
   draw_arc(p,298,0,TAU,120,Color("a2bbda"),1.5,true)
   for i in 36:
    var v=Vector2.UP.rotated(i*TAU/36)
    draw_line(p+v*289,p+v*298,ink,1.4,true)
   tag(p+Vector2(-36,-325),"N   北")


