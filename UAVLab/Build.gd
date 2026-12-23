extends SceneTree
# Model authoring uses millimetres. The outer node converts to Godot metres.

const U=Vector3.UP
const ink=0x222937
const dark=0x101621
const grey=0x475263
const silver=0xc3ccda
const alu=0x808fa4
const ivory=0xf1f4f7
const red=0xe0323d
const gold=0xe6aa46
const pcb=0x12665f
const orange=0xff7e23
const blue=0x2677fe
const copper=0xd87530
var body=Node3D.new()
var root_mm=Node3D.new()
var materials={}
var shapes={}
var blade={}
func _initialize():
 body.name="X450"
 root_mm.name="Components"
 body.add_child(root_mm)
 root_mm.scale=Vector3.ONE*.001
 frame()
 avionics()
 for i in 4: arm(i)
 for n in body.find_children("*","",true,false): n.owner=body
 var out=PackedScene.new()
 var err=out.pack(body)
 if err==OK:err=ResourceSaver.save(out,"res://UAVLab/X450.scn",ResourceSaver.FLAG_COMPRESS)
 print("X450 nodes ",body.find_children("*","",true,false).size()," save ",err)
 body.free()
 quit(err)
func node(p,id,pos=Vector3.ZERO):
 var n=Node3D.new()
 n.name=id
 p.add_child(n,true)
 n.position=pos
 return n
func part(id,g,pos,offset):
 var n=node(root_mm,id,pos)
 n.set_meta("group",g)
 n.set_meta("explode",offset)
 return n
func mat(c):
 if not materials.has(c):
  var m=StandardMaterial3D.new()
  m.albedo_color=Color.hex((c<<8)+255)
  m.metallic=.68 if c in [gold,copper,silver,alu] else .12
  m.roughness=.28 if c in [silver,alu,copper,gold,red] else .48
  m.cull_mode=BaseMaterial3D.CULL_DISABLED
  materials[c]=m
 return materials[c]
func mesh(p,pos,shape,c):
 var n=MeshInstance3D.new()
 p.add_child(n)
 n.position=pos
 n.mesh=shape
 n.material_override=mat(c)
 return n
func box(p,pos,d,c,ang=0.):
 if not shapes.has("box"):shapes.box=BoxMesh.new()
 var n=mesh(p,pos,shapes.box,c)
 n.rotation.y=ang
 n.scale=d
 return n
func cyl(p,pos,r,h,c,seg=24,rt=1.):
 var key=str(seg,"/",rt)
 if not shapes.has(key):
  var m=CylinderMesh.new()
  m.top_radius=rt
  m.bottom_radius=1
  m.height=1
  m.rings=0
  m.radial_segments=seg
  shapes[key]=m
 var n=mesh(p,pos,shapes[key],c)
 n.scale=Vector3(r,h,r)
 return n
func ring(p,pos,r,t,c):
 var key=Vector3(r,t,-1)
 if not shapes.has(key):
  var m=TorusMesh.new()
  m.inner_radius=r-t
  m.outer_radius=r+t
  m.rings=32
  m.ring_segments=8
  shapes[key]=m
 return mesh(p,pos,shapes[key],c)
func rod(p,a,b,r,c,rect=0.):
 var d=b-a
 var n=cyl(p,(a+b)/2,r,d.length(),c,10) if rect==0 else box(p,(a+b)/2,Vector3(r,d.length(),rect),c)
 n.quaternion=Quaternion(U,d.normalized())
 return n
func cable(p,points,r,c):
 var curve=Curve3D.new()
 for i in points.size():
  var v=(points[mini(points.size()-1,i+1)]-points[maxi(i-1,0)])*.16
  curve.add_point(points[i],-v,v)
 for i in points.size()-1:
  var a=points[i]
  for j in range(1,5):
   var b=curve.sample(i,j*.25)
   rod(p,a,b+(b-a).normalized()*.22,r,c)
   a=b
