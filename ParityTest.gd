extends SceneTree
const Judge=preload("res://Judge.gd")
func _initialize():
 var data=JSON.parse_string(FileAccess.get_file_as_string("res://../../audit/kanyun_tracks.json"))
 if not data or data.size()<43:
  push_error("Run drone_judge/parity.py before testing")
  quit(1)
  return
 var failures=0
 var codes={}
 for c in data:
  var j=Judge.new()
  j.cfg=c.config
  j.configure(2 if c.item=="360Spin" else 3,[],int(c.attempt))
  if c.grade=="instructor":j.heading_max=j.cfg.bazi_heading_tolerance_instructor_deg
  for p in c.track:
   # Reflect the southward reference fixtures into the northbound game course.
   var eight=c.item=="8Bazi"
   j.feed(int(p[0]),p[1],-p[2] if eight else p[2],p[3],180.-p[4] if eight else p[4],p[5])
  var completed=j.done!=""
  var passed=j.done=="完成"
  var score=j.total_score() if completed else 100.
  codes[j.code]=1
  if completed!=c.completed or passed!=c.passed or score!=c.score or j.code!=c.code or j.last_ms!=c.end:
   print("MISMATCH ",c.item," ",c.grade," expected ",[c.completed,c.passed,c.score,c.code,c.end]," got ",[completed,passed,score,j.code,j.last_ms])
   failures+=1
 print("WVR parity ",data.size()," tracks, failures ",failures," codes ",codes.keys())
 quit(int(failures>0))
