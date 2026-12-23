extends SceneTree
# Rebuild native map resources once from Blender's evaluated meshes.
var materials = {}
var meshes = []
var buckets = {}
var lods = {}
var groups = {}
var world = Node3D.new()
var data: FileAccess
var physics = StaticBody3D.new()
const TINT = {"Court":"989895","Verge":"8ca444","Crops":"8d9d41","Canola":"c5b04c","Loam":"9d7950","Wheat":"dfba6a","Hay":"aeae54","Trail":"ceb48d","Shoulders":"a3937a","Asphalt":"a5a9ae","Lot":"c2c5c5","Urban":"c2c0bb","Apron":"dfdcd6","Edge":"d1ceca","Slate":"65727b","Rust":"b96844"}
func add(node, parent, label):
 parent.add_child(node)
 node.name = label.replace(".","_")
 node.owner = world
 return node

func group(key):
 if not groups.has(key):groups[key] = add(Node3D.new(),world,key)
 return groups[key]

func material(key,v):
 var m = StandardMaterial3D.new()
 m.resource_name = key
 m.cull_mode = BaseMaterial3D.CULL_DISABLED
 m.albedo_color = Color(v[0][0],v[0][1],v[0][2]).linear_to_srgb()
 if key in TINT:m.albedo_color = Color(TINT[key])
 m.roughness = clampf(v[3],.19,1)
 m.metallic = v[4]
 m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
 if v[1]:m.albedo_texture = load("res://Textures/"+v[1])
 if v[2]:
  m.normal_enabled=true
  m.normal_texture=load("res://Textures/"+v[2])
  m.normal_scale=.68
 if key in ["WoodBark","WoodBarkAsh","Copper","Glazing","TintGlass"]:
  var surface=ShaderMaterial.new()
  surface.shader=load("res://Finishes.gdshader")
  surface.resource_name=key
  surface.set_shader_parameter("kind",1 if "Wood" in key else (2 if key=="Copper" else 3))
  surface.set_shader_parameter("tone",m.albedo_color)
  return surface
 if key=="MAT_Leaf_hedge":m.albedo_texture=load("res://Textures/Sprig0.png")
 if key=="Suncloth":m.albedo_color=Color("bbbcba")
 if key=="Cloud":m.albedo_color=Color("cbcec9")
 if key.begins_with("LeafNew") or key=="MAT_Leaf_hedge":
  var leaves=ShaderMaterial.new()
  leaves.shader=load("res://Foliage.gdshader")
  leaves.set_shader_parameter("atlas",m.albedo_texture)
  leaves.resource_name=key
  return leaves
 if "Leaf" in key or "图标" in key:
  m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
  m.alpha_scissor_threshold=.32
  m.roughness=1
 if key=="Relief" or key in ["Water","Court","Asphalt","Lot","Paint","Crops","Wheat","Loam","Canola","Hay"]:
  var sh=ShaderMaterial.new()
  sh.resource_name=key
  sh.shader=load("res://Surface.gdshader")
  sh.set_shader_parameter("albedo_map",m.albedo_texture)
  sh.set_shader_parameter("tint",m.albedo_color)
  sh.set_shader_parameter("mode",1 if key=="Relief" else (2 if key=="Water" else (3 if key=="Court" else (4 if key in ["Asphalt","Lot"] else (5 if key=="Paint" else 6)))))
  sh.set_shader_parameter("detail",load("res://Textures/Sward.jpg"))
  if v[2]:sh.set_shader_parameter("bump_map",m.normal_texture)
  return sh
 return m

func geom(surfaces):
 var mesh=ArrayMesh.new()
 for s in surfaces:
  var points=int(s[1])
  var arrays=[]
  arrays.resize(Mesh.ARRAY_MAX)
  arrays[Mesh.ARRAY_VERTEX]=data.get_buffer(points*12).to_vector3_array()
  arrays[Mesh.ARRAY_NORMAL]=data.get_buffer(points*12).to_vector3_array()
  arrays[Mesh.ARRAY_TEX_UV]=data.get_buffer(points*8).to_vector2_array()
  arrays[Mesh.ARRAY_INDEX]=data.get_buffer(int(s[2])*4).to_int32_array()
  var mat=materials[s[0]]
  if (mat is StandardMaterial3D and mat.normal_enabled) or s[0] in ["Court","Asphalt","Lot"]:
   var st=SurfaceTool.new()
   st.create_from_arrays(arrays,Mesh.PRIMITIVE_TRIANGLES)
   st.generate_tangents()
   arrays=st.commit_to_arrays()
  mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
  mesh.surface_set_material(mesh.get_surface_count()-1,mat)
 return mesh

func collision(shape,tf):
 var c=CollisionShape3D.new()
 c.shape=shape
 c.transform=tf
 add(c,physics,"Solid_"+str(physics.get_child_count()))

func bounds(size,tf):
 var b=BoxShape3D.new()
 b.size=size
 collision(b,tf)

