extends RefCounted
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
func assemble():
 body.name="FlameWheelF450"
 root_mm.name="Components"
 body.add_child(root_mm)
 root_mm.scale=Vector3.ONE*.001
 frame()
 avionics()
 for i in 4:arm(i)
 kit()
 return body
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
  if c in [red,ivory,ink,dark,alu,silver,copper]:
   var grain=FastNoiseLite.new()
   grain.frequency=.18
   grain.seed=c%600
   var tex=NoiseTexture2D.new()
   tex.width=128
   tex.height=128
   tex.seamless=true
   tex.noise=grain
   tex.as_normal_map=true
   tex.bump_strength=.6
   m.normal_enabled=true
   m.normal_texture=tex
   m.normal_scale=.22 if c in [red,ivory,ink,dark] else .12
   m.uv1_triplanar=true
   m.uv1_world_triplanar=true
   m.uv1_scale=Vector3(36,36,36) if c not in [alu,silver,copper] else Vector3(8,240,8)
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
  var segments=9 if r>=1.76 else 4
  for j in range(1,segments+1):
   var b=curve.sample(i,float(j)/segments)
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
  if k==1:n.rotation.y=PDB_YAW
  n.add_child(preload("res://UAVLab/Deck.gd").new().build(k==1))
  print_top(n,"F450   /   PDB" if k else "F450",Vector3(0,1.15,31 if k else 39),4,ivory)
  print_top(n,"FLAME WHEEL",Vector3(0,1.15,-30 if k else -39),2.8,gold)
 var b=part("LiPo",13,Vector3(0,-32,0),Vector3(0,-130,0))
 for j in 3:
  var cell=node(b,"Cell"+str(j),Vector3(0,(j-1)*10,0))
  box(cell,Vector3.ZERO,Vector3(47,9.6,112),grey)
  for s in [-1,1]:box(cell,Vector3(0,0,s*55),Vector3(44,8,3),alu)
 for s in [-1,1]:
  box(b,Vector3(0,0,33*s),Vector3(50,34,12),dark)
  box(b,Vector3(0,17.1,33*s),Vector3(34,.3,3),orange)
  box(b,Vector3(0,19.1,33*s),Vector3(35,3.8,5.2),dark)
  for x in [-1,1]:
   box(b,Vector3(23.65*x,12,33*s),Vector3(1.65,18,10),dark)
   box(b,Vector3(20*x,-17.35,33*s),Vector3(5.5,.86,9.6),grey)
 battery_lead(b,true)
 battery_lead(b,false)
 box(b,Vector3(0,15.4,0),Vector3(45,1,46),0x3151c7)
 print_top(b,"3S\n2200",Vector3(0,16.2,0),8,ivory)
 box(b,Vector3(0,-15.23,0),Vector3(44,.83,49),0x204cb3)
 var decal=print_top(b,"▲   FRONT\n3S  LiPo\n2200 mAh",Vector3(0,-15.74,0),5.4,ivory)
 decal.rotation=Vector3(PI/2,PI,0)
 for side in [-1,1]:
  var polarity=print_top(b,"+" if side>0 else "−",Vector3(side*7,-15.1,48),5,red if side>0 else ivory)
  polarity.rotation=Vector3(PI/2,PI,0)
