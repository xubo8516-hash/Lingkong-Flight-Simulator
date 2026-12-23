extends SceneTree
func _initialize():
 var a=load("res://Instructor.glb").instantiate()
 var r=a.find_children("*","Skeleton3D",true,false)[0]
 print("rig ",r.transform)
 for i in r.get_bone_count():
  var key=r.get_bone_name(i)
  if "Right" not in key and ("Left" not in key or key in ["LeftShoulder","LeftArm","LeftForeArm","LeftHand","LeftLeg","LeftUpLeg","LeftFoot","LeftToeBase","LeftToe"]):print(key," ",r.get_bone_global_rest(i).origin)
 a.free()
 quit()