func place(o):
 var a=o[3]
 var basis=Basis(Vector3(a[0],a[8],-a[4]),Vector3(a[2],a[10],-a[6]),Vector3(-a[1],-a[9],a[5]))
 var p=Vector3(a[3],a[11],-a[7])
 var tf=Transform3D(basis,p)
 var mesh=meshes[int(o[0])]
 if not mesh.get_surface_count():return
 var label=o[1]
 var tree=label.begins_with("VEG_TREE")
 var building=label.begins_with("BLD_")
 var car=label.begins_with("VEH_")
 var repeated=tree or label.begins_with("Coppice") or building or car or label.begins_with("STR_") or label.begins_with("VEG_HEDGE") or label.begins_with("围栏") or label.begins_with("锥筒")
 if repeated:
  var tile=270 if tree or label.begins_with("Coppice") else 920
  var k=str(int(o[0]))+"_"+str(floori(p.x/tile))+"_"+str(floori(p.z/tile))
  if not k in buckets:buckets[k]=[mesh,o[2],label,[],tree]
  buckets[k][3].append(tf)
 else:
  var node=add(MeshInstance3D.new(),group(o[2]),label)
  if o[2].begins_with("核心_0") and ("站名" in label or "场名" in label or "入口 ·" in label or "内侧" in label):node.visibility_range_end=160
  node.mesh=mesh
  node.transform=tf
  if label in ["Relief","White","Ochre","Verge","Shoulders","Water","Trail"] or label.begins_with("标线"):node.cast_shadow=0
  if o[2].begins_with("03A") and label!="Windsock" and "Pole" not in label:node.visibility_range_end=135
 if label=="Relief":collision(mesh.create_trimesh_shape(),tf)
 if tree and p.length()<300:
  var cyl=CylinderShape3D.new()
  cyl.height=4.8*basis.y.length()
  cyl.radius=.25*basis.x.length()
  collision(cyl,Transform3D(Basis.IDENTITY,p+Vector3.UP*cyl.height*.5))
 if building or car or label.begins_with("锥筒") or label.begins_with("围栏") or label.begins_with("学员前") or label.begins_with("训练棚") or label.begins_with("训练桌") or label.begins_with("门房_墙") or label.begins_with("大门_立柱") or label=="水泥场地 40x80" or label=="大门_雨棚顶板" or label.begins_with("Frame.") or label.ends_with("_墙体") or label=="跑道_09-27_沥青道面" or label=="Windsock":
  var bb=mesh.get_aabb()
  bounds((bb.size*basis.get_scale().abs()).max(Vector3(.04,.04,.04)),Transform3D(basis.orthonormalized(),tf*bb.get_center()))

func instances():
 for k in buckets:
  var q=buckets[k]
  var node=add(MultiMeshInstance3D.new(),group(q[1]),q[2]+"_"+k)
  var mm=MultiMesh.new()
  mm.transform_format=MultiMesh.TRANSFORM_3D
  mm.mesh=q[0]
  mm.instance_count=q[3].size()
  for j in range(mm.instance_count):mm.set_instance_transform(j,q[3][j])
  node.multimesh=mm
  if q[4]:
   node.visibility_range_end=368
   var distant=add(MultiMeshInstance3D.new(),group("07  远景林冠"),"Far_"+k)
   var mm_low=MultiMesh.new()
   mm_low.transform_format=MultiMesh.TRANSFORM_3D
   mm_low.mesh=meshes[int(lods[k.split("_")[0]])]
   mm_low.instance_count=mm.instance_count
   mm_low.buffer=mm.buffer
   distant.multimesh=mm_low
   distant.visibility_range_begin=368
   distant.visibility_range_end=1880
   distant.cast_shadow=0
  elif q[2].begins_with("Coppice"):node.visibility_range_end=420
  elif q[2].begins_with("VEH_") or q[2].begins_with("STR_"):node.visibility_range_end=830
  elif q[2].begins_with("围栏"):node.visibility_range_end=430

func _initialize():
 if DisplayServer.get_name()=="headless":
  push_error("Use a graphics context to serialize instance buffers.")
  quit(1)
  return
 world.name="Linwan"
 add(physics,world,"地形与建筑碰撞")
 var path=ProjectSettings.globalize_path("res://../Build/")
 var manifest=JSON.parse_string(FileAccess.get_file_as_string(path+"world.json"))
 data=FileAccess.open(path+"world.dat",FileAccess.READ)
 for m in manifest[0]:materials[m]=material(m,manifest[0][m])
 for surfaces in manifest[1]:meshes.append(geom(surfaces))
 print("mesh bytes ",data.get_position()," of ",data.get_length())
 lods=manifest[4]
 for o in manifest[2]:place(o)
 instances()
 for b in manifest[3]:bounds(Vector3(b[3],b[5],b[4]),Transform3D(Basis(Vector3.UP,b[6]),Vector3(b[0],b[2],-b[1])))
 bounds(Vector3(.16,5.32,.16),Transform3D(Basis.IDENTITY,Vector3(17.8,2.74,-36.5)))
 var scene=PackedScene.new()
 var err=scene.pack(world)
 if err==OK:err=ResourceSaver.save(scene,"res://Terrain.scn",ResourceSaver.FLAG_COMPRESS)
 print("RESULT ",err," batches ",buckets.size()," collisions ",physics.get_child_count())
 world.free()
 quit(err)