func avionics():
 var f=part("Controller",5,U*39,U*150)
 for s in [-1,1]:
  for t in [-1,1]:
   cyl(f,Vector3(15*s,-11,t*24),4.2,9,grey)
   ring(f,Vector3(15*s,-14,t*24),4.1,.7,alu)
 controller(f)
 for j in 4:
  var n=node(f,"IMU"+str(j),Vector3(10*(j%2*2-1),0,10*(int(j/2)*2-1)))
  box(n,Vector3.ZERO,Vector3(17,2,17),pcb)
  box(n,U*2,Vector3(10,2,10),alu if j==3 else dark)
  for side in [-1,1]:
   for x in 6:box(n,Vector3(x*1.6-4,1.2,side*5.7),Vector3(.8,.55,2),gold)
 var gps=part("GNSS",6,Vector3(28,109,-34),Vector3(64,161,-50))
 cyl(gps,-U*45,2.25,81,ink)
 cyl(gps,-U*82,8,6,grey)
 cyl(gps,Vector3.ZERO,23,11,dark,56)
 cyl(gps,U*6,23,3,grey,56,.91)
 ring(gps,U*7.4,18,.62,silver)
 print_top(gps,"▲\nGNSS",U*7.7,6.5,ivory)
 cable(gps,[Vector3(-4,-4,0),Vector3(-4,-73,0),Vector3(-9,-80,10),Vector3(-18,-63,4)],1.3,dark)
 var rx=part("Radio",7,Vector3(-43,32,-12),Vector3(-109,102,0))
 box(rx,Vector3.ZERO,Vector3(20,14,45),ink)
 box(rx,U*7,Vector3(19,.5,33),orange)
 print_top(rx,"RX  8",U*7.5,5,dark)
 for i in 3:
  box(rx,Vector3((i-1)*1.25,1.7,21.9),Vector3(.67,3,.8),gold)
 box(rx,Vector3(0,0,21.88),Vector3(6,2,3),dark)
 for i in 2:cable(rx,[Vector3(0,0,-20),Vector3(-9,0,-33),Vector3(-78+i*55,15,-51-i*50)],.86,grey)
 var buzz=part("Piezo",8,Vector3(48,31,14),Vector3(120,70,50))
 cyl(buzz,Vector3.ZERO,8,14,dark)
 cyl(buzz,U*7.1,3,.4,grey)
 ring(buzz,U*7.5,6,.55,alu)
 var key=part("Switch",9,Vector3(-40,31,31),Vector3(-83,59,80))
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
  rod(n,Vector3(39,18,15*j),Vector3(211,18,9*j),5,c,4.8)
  for h in 7:
   var t=58+h*20
   cyl(n,Vector3(t,18,j*(14-h*.7)),2.5,4.6,c)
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
   var d=node(fx,"DeckBolt",Vector3(50.91,23,j*8.49))
   if t==1:d.position=Vector3(32.58,23,j*5.42)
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
  # Each ESC has its own pair of solder joints. Mirror routing on opposite arms.
  var pad_pos=root_mm.get_node("Deck1").transform*Vector3(-sign(x.z)*(22.5 if s>0 else 31.5),1.45,sign(x.x)*(31.5 if s>0 else 22.5))
  var solder=esc.transform.affine_inverse()*pad_pos
  var side=sign(solder.z)
  cable(esc,[Vector3(-26,0,side*6),Vector3(-44,-3,side*7),Vector3(-66,5,side*6),solder+Vector3(6,2,0),solder+Vector3(2,1,0)],1.55,red if s==1 else dark)
  rod(esc,solder+Vector3(3,1,0),solder,.97,copper)
  cyl(esc,solder,2.4,1.6,silver,20,.66).name="ESCPlus" if s>0 else "ESCMinus"
  box(esc,Vector3(22*s,-2,0),Vector3(3,2,25),ink)
 for j in 3:
  var w=node(esc,"Phase"+str(j),Vector3.ZERO)
  var z=(j-1)*6
  cable(w,[Vector3(25,1,z),Vector3(43,5,z),Vector3(56,10,z),Vector3(59,38,z),Vector3(84,37,z)],1.65,[dark,red,blue][j])
  rod(w,Vector3(38,4,z),Vector3(46,6,z),2.3,gold)
 var sleeve=node(esc,"Cover")
 rounded(sleeve,-U*3.1,Vector3(51,3,24),3,ivory)
 var label=rounded(sleeve,-U*4.7,Vector3(37,.75,21),1.5,dark)
 var tag=print_top(sleeve,"30 A    /    PWM",Vector3(0,-5.2,0),3.7,red)
 tag.rotation.x=PI/2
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
 cyl(n,U*1,14,2,red,48)
 cyl(n,U*3,12,3,ink,48)
 var stat=node(n,"Stator",U*11)
 cyl(stat,Vector3.ZERO,7,10,grey,40)
 for j in 12:
  var slot=node(stat,"Coil"+str(j),Vector3.ZERO)
  slot.rotation.y=j*TAU/12
  box(slot,Vector3(8,0,0),Vector3(6,10,2.6),alu)
  for t in 5:
   var loop=ring(slot,Vector3(6+t*1.1,0,0),2.15,.52,copper)
   loop.rotation.z=PI/2
   loop.scale.x=2.38
  for lam in 10:box(slot,Vector3(11,lam-4.5,0),Vector3(.67,.95,4.6),grey if lam%2 else alu)
 var cap=node(n,"Bell",U*19)
 # Open spoke crown with real gaps into the copper slots.
 cyl(cap,Vector3.ZERO,6.4,3,red,48)
 ring(cap,Vector3.ZERO,13.1,.91,red).scale.y=1.55
 ring(cap,U*1.2,6.4,.53,alu)
 for j in 7:
  var a=j*TAU/7
  rod(cap,Vector3(cos(a)*5,.2,sin(a)*5),Vector3(cos(a+.3)*13,.2,sin(a+.3)*13),3.6,red,2.4)
 ring(cap,-U*2,13.6,.68,red)
 ring(cap,-U*12,13.65,.57,red)
 for i in 8:ring(cap,U*(-2.6-i*.44),13.96,.115,0x454956)
 for i in 8:ring(cap,U*(4.5+i*.6),3.05,.18,silver)
 for k in 4:
  var tag=node(cap,"Mark")
  tag.rotation.y=PI/2*k
  var stamp=print_top(tag,"2212",Vector3(0,-8,14.68),2.15,ivory)
  stamp.rotation=Vector3.ZERO
 for j in 14:
  var t=j*TAU/14
  var co=Vector3(cos(t),0,sin(t))
  box(cap,co*12.3-U*7,Vector3(1.25,10,5.1),dark if j%2 else alu,-t)
  box(cap,co*13.7-U*7,Vector3(.65,10,6.23),ink,-t)
  if j%2==0:cyl(cap,co*13.25+U*.72,.5,1.3,grey,10)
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




func rounded(p,pos,d,r,c):
 var key=str(d,"_",r)
 if not shapes.has(key):
  var st=SurfaceTool.new()
  st.begin(Mesh.PRIMITIVE_TRIANGLES)
  var bevel=minf(.9,d.y*.18)
  var profile=[]
  for x in 4:
   var pts=[]
   for j in 4:
    for i in 7:
     var a=(j+i/6.)*PI/2
     var radius=r-(bevel if x in [0,3] else 0.)
     pts.append(Vector3([1,-1,-1,1][j]*(d.x*.5-r)+radius*cos(a),[-d.y*.5,-d.y*.5+bevel,d.y*.5-bevel,d.y*.5][x],[1,1,-1,-1][j]*(d.z*.5-r)+radius*sin(a)))
   profile.append(pts)
  for j in 28:
   var k=(j+1)%28
   for i in 3:
    var a=profile[i]
    var b=profile[i+1]
    for q in [a[j],a[k],b[j],a[k],b[k],b[j]]:st.add_vertex(q)
   for q in [-U*d.y*.5,profile[0][k],profile[0][j],U*d.y*.5,profile[3][j],profile[3][k]]:st.add_vertex(q)
  st.generate_normals()
  shapes[key]=st.commit()
 return mesh(p,pos,shapes[key],c)