func bolt(p,pos,r=2.35,under=false):
 var n=node(p,"Socket",pos)
 if under:n.rotation.x=PI
 cyl(n,Vector3.ZERO,r*1.23,.6,alu)
 cyl(n,U*.95,r,1.7,silver,16)
 cyl(n,U*1.85,r*.57,.12,dark,6)
 cyl(n,-U*3,r*.55,6,grey,10)
func print_top(p,txt,pos,s,c,angle=0.):
 var l=Label3D.new()
 p.add_child(l)
 l.text=txt
 l.font_size=56
 l.pixel_size=s/44.
 l.modulate=mat(c).albedo_color
 l.position=pos
 l.rotation=Vector3(-PI/2,angle,0)
 l.double_sided=false
 l.outline_size=0
 l.alpha_cut=Label3D.ALPHA_CUT_DISCARD
 return l
func frame():
 for k in 2:
  var n=part("Deck"+str(k),k*2,U*(22-32*k),U*(65-96*k))
  for j in [-1,1]:
   box(n,Vector3(0,0,j*34),Vector3(80,2.6,47),ink)
   box(n,Vector3(j*41,0,0),Vector3(18,2.6,90),ink)
   for side in [-1,1]:
    var a=side*j*PI/4
    box(n,Vector3(j*42,0,side*42),Vector3(43,2.6,31),ink,-a)
    for q in [-1,1]:
     box(n,Vector3(j*(41+q*7),1.33,side*(41-q*7)),Vector3(26,.14,2),gold,-a)
    box(n,Vector3(31*j,1.34,side*39),Vector3(8,.15,6),gold)
   box(n,Vector3(0,1.34,j*54),Vector3(72,.12,1),gold)
  box(n,Vector3.ZERO,Vector3(65,2.6,35),ink)
  if k:print_top(n,"POWER   /   X4",Vector3(0,1.45,38),5,ivory)
 var b=part("LiPo",13,Vector3(0,-32,0),Vector3(0,-130,0))
 for j in 3:
  var cell=node(b,"Cell"+str(j),Vector3(0,(j-1)*10,0))
  box(cell,Vector3.ZERO,Vector3(47,9.6,112),grey)
  for s in [-1,1]:box(cell,Vector3(0,0,s*55),Vector3(44,8,3),alu)
 for s in [-1,1]:
  box(b,Vector3(0,0,33*s),Vector3(50,34,12),dark)
  box(b,Vector3(0,17.1,33*s),Vector3(34,.3,3),orange)
  cable(b,[Vector3(12*s,6,53),Vector3(9*s,6,69),Vector3(5*s,9,75)],2.5,red if s==1 else dark)
 box(b,Vector3(0,9,80),Vector3(19,10,16),0xffb51c)
 for s in [-1,1]:rod(b,Vector3(s*4.5,9,88),Vector3(s*4.5,9,90),3.1,gold)
 box(b,Vector3(0,15.4,0),Vector3(45,1,46),0x3151c7)
 print_top(b,"3S\n2200",Vector3(0,16.2,0),8,ivory)
