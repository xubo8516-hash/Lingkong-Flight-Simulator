extends Window
var host
var board=Control.new()
var factor=1.
var pan=Vector2.ZERO
var drag=false
var next=0
func refresh():
 if Time.get_ticks_msec()>=next:
  next=Time.get_ticks_msec()+40
  board.queue_redraw()
func build(game):
 host=game
 title="凌空   /   飞行航迹"
 size=Vector2i(492,364)
 min_size=Vector2i(378,278)
 always_on_top=true
 visible=false
 force_native=true
 game.add_child(self)
 add_child(board)
 board.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 board.draw.connect(paint)
 close_requested.connect(hide)
 window_input.connect(handle)
func toggle():
 if visible:hide()
 else:
  position=host.get_window().position+Vector2i(maxi(0,host.get_window().size.x-size.x-25),100)
  pan=Vector2.ZERO
  factor=1.
  show()
  host.get_window().grab_focus()
func handle(e):
 var s=Vector2(size)
 if e is InputEventMouseButton:
  if e.button_index==1 and not e.pressed:
   drag=false
   host.get_window().grab_focus()
  if not e.pressed:return
  var old=factor
  var button=e.position.y<46 and e.button_index==1
  var pivot=e.position
  if button:pivot=s*.5
  if e.button_index==4 or button and e.position.x>s.x-46:factor=minf(5.,factor*1.25)
  elif e.button_index==5 or button and e.position.x>s.x-96:factor=maxf(.5,factor/1.25)
  elif button and e.position.x>s.x-170 or e.double_click:
   pan=Vector2.ZERO
   factor=1.
   return
  elif e.button_index==1:drag=true
  if old!=factor:pan=(pan+s*.5-pivot)*factor/old+pivot-s*.5
  if not drag:host.get_window().grab_focus()
 if e is InputEventMouseMotion and drag:pan+=e.relative
 if e is InputEventKey and e.pressed and e.keycode in [KEY_M,KEY_ESCAPE]:hide()
func label(x,y,text,color=null,fs=15):
 if color==null:color=host.TEXT
 board.draw_string(host.font,Vector2(x,y),text,0,-1,fs,color)
func paint():
 var s=Vector2(size)
 var spin=host.phase==2 or (host.phase==0 and host.judge.next==2)
 var k=minf((s.x-32)/(10. if spin else 29.),(s.y-107)/(10. if spin else 18.))*factor
 var center=s*.5+pan
 board.draw_rect(Rect2(Vector2.ZERO,s),Color("101b2a") if host.dark else Color("f3f8fc"))
 var grid=2*k
 for x in range(ceil(s.x/grid)+1):
  var a=x*grid+fposmod(center.x,grid)
  board.draw_line(Vector2(a,0),Vector2(a,s.y),Color("1f3349") if host.dark else Color("dce8f1"))
 for y in range(ceil(s.y/grid)+1):
  var a=y*grid+fposmod(center.y,grid)
  board.draw_line(Vector2(0,a),Vector2(s.x,a),Color("1f3349") if host.dark else Color("dce8f1"))
 for d in ([] if spin else [-1,1]):
  var c=center+Vector2(d*6*k,0)
  board.draw_arc(c,6*k,0,TAU,128,Color("29577499") if host.dark else Color("cde7f699"),2*host.judge.limit(1)*k,true)
  board.draw_circle(c,3,Color("6a879e"))
 host.map_plot(center.x,center.y,k,board)
 board.draw_rect(Rect2(0,0,s.x,46),Color("243d57"))
 label(16,29,"自旋范围" if spin else "八字航迹",Color.WHITE,17)
 label(104,29,"%d%%"%roundi(factor*100),Color("91d8ff"))
 label(s.x-153,29,"复位",Color.WHITE)
 label(s.x-81,31,"−",Color.WHITE,21)
 label(s.x-38,31,"+",Color.WHITE,21)
 board.draw_rect(Rect2(0,s.y-46,s.x,46),Color("0c1320") if host.dark else Color.WHITE)
 label(14,s.y-17,"水平 %.2f m"%host.errors[1])
 label(s.x*.34,s.y-17,"高度 %.2f m"%host.errors[0])
 label(s.x*.68,s.y-17,"航向 %.1f°"%host.errors[2])
