extends SceneTree
const CLOUD=Color("f2f4f7")
const INK=Color("33475b")
const SKY=Color("1f8feb")
const STEEL=Color("5b7a8c")
var mark
var nameplate
func stamp(im,img,x,y,w,h):
 var part=img.duplicate()
 part.resize(w,h,Image.INTERPOLATE_LANCZOS)
 im.blit_rect(part,Rect2i(0,0,w,h),Vector2i(x,y))
func panel(w,h,c):
 var im=Image.create(w,h,false,Image.FORMAT_RGB8)
 im.fill(c)
 return im
func slash(im,x,y,w,h,skew,c):
 for row in h:im.fill_rect(Rect2i(x+int(skew*(1.-row/float(h))),y+row,w,1),c)
func save(im,n):
 print(n," ",im.save_png("res://"+n+".png"))
func _initialize():
 var src=Image.load_from_file(ProjectSettings.globalize_path("res://lingkong.png"))
 src.convert(Image.FORMAT_RGB8)
 mark=src.get_region(Rect2i(153,37,607,540))
 nameplate=src.get_region(Rect2i(146,582,612,272))
 var logo=panel(1200,360,Color.WHITE)
 stamp(logo,mark,25,25,347,310)
 stamp(logo,nameplate,432,19,727,323)
 save(logo,"Wordmark")
 # 应用图标 1024×1024，透明边距与切面标比例保持不变，纯白底无压缩噪点。
 var icon=panel(1024,1024,Color.WHITE)
 stamp(icon,mark,21,44,982,872)
 save(icon,"Icon")
 # 启动页按 1920×1080 原生绘制（旧版 1440×810 在 1080p 全屏会二次放大）。
 var page=panel(1920,1080,Color.WHITE)
 for y in range(0,1080,60):
  for x in range(0,1920,60):
   if x<356 or x>1564:page.fill_rect(Rect2i(x,y,4,4),Color("d6e6f4"))
 # Flight path, tangent rings and a pair of instrument ticks.
 for side in [-1,1]:
  for r in [63,72,81]:
   for j in 1280:
    var a=j*TAU/1280
    var p=Vector2i(roundi(960+72*side+r*cos(a)),roundi(759+r*sin(a)))
    var w=4 if r==72 else 2
    page.fill_rect(Rect2i(p,Vector2i(w,w)),SKY if r==72 else Color("c9daea"))
  for j in 5:
   page.fill_rect(Rect2i(960+side*(205+21*j),748,3,23 if j==0 else 12),STEEL)
 stamp(page,logo,520,303,880,264)
 page.fill_rect(Rect2i(0,1057,1920,23),INK)
 slash(page,0,1057,657,23,-17,SKY)
 slash(page,664,1057,24,23,-17,STEEL)
 save(page,"Launch")
 if "--splash" in OS.get_cmdline_user_args():
  quit()
  return
 for wide in [true,false]:
  var w=2048 if wide else 1152
  var im=panel(w,640,Color.WHITE)
  im.fill_rect(Rect2i(0,544,w,96),INK)
  im.fill_rect(Rect2i(0,513,w,18),SKY)
  slash(im,w-360,0,640,640,350,SKY)
  slash(im,w-244,0,560,640,350,INK)
  slash(im,w-405,0,22,640,350,STEEL)
  if wide:stamp(im,logo,315,110,1010,303)
  else:stamp(im,logo,52,155,766,230)
  save(im,"ContainerLong" if wide else "ContainerEnd")
 var body=panel(2048,512,Color.WHITE)
 for y in 512:
  var a=int(clampf(230.-float(y-180)*.65,0.,500.))
  body.fill_rect(Rect2i(0,y,a,1),INK)
  body.fill_rect(Rect2i(a+10,y,45,1),SKY)
  if y>337:body.fill_rect(Rect2i(0,y,2048,1),STEEL if y<360 else INK)
  if y>315 and y<331:body.fill_rect(Rect2i(0,y,2048,1),SKY)
 stamp(body,logo,1260,113,490,147)
 save(body,"Fuselage")
 var wing=panel(2048,512,Color.WHITE)
 slash(wing,1412,0,700,512,220,SKY)
 slash(wing,1580,0,530,512,220,INK)
 slash(wing,1360,0,24,512,220,STEEL)
 stamp(wing,logo,480,123,830,249)
 save(wing,"Wing")
 quit()