const RIM=3.45
func lid(fc,w,length,v,top):
 var profile=preload("res://UAVLab/Deck.gd").new()
 profile.hole(0,0,w+.2,length+.2,3.8)
 for row in PORTS[v]:
  profile.hole(row[0],row[1],row[2]*1.25+2.45,5.46,.42)
 var plate=profile.extrude(mat(0x191e27))
 fc.add_child(plate)
 plate.name="TopShell"
 plate.position.y=top-1.86
 plate.scale.y=1.86
func socket(p,pins,df=false):
 var w=pins*1.25+2
 var shell=0xe6e3d7 if df else ivory
 box(p,Vector3.ZERO,Vector3(w,4,5),shell)
 box(p,U*2,Vector3(w-1,.2,3.5),dark)
 for s in [-1,1]:
  box(p,Vector3(s*(w-.6)/2,2.6,0),Vector3(.6,1.7,5),shell)
  box(p,Vector3(0,2.6,s*2.2),Vector3(w,1.7,.65),shell)
  box(p,Vector3(s*w*.51,1,0),Vector3(.7,.6,3),silver)
 box(p,Vector3(0,2.8,1.7),Vector3(w*(.35 if df else .55),1.1,1),grey)
 box(p,Vector3(-w*.5+1,3.441,-2.2),Vector3(1.6,.026,.65),red)
 for j in pins:box(p,Vector3((j-(pins-1)*.5)*1.25,2.7,0),Vector3(.45,1.13,.79),gold)
const PORTS=[
 [[13,-35,6],[14,-4,6],[-14,-4,6],[-14,-27,4],[14,4,6],[-5,12,2],[0,4,3],[-14,-12,4],[-14,-35,3],[14,-27,7],[0,-12,3],[6,12,3],[-14,4,6],[14,-12,4]],
 [[-15,21,6],[14,-35,6],[1,-26,10],[-14,-35,4],[1,-35,6],[-14,30,6],[14,-26,6],[14,-17,4],[-14,-17,4],[-14,-26,4]],
 [[-12,0,6],[12,0,6],[-9,0,10],[0,0,4],[0,0,6],[13,0,4],[4,0,4],[0,0,6],[0,0,3],[0,0,10],[0,0,3]]]
const PRINTS=[["POWER","TELEM1","GPS","I2C","TELEM2","BUZZ","SW","CAN","ADC","SPI","ADC","DSM","SER4/5","USB"],["PWR1","T1","GPS","I2C","T2","PWR2","U4","CAN1","CAN2","SBUS"],["POWER","TELEM1","GPS1","I2C","TELEM2","CAN1","CAN2","GPS2","DSM","DEBUG","RSSI"]]
const HEIGHT=[16.,16.,17.5]
func mini_jack(i):
 var x=PORTS[2][i][0]
 if i in [3,7,8,9,10]:
  var side=1. if i in [8,10] else -1.
  return Transform3D(Basis(Vector3.FORWARD,side*PI/2),Vector3(side*19.5,[-2.65,2.65,2.65,-2.65,-2.65][[3,7,8,9,10].find(i)],-11 if i in [8,9] else 2))
 return Transform3D(Basis(Vector3.RIGHT,-PI/2),Vector3(x,2.85 if i in [0,1,4] else -2.85,-27.15))