func avionics():
 var f=part("Controller",5,U*39,U*150)
 for s in [-1,1]:
  for t in [-1,1]:
   cyl(f,Vector3(15*s,-11,t*24),4.2,9,grey)
   bolt(f,Vector3(16*s,10,t*26),1.6)
 box(f,Vector3.ZERO,Vector3(43,18,68),dark)
 box(f,U*9,Vector3(39,2,63),ink)
 box(f,Vector3(0,10.1,0),Vector3(37,.3,41),grey)
 print_top(f,"▲\nPX   2.4\nFLIGHT",Vector3(0,10.5,0),5.4,ivory)
 for s in [-1,1]:
  box(f,Vector3(19*s,10,0),Vector3(1,1,46),alu)
  for j in 6:box(f,Vector3(j*5-13,8,31*s),Vector3(4.5,5,6),ivory)
 for k in 12:
  for j in 3:box(f,Vector3(-14+k*2.54,-3+j*2.54,36),Vector3(.75,.75,6),gold)
 for j in 4:
  var n=node(f,"IMU"+str(j),Vector3(10*(j%2*2-1),0,10*(int(j/2)*2-1)))
  box(n,Vector3.ZERO,Vector3(17,2,17),pcb)
  box(n,U*2,Vector3(10,2,10),alu if j==3 else dark)
  for side in [-1,1]:
   for x in 6:box(n,Vector3(x*1.6-4,1.2,side*5.7),Vector3(.8,.55,2),gold)
 for i in 4:
  var x=i*4-6
  cable(f,[Vector3(x,6,32),Vector3(x,10,45),Vector3(x,-3,54),Vector3(x*1.7,-26,62),Vector3(x*3,-39,49)],1.45,[red,ivory,orange,dark][i])
 var gps=part("GNSS",6,Vector3(28,109,-34),Vector3(64,161,-50))
 cyl(gps,-U*45,2.25,81,ink)
 cyl(gps,-U*82,8,6,grey)
 cyl(gps,Vector3.ZERO,23,11,dark,56)
 cyl(gps,U*6,23,3,grey,56,.91)
 ring(gps,U*7.4,18,.62,silver)
 print_top(gps,"▲\nGNSS",U*7.7,6.5,ivory)
 cable(gps,[Vector3(-4,-4,0),Vector3(-4,-73,0),Vector3(-9,-80,10),Vector3(-18,-63,4)],1.3,dark)
 var rx=part("Radio",7,Vector3(-34,32,-12),Vector3(-109,102,0))
 box(rx,Vector3.ZERO,Vector3(20,14,45),ink)
 box(rx,U*7,Vector3(19,.5,33),orange)
 print_top(rx,"RX  8",U*7.5,5,dark)
 for i in 2:cable(rx,[Vector3(0,0,-20),Vector3(-9,0,-33),Vector3(-78+i*55,15,-51-i*50)],.86,grey)
 var buzz=part("Piezo",8,Vector3(35,31,14),Vector3(120,70,50))
 cyl(buzz,Vector3.ZERO,8,14,dark)
 cyl(buzz,U*7.1,3,.4,grey)
 ring(buzz,U*7.5,6,.55,alu)
 var key=part("Switch",9,Vector3(-30,31,31),Vector3(-83,59,80))
 cyl(key,Vector3.ZERO,8,13,alu)
 cyl(key,U*6,6,5,red)
 ring(key,U*8.4,4,.5,ivory)

