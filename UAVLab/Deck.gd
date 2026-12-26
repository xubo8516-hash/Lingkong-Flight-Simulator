extends RefCounted
# Outline and slots in millimetres, built from the F450FBT/FBB plan views.
# Scan adjacent horizontal slabs so openings remain open from either side.
var loops=[]
var st=SurfaceTool.new()
var svg=""
var golden="#e5bb70"
func hole(x,z,w,h,r):
 var contour=[]
 for i in 4:
  for j in 7:
   var a=(i+j/6.)*PI/2.
   contour.append(Vector2(x+[1,-1,-1,1][i]*(w/2.-r)+r*cos(a),z+[1,1,-1,-1][i]*(h/2.-r)+r*sin(a)))
 loops.append(contour)
func vertex(p,y):
 st.set_uv((p+Vector2(100,70))/Vector2(200,140))
 st.add_vertex(Vector3(p.x,y,p.y))
func trace(x,z,u,v,c,w):
 svg+='<path stroke="%s" stroke-width="%s" d="M%s %s L%s %s"/>'%[c,w,x,z,u,v]
func band(x,z,r,w,c):
 svg+='<circle cx="%s" cy="%s" r="%s" stroke="%s" stroke-width="%s" fill="none"/>'%[x,z,r,c,w]
func build(lower):
 var shape=[[-50,-34],[-34,-50],[-28,-51],[-14,-48],[14,-48],[28,-51],[34,-50],[50,-34],[51,-30],[48,-12],[48,12],[51,30],[50,34],[34,50],[28,51],[14,48],[-14,48],[-28,51],[-34,50],[-50,34],[-51,30],[-48,12],[-48,-12],[-51,-30]]
 if lower:shape=[[-92,-21],[-88,-25],[-60,-25],[-34,-51],[-30,-52],[30,-52],[34,-51],[60,-25],[88,-25],[92,-21],[92,21],[88,25],[60,25],[34,51],[30,52],[-30,52],[-34,51],[-60,25],[-88,25],[-92,21]]
 var outer=[]
 for v in shape:outer.append(Vector2(v[0],v[1]))
 loops.append(outer)
 svg='<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="840" viewBox="-100 -70 200 140"><rect x="-100" y="-70" width="200" height="140" fill="#212329"/>'
 for s in [-1,1]:
  if lower:
   hole(0,41*s,34,10,2.8)
   hole(39*s,0,12,32,3)
   for t in [-1,1]:hole(72*s,t*16,29,3.5,1.6)
  else:
   hole(0,22*s,28,17,4)
   hole(23*s,0,8,24,3)
   hole(38*s,0,5,25,2)
  for t in [-1,1]:
   for i in 2:
    var x=s*[42,30][i]
    var z=t*[30,42][i]
    band(x,z,2.48,1.3,golden)
    hole(x,z,3.1,3.1,1.55)
    if lower:
     var u=x*.75
     var v=z*.75
     svg+='<rect x="%s" y="%s" width="6" height="6" rx=".8" transform="rotate(45 %s %s)" fill="#dcb269"/>'%[u-3,v-3,u,v]
     trace(u-1.1,v,u+1.1,v,"#fff9d8",.55)
     if i:trace(u,v-1.1,u,v+1.1,"#fff9d8",.55)
    else:
     band(x*.64,z*.64,2.1,.85,golden)
     hole(x*.64,z*.64,2.7,2.7,1.35)
   if lower:hole(s*37,t*36,7.5,7.5,1.)
   for i in 4:
    var y=t*(11+i*.85)
    trace(s*4,y,s*14,y,"#454744",.38)
    trace(s*14,y,s*21,y+7*t,"#454744",.38)
    band(s*21,y+7*t,.39,.22,golden)
 if lower:
  for t in [-1,0,1]:hole(0,7*t,24 if t else 35,2.8,1)
 for contour in loops:
  for j in contour.size():
   var a=contour[j]
   var b=contour[(j+1)%contour.size()]
   trace(a.x,a.y,b.x,b.y,golden if contour==outer else "#a59265",1.9 if contour==outer else .68)
 svg+="</svg>"
 var tex=Image.new()
 tex.load_svg_from_string(svg)
 tex.generate_mipmaps()
 var m=StandardMaterial3D.new()
 m.albedo_texture=ImageTexture.create_from_image(tex)
 m.roughness=.41
 m.metallic=.23
 m.cull_mode=BaseMaterial3D.CULL_DISABLED
 return extrude(m)
func extrude(m):
 st.begin(Mesh.PRIMITIVE_TRIANGLES)
 var levels=[]
 var edges=[]
 for loop in loops:
  for i in loop.size():
   var a=loop[i]
   var b=loop[(i+1)%loop.size()]
   levels.append(a.y)
   edges.append([a,b])
   for p in [[a,1],[b,1],[a,-1],[a,-1],[b,1],[b,-1]]:vertex(p[0],p[1])
 levels.sort()
 for i in range(1,levels.size()):
  var lo=levels[i-1]
  var hi=levels[i]
  if hi-lo<.0001:continue
  var y=(lo+hi)*.5
  var cuts=[]
  for e in edges:
   var a=e[0]
   var b=e[1]
   if (a.y>y)==(b.y>y):continue
   var slope=(b.x-a.x)/(b.y-a.y)
   cuts.append([a.x+slope*(y-a.y),Vector2(a.x+slope*(lo-a.y),lo),Vector2(a.x+slope*(hi-a.y),hi)])
  cuts.sort_custom(func(a,b):return a[0]<b[0])
  for j in range(1,cuts.size(),2):
   var a=cuts[j-1]
   var b=cuts[j]
   for p in [a[1],b[1],a[2],b[1],b[2],a[2]]:vertex(p,1)
   for p in [a[1],a[2],b[1],b[1],a[2],b[2]]:vertex(p,-1)
 st.generate_normals()
 var obj=MeshInstance3D.new()
 obj.mesh=st.commit()
 obj.material_override=m
 return obj