func mini_case(fc):
 var shell=0x20242b
 for side in [-1,1]:
  rounded(fc,U*(8.*side),Vector3(39,1.5,54.3),1.8,shell)
  var piece=preload("res://UAVLab/Deck.gd").new()
  piece.hole(0,0,14.5,41.3,.8)
  for i in ([3,7,9] if side<0 else [8,10]):
   var pos=mini_jack(i).origin
   piece.hole(-side*pos.y,pos.z+2.55,5.2,PORTS[2][i][2]*1.25+2.35,.3)
  var wall=piece.extrude(mat(shell))
  fc.add_child(wall)
  wall.rotation.z=-side*PI/2
  wall.position=Vector3(18.55*side,0,-2.55)
  wall.scale.y=.95
 var face=preload("res://UAVLab/Deck.gd").new()
 face.hole(0,0,38.8,14.6,.86)
 for i in [0,1,2,4,5,6]:
  var pt=mini_jack(i).origin
  face.hole(pt.x,pt.y,PORTS[2][i][2]*1.25+2.25,5.23,.28)
 var nose=face.extrude(mat(shell))
 fc.add_child(nose)
 nose.rotation.x=-PI/2
 nose.scale.y=1.9
 nose.position.z=-25.25
 for i in PORTS[2].size():
  var jack=node(fc,"Port"+str(i))
  jack.transform=mini_jack(i).translated_local(-U*RIM)
  socket(jack,PORTS[2][i][2])
  if i not in [3,7,8,9,10]:
   var p=mini_jack(i).origin
   rounded(fc,Vector3(p.x,8.81,-24 if p.y>0 else -20),Vector3(10.7 if i!=2 else 15,.16,3.2),.55,ivory)
   print_top(fc,PRINTS[2][i],Vector3(p.x,8.93,-24 if p.y>0 else -20),1.83,dark,PI)
 for s in [-1,1]:
  rod(fc,Vector3(0,8.93,-14),Vector3(1.8*s,8.93,-10),.75,ivory,.7)
  for k in 3:cyl(fc,Vector3(s*(6+k*2),8.82,6),.48,.22,[grey,0x42bc86,red][k])
 print_top(fc,"pixhawk 6C",Vector3(0,8.92,-4),4.65,ivory)
 print_top(fc,"mini",Vector3(8,8.92,1),2.9,ivory)
 print_top(fc,"I/O                            FMU",Vector3(0,8.9,3.8),1.67,silver)
 print_top(fc,"AUX                     MAIN",Vector3(0,8.88,15),1.83,ivory)
 print_top(fc,"AUX5        AUX6        RC IN",Vector3(0,8.88,23.5),1.68,ivory)
 var block=node(fc,"PWM_Bay",Vector3(0,1.9,27.15))
 box(block,Vector3(0,-2,-6.3),Vector3(39,14.4,1.65),dark)
 for k in [-1,1]:box(block,Vector3(17.68*k,-1.9,-4.4),Vector3(3.6,14.6,8.8),shell)
 for y in [4.78,-4.55,-8.65]:box(block,Vector3(0,y,-2.7),Vector3(32,1.15,5.4),shell)
 for k in 12:
  var x=(k-5.5)*2.54
  var ch=4-k if k<4 else 12-k
  print_top(fc,str(ch),Vector3(x,8.92,18.4),1.7,ivory)
  for r in 3:box(block,Vector3(x,(1-r)*2.54,-3.64),Vector3(.64,.64,4.52),gold).name="Pin_%d_%d"%[k,r]
 for group in [-1,0,1]:
  if group<1:box(block,Vector3((group+.5)*10,-6.6,-2.7),Vector3(1.6,3.7,5.35),shell)
  for k in 3:box(block,Vector3(group*10+(k-1)*2.54,-6.57,-3.65),Vector3(.64,.64,4.55),gold)
 for i in 3:
  var label=print_top(block,["S","+","-"][i],Vector3(-17.6,2.54-i*2.54,.1),1.8,ivory)
  label.rotation=Vector3.ZERO
func controller(f):
 for v in 3:
  var fc=node(f,"Board"+str(v))
  fc.visible=v==0
  if v==2:
   mini_case(fc)
   continue
  var w=[50.,44.,39.][v]
  var length=[81.,85.,84.8][v]
  var h=HEIGHT[v]
  var top=h*.5
  var recess=0. if v==2 else 7.
  rounded(fc,Vector3(0,-1.92,-recess*.5),Vector3(w,h-3.84,length-recess),4,0x282931)
  lid(fc,w,length,v,top)
  rounded(fc,Vector3(0,top-3.83,-recess*.5),Vector3(w+.14,.29,length-recess+.14),4,grey)
  if v==1:
   var cap=Vector3(0,top+4,2)
   rounded(fc,cap,Vector3(41,10,34),4,silver)
   rounded(fc,cap-U*2,Vector3(41.5,1.4,34.5),4,grey)
   for s in [-1,1]:
    for t in [-1,1]:bolt(fc,cap+Vector3(17*s,5,14*t),1.6)
   print_top(fc,"V5+",cap+U*5.1,7,ink)
   print_top(fc,"CUAV    /    FRONT",cap+Vector3(0,5.1,-9),2.5,grey)
  else:
   var z=26 if v==0 else -19
   for j in [-1,1]:
    bolt(fc,Vector3(j*17,top,z),1.4)
    for i in 3:cyl(fc,Vector3(j*16,top+.2,z-3+i*3 if v else z-5-i*2.5),.76,.4,[red,gold,0x39e198][i])
    rod(fc,Vector3(0,top+.32,-36),Vector3(j*2.5,top+.32,-30),1.,ivory,.95)
   print_top(fc,"PIXHAWK" if v==0 else "pixhawk 6C",Vector3(0,top+.12,z),4.5,ivory)
   print_top(fc,"2.4.8" if v==0 else "HOLYBRO",Vector3(0,top+.12,z+6),2.8,gold)
   if v==0:
    rounded(fc,Vector3(0,top,-20),Vector3(8,1,8),2,grey)
    cyl(fc,Vector3(0,top+1,-20),2.2,1,0x39e198)
   else:
    for t in [-1,1]:
     box(fc,Vector3(t*22,0,-22),Vector3(1,4,14),grey)
     for i in 10:box(fc,Vector3(t*22.6,0,-27+i),Vector3(.4,1.7,.5),gold)
  if v!=2:rear_bank(fc,v,top)
  for i in PORTS[v].size():
   var row=PORTS[v][i]
   var jack=node(fc,"Port"+str(i),Vector3(row[0],top-RIM,row[1]))
   socket(jack,row[2],v==0)
   print_top(jack,PRINTS[v][i],Vector3(0,RIM+.08,-3.43),1.22,ivory)
  box(fc,Vector3(0,0,-length/2),Vector3(9,4,3),silver)
  box(fc,Vector3(0,0,-length/2-1.7),Vector3(7,2,.4),dark)
const PWM_ORDER=[4,2,3,1]
func pwm_x(v,ch):
 if v==2:return 10. if ch==0 else (6.5-ch)*2.54
 if ch==0:return -7.5*2.54 if v==0 else 8*2.54
 return ((2.5 if v==0 else 8.)-ch)*2.54
