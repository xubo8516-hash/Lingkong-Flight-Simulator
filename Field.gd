extends Node3D
var rain=GPUParticles3D.new()
var turf=ShaderMaterial.new()
var last=-1
var mats=[]
var foliage={}
var previous_air=Vector2.INF
# Slightly shorten each bay to avoid coplanar overlaps. Keep the
# observer aperture clear and retain the original physics geometry.
func bay(width,window=false):
 var posts=SurfaceTool.new()
 var mesh=ArrayMesh.new()
 posts.begin(Mesh.PRIMITIVE_TRIANGLES)
 var box=BoxMesh.new()
 var span=width*.5
 for side in [-1.,1.]:
  box.size=Vector3(.054,2.,.075)
  posts.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(side*(span-.027),1.,0)))
 for y in [.09,1.96]:
  box.size=Vector3(width-.11,.064,.054)
  posts.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(0,y,0)))
 var openings=[[0.,1.025,width-.11,1.80]]
 if window:
  box.size=Vector3(width-.11,.045,.054)
  posts.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(0,1.26,0)))
  openings=[[0.,.68,width-.11,1.11]]
  for side in [-1,1]:
   box.size=Vector3(.042,.65,.054)
   posts.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(side*.87,1.605,0)))
   openings.append([side*(.89+span-.055)*.5,1.605,span-.945,.64])
 var coat=StandardMaterial3D.new()
 coat.albedo_color=Color("d8ae38")
 coat.roughness=.72
 posts.set_material(coat)
 posts.commit(mesh)
 var wire=SurfaceTool.new()
 wire.begin(Mesh.PRIMITIVE_TRIANGLES)
 var quad=QuadMesh.new()
 for rect in openings:
  quad.size=Vector2(rect[2],rect[3])
  wire.append_from(quad,0,Transform3D(Basis.IDENTITY,Vector3(rect[0],rect[1],0)))
 var material=ShaderMaterial.new()
 material.shader=preload("res://Fence.gdshader")
 wire.set_material(material)
 wire.commit(mesh)
 return mesh
# Shared mesh additions, built once per facade design, never per building.
func facade_detail(mesh,surface):
 var pts=mesh.surface_get_arrays(surface)[Mesh.ARRAY_VERTEX]
 var bounds=AABB(pts[0],Vector3.ZERO)
 for v in pts:bounds=bounds.expand(v)
 var w=bounds.size.x
 var h=bounds.size.y
 var d=bounds.size.z
 var trim=SurfaceTool.new()
 trim.begin(Mesh.PRIMITIVE_TRIANGLES)
 var box=BoxMesh.new()
 for y in [h-.37,3.96]:
  box.size=Vector3(w+.47,.21,d+.47)
  trim.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(0,y,0)))
 for sx in [-1.,1.]:
  for sz in [-1.,1.]:
   box.size=Vector3(.38,h-4.46,.38)
   trim.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(sx*(w*.5-.075),h*.5+1.8,sz*(d*.5-.075))))
  for k in [0,1,2]:
   box.size=Vector3(1.82,.69,.94)
   trim.append_from(box,0,Transform3D(Basis.IDENTITY,Vector3(sx*w*.30,h+.34,2.45*(k-1))))
 var m=StandardMaterial3D.new()
 m.albedo_color=Color("567184" if h>42. else "917a63")
 m.roughness=.75
 m.resource_name="FacadeTrim"
 trim.set_material(m)
 trim.commit(mesh)
func building_lod(source,cache):
 var mesh=source.multimesh.mesh
 if not cache.has(mesh):
  var distant=ArrayMesh.new()
  for idx in mesh.get_surface_count():
   var material=mesh.surface_get_material(idx)
   if not material:continue
   var name_key=material.resource_name
   if not (name_key.begins_with("MAT_Facade_") or name_key.begins_with("MAT_Roof") or name_key.begins_with("MAT_Parapet") or name_key=="FacadeTrim"):continue
   distant.add_surface_from_arrays(mesh.surface_get_primitive_type(idx),mesh.surface_get_arrays(idx))
   distant.surface_set_material(distant.get_surface_count()-1,material)
  cache[mesh]=distant
 # 建筑细节到 170 m 切换简模：170 m 外窗框、阳台等已小于几个像素，但总三角形约多 150 万
 var distance_cut=170.
 var far_mesh=cache[mesh]
 if far_mesh.get_surface_count()<2:return
 var far_copy=MultiMeshInstance3D.new()
 far_copy.name="Skyline_"+str(source.name)
 far_copy.multimesh=source.multimesh.duplicate()
 far_copy.multimesh.mesh=far_mesh
 far_copy.custom_aabb=source.get_aabb()
 far_copy.visibility_range_begin=distance_cut
 far_copy.visibility_range_end=source.visibility_range_end
 far_copy.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
 source.visibility_range_end=distance_cut
 source.visibility_range_end_margin=0
 source.add_child(far_copy)
