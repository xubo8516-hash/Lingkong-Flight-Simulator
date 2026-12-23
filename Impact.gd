extends Node3D
var query=PhysicsShapeQueryParameters3D.new()
var ray=PhysicsRayQueryParameters3D.new()
var ball=SphereShape3D.new()
var hull=BoxShape3D.new()
var wings=BoxShape3D.new()
var rotor=BoxShape3D.new()
var timer=0.
var burst=Node3D.new()
var spark=[]
var light=OmniLight3D.new()
var last_name=""
func _ready():
 add_child(preload("res://Solids.scn").instantiate())
 ball.radius=.285
 hull.size=Vector3(.35,.32,1.86)
 wings.size=Vector3(3.25,.095,.315)
 rotor.size=Vector3(1.86,.095,1.77)
 query.margin=.008
 add_child(burst)
 burst.add_child(light)
 light.light_color=Color("ff9637")
 light.omni_range=6
 var rng=RandomNumberGenerator.new()
 rng.seed=683
 for i in 44:
  var obj=MeshInstance3D.new()
  var mesh=SphereMesh.new()
  mesh.radial_segments=8
  mesh.rings=4
  obj.mesh=mesh
  var mat=StandardMaterial3D.new()
  mat.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
  mat.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
  obj.material_override=mat
  obj.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
  burst.add_child(obj)
  spark.append([obj,Vector3(rng.randf_range(-1.,1.),rng.randf_range(.45,1.9),rng.randf_range(-1.,1.)),mat])
 burst.hide()
func blast(where):
 burst.position=where
 burst.show()
 timer=2.2
func _process(dt):
 if timer<=0:return
 timer=maxf(0,timer-dt)
 var t=2.2-timer
 light.light_energy=maxf(0,6-13*t)
 for k in spark.size():
  var item=spark[k]
  var node=item[0]
  var speed=item[1]
  if k<22:
   node.position=speed*t*.79+Vector3.UP*t*.54
   node.scale=Vector3.ONE*(.25+.55*t)
   var c=Color("ff982a").lerp(Color("343f49"),smoothstep(.08,.65,t))
   c.a=clampf(timer*.43,0,1)
   item[2].albedo_color=c
  else:
   node.position=speed*t*3.6-Vector3.UP*4.9*t*t
   node.scale=Vector3(.045,.12,.045)
   node.rotation=Vector3(10*t,k,6*t)
   item[2].albedo_color=Color("ffc229") if t<.43 else Color("222835")
 if timer<=0:burst.hide()
func ground(p):
 ray.from=p+Vector3.UP*1.5
 ray.to=p-Vector3.UP*450.
 ray.collision_mask=2
 var hit=get_world_3d().direct_space_state.intersect_ray(ray)
 return hit.position.y if hit else -100.
func sweep(shape,tf,delta,mask):
 query.shape=shape
 query.transform=tf
 query.collision_mask=mask
 query.motion=Vector3.ZERO
 var space=get_world_3d().direct_space_state
 if not space.intersect_shape(query,1).is_empty():return true
 if delta.length_squared()>.000001:
  query.motion=delta
  var f=space.cast_motion(query)
  if f.size() and f[0]<.99999:return true
 return false
func contact(old,now,wing):
 var d=now.origin-old.origin
 var tf=Transform3D(now.basis,old.origin)
 if wing:
  if sweep(hull,tf,d,6):return true
  if sweep(wings,tf.translated_local(Vector3(0,.07,-.328)),d,6):return true
  return sweep(rotor,tf.translated_local(Vector3(0,.085,-.23)),d,6)
 return sweep(ball,tf,d,6) or sweep(rotor,tf.translated_local(Vector3(0,.20,0)),d,6)