func lip(v):return [40.5,42.5,27.15][v]
func rear_bank(fc,v,top):
 var face=lip(v)
 var n=node(fc,"PWM_Bay",Vector3(0,0,face))
 var cols=16 if v==0 else 17
 var w=50 if v==0 else 44.
 var shell=0x20242e
 var internal=cols*2.54+.1
 # Viewed from behind. All contacts stop 1.35 mm short of the bezel.
 box(n,Vector3(0,0,-6.65),Vector3(w-.4,11.8,1.65),0x080b10)
 for side in [-1,1]:
  box(n,Vector3(0,side*5.72,-3.46),Vector3(w-.36,2.65,6.91),shell)
  var thick=(w-internal)*.5
  box(n,Vector3(side*(internal+thick)*.5,0,-3.55),Vector3(thick,9.,7.1),shell)
  box(n,Vector3(0,side*4.44,-.15),Vector3(internal,.23,.35),grey)
  box(n,Vector3(0,-7.4,-3.5),Vector3(w-.5,1.2,7),shell)
 for k in cols:
  var x=(k-(cols-1)*.5)*2.54
  for row in 3:
   var center=Vector3(x,(1-row)*2.54,-3.65)
   box(n,center,Vector3(.64,.64,4.6),gold).name="Pin_%d_%d"%[k,row]
   box(n,center+Vector3(0,0,2.32),Vector3(.46,.46,.15),0xffdc93)
  if v==0 and k<2:continue
  var ch=(10-k if k<10 else 16-k) if v==0 else (8-k if k<8 else 16-k)
  print_top(n,str(ch) if ch>0 else "R",Vector3(x,8.18,-1.7),1.6,ivory)
 print_top(n,"RC   SB       MAIN                       AUX" if v==0 else "AUX                 MAIN         PPM",Vector3(0,8.18,-4.6),1.57,ivory)
 for i in 3:
  var label=print_top(n,["-","+","S"][i],Vector3(-22.3,2.54-i*2.54,.15),1.8,ivory)
  label.rotation=Vector3.ZERO
  label.visible=v==0
func servo_plug(wire,v,ch):
 var z=lip(v)
 var center=Vector3(pwm_x(v,ch),40.9 if v==2 else 39.,z)
 if v==2 and ch==0:center.y=39.+1.9-6.57
 var plug_body=node(wire,"ServoPlug",center)
 if v==2 and ch==0:plug_body.rotation.z=PI*.5
 # Three keyed cavities, ground / servo supply / signal.
 for y in [-3.64,-1.27,1.27,3.64]:
  box(plug_body,Vector3(0,y,.6),Vector3(2.43,.36,11.),dark)
 for x in [-1,1]:box(plug_body,Vector3(x*1.04,0,.6),Vector3(.31,7.45,11.),dark)
 for i in 3:
  var y=(1-i)*2.54
  box(plug_body,Vector3(0,y,3.35),Vector3(1.9,2.35,5.45),ink)
  # All three contacts populated for the teaching ESC.
  for x in [-1,1]:box(plug_body,Vector3(x*.55,y,-2),Vector3(.22,1.27,5.9),gold)
  box(plug_body,Vector3(0,y,6.13),Vector3(1.55,1.55,.4),grey)
  box(plug_body,Vector3(0,y,6.34),Vector3(1.1,1.1,.2),dark)
 box(plug_body,Vector3(0,3.95,3.2),Vector3(1.9,.22,4.7),orange if ch else blue)
 print_top(plug_body,str(ch) if ch else "R",Vector3(0,4.09,3.1),1.9,ink)
 return center+Vector3(0,0,6.4)
func pwm_harness(wire,v,j,reverse):
 var ch=PWM_ORDER[j-5]
 var angle=PI*(.25+(j-5)*.5)
 var axis=Vector3(cos(angle),0,sin(angle))
 var end=servo_plug(wire,v,ch)
 if reverse:wire.get_node("ServoPlug").rotation.z=PI
 for i in 3:
  var start=axis*109+Vector3(-axis.z,0,axis.x)*(i-1.)*1.6-U*11.8
  var plug_exit=end+U*((i-1 if v==2 else 1-i)*2.54)*(-1 if reverse else 1)
  var x=sign(axis.x)*(54.+j-5+i*1.65)
  var height=plug_exit.y+(5. if ch in [2,4] else -5.)
  var lane=76.+[8.,-6.,4.,-10.][ch-1]
  var path=[start,start-axis*8,Vector3(x,-14,axis.z*83),Vector3(x,5,46),Vector3(x*.92,height-7,lane),Vector3(x*.42,height,lane+1.8),Vector3(end.x+(2. if ch in [1,4] else -2.),height,lane-4),plug_exit+Vector3(0,0,6),plug_exit]
  var c=[0x141922,0xe33137,0xff9b1b][i]
  cable(wire,path,.66,c)
  var contact=cyl(wire,start,1.03,.82,silver)
  contact.name=["GND","Vplus","Signal"][i]
  var insulation=rod(wire,plug_exit,plug_exit+Vector3(0,0,2.8),.705,c)
  insulation.name="Core"+str(i)