func setup(map,wing):
 var row=bay(2.798)
 var side=bay(80./29.-.002)
 var end=bay(40./14.-.002)
 var coat={}
 for id in [1,2]:
  var m=ShaderMaterial.new()
  m.shader=preload("res://Airframe.gdshader")
  m.set_shader_parameter("art",preload("res://Fuselage.png") if id==1 else preload("res://Wing.png"))
  m.set_shader_parameter("part",id)
  coat[id]=m
 for n in wing.find_children("*","MeshInstance3D",true,false):
  var k=str(n.name)
  if "渐缩复合曲面" in k:n.material_override=coat[1]
  elif "固定翼段" in k and not k.ends_with("_001"):n.material_override=coat[2]
  else:
   for i in n.mesh.get_surface_count():
    var m=n.get_active_material(i)
    if m is StandardMaterial3D:
     var color={"01":"e8eff7","02":"1f8feb","03":"33475b","04":"5b7a8c","05":"358de0"}.get(m.resource_name.left(2),"384a5b")
     m.albedo_color=Color(color).darkened(.11)
     m.roughness=.5
 var colors={"Limewash":"b39477","Slate":"40586c","Cloud":"a4b9c6","Travertine":"b69879","Ink":"27394a","BurntOrange":"1f8feb","Ivory":"c0b399","SteelWhite":"95acbb","MAT_机库_白色包边":"638699","Verge":"627445","Rust":"935336"}
 var seen={}
 for n in map.find_children("*","MeshInstance3D",true,false):
  # 城市车辆（每辆约 4–22 万三角形）超过 150 m 时在 1080p 下不足几个像素，提前剔除；
  # 同时关闭车辆的阴影投影，避免高速穿城时每帧多画几十万三角形阴影。
  if str(n.name).begins_with("VEH_"):
   n.visibility_range_end=150.
   n.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
  if str(n.name).begins_with("学员前") and "围栏" in str(n.name):
   n.mesh=bay(2.798,true) if "窗" in str(n.name) else row
   continue
  if "场名" in str(n.name) or "站名" in str(n.name) or "南门 · 内侧" in str(n.name):n.hide()
  for i in n.mesh.get_surface_count():
   var m=n.get_active_material(i)
   if not m or seen.has(m):continue
   seen[m]=true
   var key=m.resource_name
   if m is ShaderMaterial:
    if key in ["Court","Asphalt","Lot","Relief"]:mats.append(m)
    if key in colors:m.set_shader_parameter("tone",Color(colors[key]))
   if m is StandardMaterial3D:
    if key in colors:
     m.albedo_color=Color(colors[key])
     m.roughness=.79
    if key in ["WallBrandLong","WallBrandEnd"]:
     m.albedo_color=Color.WHITE
     m.albedo_texture=preload("res://ContainerLong.png") if key=="WallBrandLong" else preload("res://ContainerEnd.png")
     m.uv1_scale=Vector3.ONE
     m.roughness=.68
 var detailed={}
 var skyline={}
 for n in map.find_children("*","MultiMeshInstance3D",true,false):
  if str(n.name).begins_with("VEH_"):n.visibility_range_end=260.
  var mmesh=n.multimesh.mesh
  for surface in mmesh.get_surface_count():
   var material=mmesh.surface_get_material(surface)
   if material is StandardMaterial3D and not seen.has(material):
    seen[material]=true
    var key=material.resource_name
    if key.begins_with("MAT_Facade_"):
     material.albedo_color=Color("d2dae1" if "_O0" in key else "e0d4c5")
     material.roughness=.79
     material.texture_filter=BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
     if mmesh is ArrayMesh and not detailed.has(mmesh):
      detailed[mmesh]=true
      facade_detail(mmesh,surface)
    if key.begins_with("MAT_Roof"):material.albedo_color=Color("8b939b")
    if key.begins_with("MAT_Parapet"):material.albedo_color=material.albedo_color.darkened(.16)
   if material is ShaderMaterial and material.shader==preload("res://Foliage.gdshader"):foliage[material]=true
  if detailed.has(mmesh) and (n.visibility_range_end==0 or n.visibility_range_end>170.):building_lod(n,skyline)
  if n.multimesh.mesh.get_aabb().size.is_equal_approx(Vector3(3.06,2.082,.16)):
   n.multimesh.mesh=side if "围栏西" in str(n.name) or "围栏东" in str(n.name) else end
  # 树只保留到 115 m：原来 190 m 内上千棵高面数行道树每帧都参与主通道与阴影通道
  if str(n.name).begins_with("VEG_TREE"):
   n.visibility_range_end=115.
  if str(n.name).begins_with("Far_"):
   n.visibility_range_begin=190.
   n.visibility_range_end=800.
   n.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
 grass()
 add_child(rain)
 rain.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
 rain.visibility_aabb=AABB(Vector3(-25,-25,-25),Vector3.ONE*50)
 rain.local_coords=false
 rain.preprocess=.6
 rain.emitting=false
