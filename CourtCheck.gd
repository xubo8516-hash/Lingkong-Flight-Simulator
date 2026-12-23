extends SceneTree
func _initialize():
 var map=load("res://Terrain.scn").instantiate()
 var rings=[]
 for n in map.find_children("*","MeshInstance3D",true,false):
  if "标线" not in str(n.name) or "圆" not in str(n.name):continue
  var xf=n.transform
  var parent=n.get_parent()
  while parent!=null:
   if parent is Node3D:xf=parent.transform*xf
   parent=parent.get_parent()
  var pts=[]
  var bounds=AABB()
  for i in n.mesh.get_surface_count():
   for v in n.mesh.surface_get_arrays(i)[0]:
    var p=xf*v
    if pts.is_empty():bounds=AABB(p,Vector3.ZERO)
    bounds=bounds.expand(p)
    pts.append(Vector2(p.x,p.z))
  var c=Vector2(bounds.get_center().x,bounds.get_center().z)
  var radii=pts.map(func(p):return p.distance_to(c))
  var rmin=radii.min()
  var rmax=radii.max()
  var mid=(rmin+rmax)*.5
  print(n.name," centre ",c," r inner/mid/outer ",rmin," ",mid," ",rmax," thickness ",rmax-rmin," y ",bounds.get_center().y)
  if mid>5.:rings.append([c,mid,rmax,rmin])
 if rings.size()==2:
  var distance=rings[0][0].distance_to(rings[1][0])
  print("centre distance ",distance," gap at centreline ",distance-rings[0][1]-rings[1][1]," paint overlap ",rings[0][2]+rings[1][2]-distance)
 for n in map.find_children("*","MultiMeshInstance3D",true,false):
  if "锥筒" in str(n.name):
   for i in n.multimesh.instance_count:
    var point=(n.transform*n.multimesh.get_instance_transform(i)).origin
    if absf(point.x)<1. and absf(point.z+18)<1.:print("marker ",point)
 map.free()
 quit()