func kit():
 var tx=part("Transmitter",7,Vector3(-339,5,166),Vector3(-40,0,0))
 rounded(tx,Vector3.ZERO,Vector3(160,34,114),14,ink)
 for k in [-1,1]:
  box(tx,Vector3(k*73,-6,18),Vector3(28,41,102),dark,-k*.08)
  var c=Vector3(43*k,18,-9)
  cyl(tx,c,26,4,alu)
  cyl(tx,c+U*3,23,3,dark)
  ring(tx,c+U*5,22,.8,orange)
  for j in 12:
   var a=j*PI/6
   box(tx,c+Vector3(19*cos(a),5,19*sin(a)),Vector3(3,1,1),silver,-a)
  box(tx,c+U*5,Vector3(28,2,3),grey)
  cyl(tx,c+U*6,8,6,grey,36,.65)
  cyl(tx,c+U*14,2,22,silver)
  for j in 5:ring(tx,c+U*(22+2*j),4,.48,alu)
  for j in 4:cyl(tx,Vector3(k*(44+j*7),18,29),2.5,3,silver)
  for j in 6:box(tx,Vector3(k*77,12,3+j*8),Vector3(14,4,3),grey)
  cyl(tx,c+U*26,4,11,red)
  for j in 2:rod(tx,Vector3(k*(37+j*16),17,-47),Vector3(k*(37+j*16),34,-58),1.6,silver)
 box(tx,Vector3(0,18,33),Vector3(68,2,32),0x448699)
 print_top(tx,"F450   2.4G",Vector3(0,20,34),6,ivory)
 rod(tx,Vector3(0,4,-57),Vector3(0,48,-131),4,ink)
 var radio=part("Telemetry",7,Vector3(46,34,-20),Vector3(103,62,-53))
 rounded(radio,Vector3(0,-1.85,0),Vector3(22,10.3,42),3,ink)
 var cover=preload("res://UAVLab/Deck.gd").new()
 cover.hole(0,0,22,42,3)
 cover.hole(0,16,9.95,5.46,.42)
 var skin=cover.extrude(mat(ink))
 radio.add_child(skin)
 skin.position.y=5.15
 skin.scale.y=1.85
 for k in 6:box(radio,Vector3(0,7,-17+k*1.35),Vector3(18,.6,.65),grey)
 for k in 2:cyl(radio,Vector3(3*k-2,7,7),1,.8,[red,0x29cb9a][k])
 print_top(radio,"3DR\nSiK",U*7.2,5,ivory)
 rod(radio,Vector3(0,0,-20),Vector3(0,0,-29),3,gold)
 rod(radio,Vector3(0,0,-29),Vector3(0,60,-29),3,grey)
 socket(node(radio,"UART",Vector3(0,7-RIM,16)),6)
 var led=part("LED",8,Vector3(0,9,59),Vector3(0,71,97))
 box(led,Vector3.ZERO,Vector3(23,21,7),ink)
 var lens=cyl(led,Vector3(0,0,5),8,4,0x0bd8ad)
 lens.rotation.x=PI/2
 for s in [-1,1]:bolt(led,Vector3(8*s,10,0),1.)
 meter()
 for j in 9:part("Harness"+str(j),7,Vector3.ZERO,Vector3(0,28,0))
 configure(0,[])
var signature=""
func plug(n,at,pins,rot,plastic):
 var end=node(n,"Plug",at)
 end.rotation.y=rot
 var w=pins*1.25+.65
 box(end,U*1.7,Vector3(w,3.4,3.8),plastic)
 box(end,Vector3(0,2,2.3),Vector3(w*.53,1.15,1.6),plastic)
 for i in pins:
  box(end,Vector3((i-(pins-1)*.5)*1.25,3.41,0),Vector3(.87,.16,1.6),dark)
  box(end,Vector3((i-(pins-1)*.5)*1.25,1.7,-1.92),Vector3(.57,1.1,.14),gold)
 box(end,Vector3(-w*.5+.41,2,-1.97),Vector3(.65,1.8,.22),red)
