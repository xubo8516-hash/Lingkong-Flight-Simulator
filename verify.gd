extends SceneTree
func _initialize():
 call_deferred("inspect_map")
func inspect_map():
 var level=load("res://Linwan.tscn").instantiate()
 root.add_child(level)
 await physics_frame
 await physics_frame
 for n in level.find_children("*","MultiMeshInstance3D",true,false):
  if "锥筒" in n.name:print("CONE ",n.multimesh.get_instance_transform(0)," ",n.multimesh.buffer.size())
 var space=level.get_world_3d().direct_space_state
 for p in [Vector3(0,2,-10),Vector3(-6,2,-18),Vector3(-6,2,-24),Vector3(470,2,0),Vector3(31,2,3),Vector3(0,8,40),Vector3(0,6,-4),Vector3(0,4,40)]:
  var hit=space.intersect_ray(PhysicsRayQueryParameters3D.create(p,p-Vector3.UP*10))
  print("HIT ",p," ",hit.get("position"))
 if DisplayServer.get_name()=="headless":
  quit()
  return
 var cam=level.get_node("View")
 var env=level.get_node("Environment").environment
 var sun=level.get_node("Sun")
 var views=[
 ["Gate",Vector3(4.5,3.4,63),Vector3(0,2.78,40),43],
 ["Canopy",Vector3(5.8,2.6,5.9),Vector3(0,1.68,-3.95),36],
 ["Walk",Vector3(5,6,-65),Vector3(-53,6,-68),44],
 ["Trees",Vector3(-24,5,-69),Vector3(-50,6,-45),54],
 ["Training",cam.position,Vector3(0,0,-16),45],
 ["Field",Vector3(0,2.25,-7.2),Vector3(0,1,-19),55],
 ["Campus",Vector3(72,88,114),Vector3(-13,4,-24),48],
 ["Bend",Vector3(-335,309,427),Vector3(20,8,-221),49],
 ["Town",Vector3(177,82,-265),Vector3(-20,15,-590),50],
 ["Runway",Vector3(318,39,60),Vector3(446,0,-18),45],
 ["Survey",Vector3(.0,43,-17.0),Vector3(0,0,-17.0),43],
 ["Map",Vector3(.0,2380,0),Vector3.ZERO,63]]
 for a in views:
  if OS.get_cmdline_user_args().size() and a[0] not in OS.get_cmdline_user_args():continue
  cam.position=a[1]
  cam.fov=a[3]
  cam.near=clampf(cam.position.y*.02,.065,10)
  if a[0] in ["Map","Survey"]:
   cam.rotation=Vector3(-PI/2,0,0)
   cam.projection=Camera3D.PROJECTION_ORTHOGONAL
   cam.size=2890 if a[0]=="Map" else 34
  else:cam.look_at(a[2])
  if a[0]=="Map":
   root.size=Vector2i(1536,1536)
   env.fog_enabled=false
   sun.shadow_enabled=false
   for t in level.find_children("*","MultiMeshInstance3D",true,false):
    if not t.name.begins_with("VEG_TREE"):t.visibility_range_end=0
  sun.directional_shadow_max_distance=clampf(cam.position.y*3.6,110,1060)
  for j in range(4):await RenderingServer.frame_post_draw
  var frame=root.get_texture().get_image()
  var e=frame.save_png(ProjectSettings.globalize_path("res://../Views/"+a[0]+".png"))
  print(a[0]," ",e," ",frame.get_size()," draws ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)," tris ",Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))
 quit()




