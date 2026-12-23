extends SceneTree
func _initialize():
 var map=load("res://Terrain.scn").instantiate()
 var seen={}
 var total=0
 var vertices=0
 for n in map.find_children("*","MultiMeshInstance3D",true,false):
  var k=str(n.name).left(5)
  if not seen.has(k):
   seen[k]=0
   print(k," ",n.multimesh.mesh.get_aabb(), " ",n.multimesh.get_instance_transform(0)," ",n.transform," ",n.multimesh.mesh.surface_get_array_len(0))
  seen[k]+=n.multimesh.instance_count
 for n in map.find_children("*","MeshInstance3D",true,false):
  for i in n.mesh.get_surface_count():
   var size=n.mesh.surface_get_array_len(i)
   if size>10000:print(n.name," ",size)
   vertices+=size
  total+=1
 print(seen," mesh ",total," verts ",vertices)
 map.free()
 quit()