func configure(v,setup,flipped=-1):
 var sig=str(v,setup,flipped)
 if signature==sig:return
 signature=sig
 var custom=setup.size()>0 and setup[0]==v
 var alt=custom and setup[1]
 var mapping=setup[3] if custom else [0,1,2,3,4,5]
 var ends=[SENSE_POS.rotated(U,PDB_YAW),Vector3(46,40.2,-4),Vector3(28,104,-34),Vector3(0,17,57),Vector3(-43,34,10)]
 for j in 4:
  var a=PI*(.25+j*.5)
  ends.append(Vector3(109*cos(a),-12,109*sin(a)))
 for j in 9:
  var wire=root_mm.get_node("Harness"+str(j))
  for c in wire.get_children():c.free()
  if j>=5:
   pwm_harness(wire,v,j,j==flipped)
   continue
  var start=ends[j]
  if j==4:
   var servo=servo_plug(wire,v,0)
   plug(wire,start,3,0.,dark)
   for i in 3:
    var at=servo+(Vector3.RIGHT*(i-1)*2.54 if v==2 else U*(2.54-i*2.54))
    cable(wire,[start+Vector3(1.25*(i-1),3,0),Vector3(-40+i,49,21),Vector3(-22,51,61),at+Vector3(0,0,9),at],.55,[dark,red,ivory][i])
   continue
  var end=Vector3.ZERO
  var pins=3 if j==4 else 2
  var rot=0.
  if j<4:
   var row=PORTS[v][j]
   end=Vector3(row[0],39.+HEIGHT[v]/2-.8,row[1])
   rot=0.
   pins=row[2]
  var direction=U
  if v==2:
   var tf=mini_jack(j)
   direction=tf.basis.y
   end=tf.origin+U*39-direction*.8
  var bp=4 if j==1 and alt else (3 if j==4 else pins)
  if j==1 and alt:
   box(wire,start+U*2,Vector3(15,4,7),pcb)
   start+=U*4
  plug(wire,end,pins,rot,0x5cc877 if v==1 and j<4 else (ivory if j<4 else dark))
  if j==2 and v==0:
   var hub=Vector3(-29,51,-31)
   rounded(wire,hub,Vector3(9,4,14),1.,ink)
   print_top(wire,"I2C",hub+U*2.1,2.5,ivory)
   for i in 4:
    var offset=Vector3(i-1.5,0,0)*1.25
    cable(wire,[start+offset,Vector3(10,85,-41+i),Vector3(-19,65,-41+i),hub+offset],[.47,.42,.42,.47][i],[red,blue,orange,dark][i])
  if v==2:wire.get_node("Plug").basis=mini_jack(j).basis
  if j<2 or j==4:plug(wire,start,bp,PDB_YAW if j==0 else 0.,ivory if j<2 else dark)
  for i in pins:
   if j==4 and i in [2,3]:continue
   var other=mapping[i] if j==1 else i
   if other<0:continue
   if j==4:other=[0,1,0,0,2][i]
   var a=start+Vector3((other-(bp-1)*.5)*1.25,3.4 if j<2 or j==4 else 0,0)
   if j==0:a=start+(a-start).rotated(U,PDB_YAW)
   var b=end+Vector3((i-(pins-1)*.5)*1.25,3.4,0).rotated(U,rot)
   var path=[a,a+U*7,Vector3(a.x*1.08,67+i*.65,a.z*.8),b+U*(13+i*.44),b]
   if j==0:path=[a,a+U*8,Vector3(-32-i,26,a.z-5),Vector3(-48-i,53,36),Vector3(-35-i,64,b.z+5),b+U*7,b]
   if j==2:path=[a,Vector3(30+i*.45,89,-36),Vector3(28,71,-40-i),Vector3(b.x,63,-35),b+U*8,b]
   if j==3:
    path=[a,Vector3(9+i,33,61),Vector3(31+i,57,47),b+U*11,b]
    if v==0:path=[a,Vector3(-27-i,23,61),Vector3(-33-i,51,23),Vector3(-29+i-1.5,53,-31),b+U*9,b]
   if j>=4:path=[a,Vector3(a.x*1.18,18+i,a.z*.86),Vector3(sign(a.x)*(42+i*2),34,59),b+Vector3(0,5,13),b]
   if v==2:
    b=end+mini_jack(j).basis*Vector3((i-(pins-1)*.5)*1.25,3.4,0)
    var lane=Vector3(b.x,61+i*.92,-49)
    if j==3:lane=Vector3(-33-i,51,25)
    if j==0:lane=Vector3(-58+i,53,-42)
    path=[a,a+U*8,lane,b+direction*12,b+direction*4,b]
    if j==0:path=[a,a+U*8,Vector3(-32-i,26,a.z-5),Vector3(-48-i,53,36),lane,b+direction*12,b+direction*4,b]
   var col=[red,dark,orange,blue,0x28bc7d,dark,ivory,grey,gold,dark][i]
   if j==0:col=[red,red,orange,blue,dark,dark][i]
   if j==1:col=preload("res://UAVLab/Loom.gd").COLORS[i]
   elif j==4:col=[red,ivory,dark][other]
   cable(wire,path,.49,col)

# Power wiring in the assembled frame, mm. Two high-current conductors are
# separate from the six-way low voltage lead at the top of the monitor.
# Local -X of the elongated lower plate is the tail (+Z). Nose = -Z.
const PDB_YAW=PI/2
const METER_POS=Vector3(-76,-4,0)
const SENSE_POS=Vector3(-76,2.1,-8)
const XT_FACE=Vector3(0,-16,116)
const BAT_GAP=18.
func xt60(parent,at,battery):
 var h=node(parent,"XT60",at)
 var d=1. if battery else -1.
 var yellow=0xffb312
 # Shoulder at the mating plane. Battery side has recessed female contacts.
 box(h,Vector3(0,0,5.6 if battery else -8.3),Vector3(15.6,8.6,9.8 if battery else 4.4),yellow)
 box(h,Vector3(0,0,d*9.8),Vector3(16,9.4,2.4),0xd8890a)
 for k in 3:box(h,Vector3(0,0,d*(6.4+k)),Vector3(15.9,9,.4),0xfca20a)
 for side in [-1,1]:
  var x=side*3.6
  var port=node(h,"Plus" if side>0 else "Minus",Vector3(x,0,0))
  rod(port,Vector3(0,0,10*d),Vector3(0,0,13*d),3.2,dark)
  if battery:
   for z in [-5.3,-2.1,.75]:
    var rim=ring(port,Vector3(0,0,z),2.64,.71,yellow)
    rim.rotation.x=PI*.5
   for k in 16:
    var a=k*TAU/16.
    var edge=Vector3(cos(a),sin(a),0)
    rod(port,edge*2.8+Vector3(0,0,-5.3),edge*2.8+Vector3(0,0,1),.68,yellow)
    rod(port,edge*1.89+Vector3(0,0,-4.6),edge*1.89+Vector3(0,0,1),.38,gold)
  else:
   rod(port,Vector3(0,0,-6),Vector3(0,0,-.35),1.48,gold)
   for k in [-1,1]:box(port,Vector3(.46*k,0,-.47),Vector3(.78,2.1,.25),gold)
 for side in [-1,1]:
  box(h,Vector3(0,4.6*side,.38 if battery else -3.14),Vector3(15.7,.85,.76 if battery else 6.28),yellow)
  box(h,Vector3(side*7.6,0,.38 if battery else -3.14),Vector3(.75,8.9,.76 if battery else 6.28),yellow)
 print_top(h,"−     +",Vector3(0,5.1,d*3.7),3.2,0x57380a)
 return h
