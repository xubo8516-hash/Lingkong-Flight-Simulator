extends SceneTree
func _initialize():
 var game=Node3D.new()
 game.name="Solids"
 var manifest=JSON.parse_string(FileAccess.get_file_as_string("res://../Build/world.json"))
 var data=FileAccess.open("res://../Build/world.dat",FileAccess.READ)
 var shapes=[]
 var needed={}
 var counts=[0,0,0,0]
 for obj in manifest[2]:needed[int(obj[0])]=true
 for pieces in manifest[1]:
  var tris=PackedVector3Array()
  for part in pieces:
   var count=int(part[1])
   var v=data.get_buffer(count*12).to_vector3_array()
   data.seek(data.get_position()+count*20)
   var ix=data.get_buffer(int(part[2])*4).to_int32_array()
   if not needed.has(shapes.size()):continue
   var start=tris.size()
   tris.resize(start+ix.size())
   for j in ix.size():tris[start+j]=v[ix[j]]
  if tris.is_empty():
   shapes.append(null)
   continue
  var shape=ConcavePolygonShape3D.new()
  shape.backface_collision=true
  shape.set_faces(tris)
  shapes.append(shape)
 var buckets={}
 for o in manifest[2]:
  var key=str(o[1])
  if key.begins_with("标线") or key in ["White","Ochre"] or "场名" in key or "站名" in key or "南门 · 内侧" in key:continue
  var a=o[3]
  var mat=Basis(Vector3(a[0],a[8],-a[4]),Vector3(a[2],a[10],-a[6]),Vector3(-a[1],-a[9],a[5]))
  var p=Vector3(a[3],a[11],-a[7])
  var layer=4
  if key in ["Relief","Trail","Verge","Water","Shoulders","Asphalt","Apron","Lot","Urban","Wheat","Crops","Hay","Canola","Loam"] or key.begins_with("水泥场地") or key.begins_with("跑道_") or key.begins_with("滑行道_") or key.begins_with("伸缩缝"):layer=2
  if key.begins_with("VEG_TREE"):counts[0]+=1
  elif key.begins_with("BLD_"):counts[1]+=1
  elif layer==2:counts[2]+=1
  else:counts[3]+=1
  var id=Vector3i(floori(p.x/110),layer,floori(p.z/110))
  if not buckets.has(id):
   var b=StaticBody3D.new()
   b.collision_layer=layer
   b.collision_mask=0
   game.add_child(b)
   b.owner=game
   buckets[id]=b
  var collider=CollisionShape3D.new()
  collider.shape=shapes[int(o[0])]
  if not collider.shape:continue
  collider.transform=Transform3D(mat,p)
  buckets[id].add_child(collider)
  collider.owner=game
  collider.name=key.validate_node_name()
 var packed=PackedScene.new()
 packed.pack(game)
 var result=ResourceSaver.save(packed,"res://Solids.scn",ResourceSaver.FLAG_COMPRESS)
 print("COLLIDERS trees/building instances/grounds/other ",counts," groups ",buckets.size()," save ",result)
 game.free()
 quit(result)