func arm(i):
 var a=(i+.5)*PI/2
 var x=Vector3(cos(a),0,sin(a))
 var k=str(i+1)
 var c=red if x.z<0 else ivory
 var n=part("Arm"+k,1,Vector3.ZERO,x*90)
 n.rotation.y=-a
 # Twin flanges and alternating diagonal ribs leave open triangular bays.
 for j in [-1,1]:
  for s in [-1,1]:
   rod(n,Vector3(41,6+13*j,s*15),Vector3(220,6+11*j,s*9),3.8,c,3.8)
  for t in 8:
   var q=51+t*20
   var v=1 if t%2 else -1
   rod(n,Vector3(q,6-11*v,j*(15-t*.7)),Vector3(q+20,6+11*v,j*(14.3-t*.7)),3,c,3)
   if t%2==0:rod(n,Vector3(q,18,j*13),Vector3(q+20,18,-j*11),3,c,3)
  box(n,Vector3(51,6,13*j),Vector3(24,28,7),c)
  rod(n,Vector3(204,-5,9*j),Vector3(210,-32,8*j),4,c,3.5)
  rod(n,Vector3(232,2,8*j),Vector3(225,-32,8*j),4,c,3.5)
  box(n,Vector3(218,-32,8*j),Vector3(19,3,3),c)
 box(n,Vector3(217,14,0),Vector3(30,7,25),c)
 cyl(n,Vector3(225,17,0),18,6,c,32)
 for t in 4:
  var angle=t*PI/2
  cyl(n,Vector3(225+cos(angle)*9,10,sin(angle)*9),2.5,1.4,grey)
 var leg=part("Skid"+k,3,Vector3.ZERO,x*77-U*103)
 leg.rotation.y=-a
 var cv=Curve3D.new()
 cv.add_point(Vector3(50,-12,0),Vector3.ZERO,Vector3(53,-6,0))
 cv.add_point(Vector3(122,-144,0),Vector3(-9,76,0))
 for j in 14:
  var p=cv.sample(0,j/14.)
  var q=cv.sample(0,(j+1)/14.)
  rod(leg,p,q+(q-p)*.065,7-j*.24,ink,17-j*.64)
 box(leg,Vector3(51,-16,0),Vector3(31,7,30),dark)
 cyl(leg,Vector3(122,-144,0),8,6,grey)
 cyl(leg,Vector3(122,-148,0),9,3,ink)
 var fx=part("Fix"+k,4,Vector3.ZERO,x*90)
 fx.rotation.y=-a
 for j in [-1,1]:
  for t in [-1,1]:
   var d=node(fx,"DeckBolt",Vector3(48+7*t,23,j*12))
   d.set_meta("split",Vector3(0,99,0))
   bolt(d,Vector3.ZERO)
  var d=node(fx,"FootBolt",Vector3(49,-19,j*10))
  d.set_meta("split",Vector3(0,-155,0))
  bolt(d,Vector3.ZERO,2.5,true)
  for t in [-1,1]:
   var z=(j+1)+(t+1)/2
   var pin=node(fx,"Pin"+str(int(z)),Vector3(225+9*t,9,9*j))
   pin.set_meta("split",Vector3(0,-60,0))
   bolt(pin,Vector3.ZERO,2.5,true)
   cyl(n,pin.position+U*1.2,2.4,.5,alu,12)
 var esc=part("ESC"+k,12,x*135-U*13,x*116-U*73)
 esc.rotation.y=-a
 box(esc,Vector3.ZERO,Vector3(54,2,23),pcb)
 for j in 6:
  var pad=node(esc,"FET"+str(j),Vector3(1+9*int(j/2),2,5*(j%2*2-1)))
  box(pad,Vector3.ZERO,Vector3(7,2,7.6),ink)
  for side in [-1,1]:
   for t in 4:box(pad,Vector3(side*3.8,-.5,1.6*t-2.4),Vector3(1.2,1,.9),silver)
 box(esc,Vector3(-13,2,0),Vector3(10,2,10),dark,PI/4)
 for j in 6:
  box(esc,Vector3(-8-j*2.6,1.5,-9),Vector3(1.4,1,2),gold)
 for s in [-1,1]:
  cyl(esc,Vector3(-21,4,s*5),3,6,grey)
  cyl(esc,Vector3(-21,7,s*5),2.8,.3,silver)
  cable(esc,[Vector3(-26,0,s*6),Vector3(-42,-4,s*7),Vector3(-64,0,s*8),Vector3(-82,3,s*7)],1.65,red if s==1 else dark)
  box(esc,Vector3(22*s,-2,0),Vector3(3,2,25),ink)
 for j in 3:
  var w=node(esc,"Phase"+str(j),Vector3.ZERO)
  var z=(j-1)*6
  cable(w,[Vector3(25,1,z),Vector3(43,5,z),Vector3(56,10,z),Vector3(59,38,z),Vector3(84,37,z)],1.65,[dark,red,blue][j])
  rod(w,Vector3(38,4,z),Vector3(46,6,z),2.3,gold)
 var m=part("Motor"+k,11,x*225+U*20,x*90+U*60)
 m.rotation.y=-a
 motor(m)
 var prop=part("Prop"+k,10,x*225+U*47,x*90+U*157)
 var sign=1 if i%2==0 else -1
 prop.rotation.y=-a+.6
 cyl(prop,Vector3.ZERO,10,7,ink,48)
 cyl(prop,U*4,8,1,silver,40)
 cyl(prop,U*6,6,4,grey,6)
 cyl(prop,U*9,3.4,3,alu,32,.8)
 ring(prop,U*4.6,7,.4,gold)
 for s in [0,1]:
  var b=node(prop,"Foil"+str(s),Vector3.ZERO)
  b.rotation.y=s*PI
  for j in 3:
   var key=str(sign,"_",j)
   if not blade.has(key):blade[key]=blade_mesh(sign,[0.,.86,.91][j],[.86,.91,1.][j])
   mesh(b,Vector3.ZERO,blade[key],[0x273447,orange,ivory][j])
  print_top(b,"10 × 4.5",Vector3(48,2.69,0),3.6,ivory).rotation.x+=sign*.35