func grass():
 turf.shader=preload("res://Blades.gdshader")
 var st=SurfaceTool.new()
 st.begin(Mesh.PRIMITIVE_TRIANGLES)
 var rng=RandomNumberGenerator.new()
 rng.seed=3611
 for i in 7:
  var d=Vector3.RIGHT.rotated(Vector3.UP,i*2.4)
  var p=d*rng.randf_range(.01,.103)
  var l=Vector3.UP.cross(d)*.018
  var h=Vector3.UP*rng.randf_range(.08,.19)
  var b=p+h*.63+d*.021
  for v in [p-l,p+l,b+l*.61,p-l,b+l*.61,b-l*.61,b-l*.61,b+l*.61,p+h+d*.066]:st.add_vertex(v)
 st.set_material(turf)
 var mesh=st.commit()
 # Bounded strips avoid runway markings, taxiways and concrete.
 for zone in [Rect2(-65,-43,41,82),Rect2(24,-43,42,82),Rect2(-53,-76,116,32),Rect2(343,7.4,254,15),Rect2(343,-15,254,7.6),Rect2(364,-38,222,13)]:
  for ix in ceili(zone.size.x/14.):
   for iz in ceili(zone.size.y/14.):
    var span=(zone.size-Vector2(ix,iz)*14).min(Vector2.ONE*14)
    var start=zone.position+Vector2(ix,iz)*14
    var mm=MultiMesh.new()
    mm.transform_format=MultiMesh.TRANSFORM_3D
    mm.mesh=mesh
    mm.instance_count=int(span.x*span.y*13.)
    for i in mm.instance_count:
     var x=rng.randf()*span.x
     var z=rng.randf()*span.y
     var h=rng.randf_range(.5,1.15)
     if start.x>300:
      h*=.53
      if start.y==-15 and absf(fposmod(start.x+x-396.,39.)-19.5)<4:h*=.01
     mm.set_instance_transform(i,Transform3D(Basis(Vector3.UP,rng.randf()*TAU).scaled(Vector3.ONE*h),Vector3(x,0,z)))
    var mi=MultiMeshInstance3D.new()
    mi.multimesh=mm
    mi.position=Vector3(start.x,.01 if start.x>300 else 0.,start.y)
    # 草叶只在近处可见：34 m 时每帧约多画 90 万三角形，缩到 20 m 后远处交给地表贴色
    mi.visibility_range_end=20
    mi.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
    add_child(mi)
func update(cam,sun,env,w,air):
 rain.position=cam.global_position+Vector3.UP*6
 if w!=last:
  last=w
  var snow=w==2
  sun.light_energy=[1.12,.49,.66][w]
  env.sky.sky_material.set_shader_parameter("overcast",[0.,.84,.67][w])
  env.fog_density=[.000105,.004,.006][w]
  env.fog_sky_affect=[.035,.76,.68][w]
  env.fog_light_color=Color("bfd6ec" if not w else "97acbc" if w==1 else "dae5ef")
  for m in mats:m.set_shader_parameter("weather",w)
  rain.emitting=w!=0
  if w:
   var mat=ParticleProcessMaterial.new()
   mat.emission_shape=ParticleProcessMaterial.EMISSION_SHAPE_BOX
   mat.emission_box_extents=Vector3(10,2,10)
   mat.gravity=Vector3.DOWN*(.6 if snow else 2.)
   mat.initial_velocity_min=1.4 if snow else 12.
   mat.initial_velocity_max=2.8 if snow else 16.
   mat.spread=20 if snow else 2
   rain.process_material=mat
   rain.lifetime=6. if snow else 1.18
   rain.amount=2300 if snow else 3600
   var q=QuadMesh.new()
   q.size=Vector2(.039,.039) if snow else Vector2(.012,.23)
   var m=StandardMaterial3D.new()
   m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
   m.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
   m.albedo_color=Color("ffffffeb" if snow else "afd8ff94")
   m.billboard_mode=BaseMaterial3D.BILLBOARD_ENABLED
   q.material=m
   rain.draw_pass_1=q
   rain.restart()
 if w:rain.process_material.direction=(Vector3.DOWN*(2 if w==2 else 14)+air*.65).normalized()
 var breeze=Vector2(air.x,air.z).snapped(Vector2(.05,.05))
 if breeze!=previous_air:
  previous_air=breeze
  for material in foliage:material.set_shader_parameter("breeze",breeze)
  turf.set_shader_parameter("wind",air)