func battery_lead(b,joined):
 var lead=node(b,"Connected" if joined else "Unplugged")
 lead.visible=joined
 var at=XT_FACE-b.position+Vector3(0,0,0 if joined else BAT_GAP)
 xt60(lead,at,true)
 for side in [-1,1]:
  var end=at+Vector3(3.6*side,0,12)
  # Both leads exit the aft end, then fold in the vertical plane for mating.
  var tail=end.z+16
  cable(lead,[Vector3(7*side,2,54),Vector3(7*side,0,70),Vector3(6*side,-6,96),Vector3(5*side,-8,tail-13),Vector3(4*side,-6,tail-3),Vector3(3.6*side,4,tail),Vector3(3.6*side,14,tail-5),end+Vector3(0,0,3),end],2.22,red if side>0 else dark)
func meter():
 var deck=root_mm.get_node("Deck1")
 var pm=part("PowerModule",14,deck.basis*METER_POS,Vector3(0,64,119))
 pm.basis=deck.basis
 rounded(pm,-U*3.55,Vector3(24,2.7,23),1.5,dark)
 rounded(pm,-U*1.6,Vector3(25,1.45,25),1.45,pcb)
 for i in 2:
  var s=1 if i==0 else -1
  var hue=red if i==0 else dark
  var pad=Vector3(-54,1.16,s*6.5)
  var tag="Plus" if i==0 else "Minus"
  box(deck,pad,Vector3(8,.32,7.6),gold).name="BAT"+tag
  print_top(deck,"+" if i==0 else "−",pad+Vector3(6,.12,0),4.5,red if i==0 else ivory)
  for side in [-1,1]:
   box(pm,Vector3(9.9*side,-.7,6.5*s),Vector3(4.5,.35,5.3),gold)
   cyl(pm,Vector3(10*side,.18,6.5*s),2.18,1.85,silver,16,.68)
   print_top(pm,"+" if i==0 else "−",Vector3(6.55*side,-.71,6.5*s),2.9,ivory)
  var lead=node(pm,"Output"+tag)
  var joint=pm.transform.affine_inverse()*(deck.transform*pad)+U*.26
  cable(lead,[Vector3(10,.7,6.5*s),Vector3(14,1.35,6.5*s),Vector3(17,-.1,6.5*s),joint+Vector3(-2,1.7,0)],1.78,hue)
  rod(lead,joint+Vector3(-2.7,2,0),joint+Vector3(1,.47,0),1.17,copper)
  cyl(lead,joint,2.86,1.6,silver,24,.64).name="Solder"
  var input=pm.transform.affine_inverse()*(XT_FACE+Vector3(3.6*s,0,-12))
  cable(pm,[Vector3(-10,.62,6.5*s),Vector3(-17,.8,6.5*s),Vector3(-23,-3,5*s),input+Vector3(2,1,0),input],2.16,hue)
 print_top(deck,"▲  FRONT",Vector3(76,1.1,0),3.6,ivory,-PDB_YAW)
 print_top(deck,"BAT",Vector3(-53,1.19,0),2.75,ivory)
 # Current shunt, sense amplifier, regulator and passives.
 box(pm,Vector3(0,.1,6.5),Vector3(9.4,1.96,4.4),silver)
 box(pm,Vector3(0,.26,6.5),Vector3(6.7,2,4.47),dark)
 print_top(pm,"R001",Vector3(0,1.31,6.5),1.86,ivory)
 box(pm,U*.28,Vector3(5.4,2.4,4.8),ink)
 for k in 4:
  for side in [-1,1]:
   box(pm,Vector3(3.1*side,.1,k-1.5),Vector3(1,.5,.54),silver)
   box(pm,Vector3(side*(5+k*1.55),-.25,2.76),Vector3(.92,1.,1.55),0xc9aa80)
 cyl(pm,Vector3(-7,.85,-1),2.8,3.45,grey)
 ring(pm,Vector3(-7,2.47,-1),2.1,.35,copper)
 cyl(pm,Vector3(7,.84,-1),2.55,3.36,dark)
 cyl(pm,Vector3(7,2.51,-1),2.27,.22,silver)
 print_top(pm,"IN   /   CURRENT   /   OUT",Vector3(0,-.78,10.65),1.62,ivory)
 box(pm,Vector3(0,.55,-8),Vector3(10.4,2.9,5.9),ink)
 socket(node(pm,"Sense",SENSE_POS-METER_POS+U*(.8-RIM)),6)
 var inlet=xt60(pm,pm.transform.affine_inverse()*XT_FACE,false)
 inlet.rotation.y=-PDB_YAW
func power_state(connected,red_done=true,black_done=true):
 root_mm.get_node("LiPo/Connected").visible=connected
 root_mm.get_node("LiPo/Unplugged").visible=not connected
 root_mm.get_node("PowerModule/OutputPlus").visible=red_done
 root_mm.get_node("PowerModule/OutputMinus").visible=black_done