func motor(n):
 cyl(n,U*1,14,2,alu,48)
 cyl(n,U*3,12,3,ink,48)
 var stat=node(n,"Stator",U*11)
 cyl(stat,Vector3.ZERO,7,10,grey,40)
 for j in 12:
  var slot=node(stat,"Coil"+str(j),Vector3.ZERO)
  slot.rotation.y=j*TAU/12
  box(slot,Vector3(8,0,0),Vector3(6,10,2.6),alu)
  for t in 5:
   var loop=ring(slot,Vector3(6+t*1.1,0,0),2.15,.42,copper)
   loop.rotation.z=PI/2
   loop.scale.x=2.38
  box(slot,Vector3(11,0,0),Vector3(.6,11,4.9),grey)
 var cap=node(n,"Bell",U*19)
 cyl(cap,Vector3.ZERO,14,3,silver,56,.94)
 cyl(cap,U*1.8,8,1.2,alu,40)
 ring(cap,-U*2,13.6,.68,red)
 ring(cap,-U*12,13.65,.57,silver)
 for j in 14:
  var t=j*TAU/14
  var co=Vector3(cos(t),0,sin(t))
  box(cap,co*12.3-U*7,Vector3(1.25,10,5.1),dark if j%2 else alu,-t)
  box(cap,co*13.7-U*7,Vector3(.65,10,6.2),silver,-t)
  if j%2==0:box(cap,co*10.1+U*1.54,Vector3(4,.25,2.6),ink,.32-t)
 cyl(cap,U*3,5,2,grey)
 cyl(cap,U*5,3,9,silver)
 var shaft=node(n,"Shaft",U*12)
 cyl(shaft,Vector3.ZERO,1.5,26,alu)
 for j in [5,17]:
  var bearing=node(n,"Bearing"+str(j),U*j)
  ring(bearing,Vector3.ZERO,3.1,1.35,silver)
  ring(bearing,U*.9,3.1,.5,ink)
 ring(n,U*1.5,2,.4,gold).name="Clip"
func foil(t,u,side,sg):
 var r=7+120*t
 var chord=(10+17*sin(pow(t,.67)*2.69))*sqrt(clampf((1.003-t)*9,0,1))
 var thick=.7*(.2969*sqrt(u)-.126*u-.3516*u*u+.2843*u*u*u-.1036*pow(u,4))
 var h=(side*thick+.12*u*(1-u))*chord
 var z=(u-.5)*chord
 var a=atan(114.3/(TAU*maxf(r,28)))
 return Vector3(r,h*cos(a)-z*sin(a),sg*(z*cos(a)+h*sin(a)+4*pow(t,4)))
func blade_mesh(sg,lo,hi):
 var st=SurfaceTool.new()
 st.begin(Mesh.PRIMITIVE_TRIANGLES)
 var count=ceili((hi-lo)*54)
 for i in count:
  var t=lerpf(lo,hi,float(i)/count)
  var end=lerpf(lo,hi,float(i+1)/count)
  for j in 22:
   var u=(1-cos(PI*j/22))*.5
   var v=(1-cos(PI*(j+1)/22))*.5
   for side in [-1,1]:
    var p=[foil(t,u,side,sg),foil(t,v,side,sg),foil(end,v,side,sg),foil(end,u,side,sg)]
    for idx in ([0,2,1,0,3,2] if side*sg>0 else [0,1,2,0,2,3]):st.add_vertex(p[idx])
 st.generate_normals()
 st.index()
 return st.commit()



