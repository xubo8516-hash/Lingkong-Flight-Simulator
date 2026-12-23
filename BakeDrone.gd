extends SceneTree
func _initialize():
 var source=load("res://Drone.glb").instantiate()
 var target=Node3D.new()
 target.name="T1600S"
 var pivots={source:target}
 var groups={}
 var total=0
 for n in source.find_children("*旋翼轴*","Node3D",true,false):
  var joint=Node3D.new()
  joint.name=n.name
  target.add_child(joint)
  joint.owner=target
  joint.transform=local_to(n,source)
  pivots[n]=joint
 for n in source.find_children("*","MeshInstance3D",true,false):
  var parent=n
  while not pivots.has(parent):parent=parent.get_parent()
  var mtx=local_to(n,parent)
  if not groups.has(parent):groups[parent]={}
  for i in n.mesh.get_surface_count():
   var mat=n.get_active_material(i)
   var key=[mat,n.mesh.surface_get_format(i)&4095]
   if not groups[parent].has(key):groups[parent][key]=SurfaceTool.new()
   var st=groups[parent][key]
   st.append_from(n.mesh,i,mtx)
   total+=n.mesh.surface_get_array_len(i)
 var count=0
 var merged=0
 for parent in groups:
  for k in groups[parent]:
   var mi=MeshInstance3D.new()
   mi.mesh=groups[parent][k].commit()
   mi.material_override=k[0]
   pivots[parent].add_child(mi)
   mi.owner=target
   count+=1
   merged+=mi.mesh.surface_get_array_len(0)
 print("Merged ",count," batches, pivots ",pivots.size()," vertices ",total," vs ",merged)
 if merged==total and pivots.size()==7:
  var scene=PackedScene.new()
  scene.pack(target)
  print("save ",ResourceSaver.save(scene,"res://TrainerBody.scn",ResourceSaver.FLAG_COMPRESS|ResourceSaver.FLAG_BUNDLE_RESOURCES))
 source.free()
 target.free()
 quit()
func local_to(n,p):
 var t=Transform3D.IDENTITY
 while n!=p:
  t=n.transform*t
  n=n.get_parent()
 return t
