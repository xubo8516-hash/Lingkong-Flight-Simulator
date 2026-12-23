"""Discovery and a transparent, local-only, bidirectional SITL link."""
import ctypes as C, os, sys, time, socket, select, struct, subprocess, winreg, shutil, json
from pathlib import Path
from collections import Counter
root=Path(__file__).resolve().parent
def lookup(wk,extra=None):
 names=['WKDES.exe','WKDS.exe'] if wk else ['MissionPlanner.exe']
 folders=['WKDES','WKDS','Walkera/WKDES'] if wk else ['Mission Planner','MissionPlanner','ArduPilot/Mission Planner','MissionPlannerPortable']
 def choices():
  for d in 'ECD FGH IJKLMNOPQRSTUVWXYZ'.replace(' ',''):
   if not (C.windll.kernel32.GetLogicalDrives() & (1<<(ord(d)-65))):continue
   base=Path(d+':/')
   if C.windll.kernel32.GetDriveTypeW(str(base)+'\\')!=3:continue
   for parent in ['','Program Files','Program Files (x86)','Apps','软件','Program Files/ArduPilot','Program Files (x86)/ArduPilot']:
    for f in folders:yield base/parent/f
  for base in extra or ():
   if not base:continue
   p=Path(base)
   yield p
   for f in folders:yield p/f
  for n in names:
   for hive in (winreg.HKEY_CURRENT_USER,winreg.HKEY_LOCAL_MACHINE):
    try:
     with winreg.OpenKey(hive,'SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Paths\\'+n) as key:
      yield Path(winreg.QueryValue(key,None).strip('"')).parent
    except OSError:pass
  for f in folders:
   yield Path(os.environ['LOCALAPPDATA'])/'Programs'/f
   yield root/f
 for parent in choices():
  for n in names:
   path=parent/n
   if path.is_file() and (not wk or (parent/'walkeraSITL/walkeraSITL.exe').exists()):return path
 return None

def owners(port):
 # Read only the process ids for this requested local UDP endpoint.
 size=C.c_ulong(0)
 api=C.windll.iphlpapi.GetExtendedUdpTable
 api(None,C.byref(size),0,2,1,0)
 buf=C.create_string_buffer(size.value+1024)
 size.value=len(buf)
 if api(buf,C.byref(size),0,2,1,0)!=0:return []
 return [pid for ip,p,pid in struct.iter_unpack('<III',buf.raw[4:4+struct.unpack_from('<I',buf)[0]*12]) if socket.ntohs(p&65535)==port]
def matches(pid,path):
 k=C.windll.kernel32
 k.OpenProcess.restype=C.c_void_p
 h=C.c_void_p(k.OpenProcess(0x1000,False,pid))
 if not h:return False
 try:
  name=C.create_unicode_buffer(4096)
  return bool(k.QueryFullProcessImageNameW(h,0,name,C.byref(C.c_ulong(4096)))) and Path(name.value)==path
 finally:k.CloseHandle(h)
def status(folder,text,**extra):
 try:
  p=folder/'net.tmp'
  p.write_text(json.dumps(dict(text=text,**extra),ensure_ascii=False),encoding='utf8')
  os.replace(p,folder/'net.json')
 except OSError:pass
def client(path,wk,folder,alive):
 port=8810 if wk else 14550
 if not path:raise RuntimeError('没有找到地面站程序')
 def ready():
  ids=owners(port)
  if not ids:return False
  if not all(matches(pid,path) for pid in ids):raise RuntimeError('端口 %d 被其他程序占用'%port)
  return True
 if ready():
  # On an explicit user selection restore the already running client.
  user=C.windll.user32
  from ctypes import wintypes
  pid_set=set(owners(port))
  @C.WINFUNCTYPE(wintypes.BOOL,wintypes.HWND,wintypes.LPARAM)
  def restore(hwnd,_):
   pid=wintypes.DWORD()
   user.GetWindowThreadProcessId(C.c_void_p(hwnd),C.byref(pid))
   if pid.value in pid_set and user.GetWindowTextLengthW(C.c_void_p(hwnd))>0:
    box=wintypes.RECT()
    user.GetWindowRect(C.c_void_p(hwnd),C.byref(box))
    if box.right-box.left>400 and box.bottom-box.top>300:
     user.ShowWindowAsync(C.c_void_p(hwnd),9)
     user.SetForegroundWindow(C.c_void_p(hwnd))
     return False
   return True
  user.EnumWindows(restore,0)
 else:
  status(folder,'正在启动 '+path.stem)
  # Avoid a second copy of the same client, including a client still loading.
  if not any(matches(int(p),path) for p in subprocess.check_output(['tasklist','/FI','IMAGENAME eq '+path.name,'/FO','CSV','/NH'],creationflags=subprocess.CREATE_NO_WINDOW).decode('mbcs',errors='replace').split('","') if p.isdecimal()):
   subprocess.Popen([path],cwd=path.parent)
  until=time.monotonic()+55
  while alive() and not ready():
   if time.monotonic()>until:
    raise RuntimeError('客户端未监听，请在地面站打开 UDP %d'%port)
   time.sleep(.4)
 if not alive():raise RuntimeError('已取消')
 return port
def sim_channels(seq,channels):
 # The local ArduPilot SITL endpoint expects GCS system 255, RC order AETR.
 return packet(seq,70,struct.pack('<8HBB',*channels,65535,65535,65535,65535,1,1),124)

def packet(seq,msg,payload,extra):
 data=bytes([len(payload),seq,255,190,msg])+payload
 crc=65535
 for byte in data+bytes([extra]):
  t=byte^(crc&255)
  t=(t^(t<<4))&255
  crc=(crc>>8)^(t<<8)^(t<<3)^(t>>4)
 return bytes([254])+data+struct.pack('<H',crc)

def latest_sticks(channel,seq):
 # Coalesce queued samples and never replay old controls after a stall.
 latest=None
 for _ in range(64):
  try:buf,addr=channel.recvfrom(256)
  except (BlockingIOError,ConnectionResetError):break
  if addr[0]!='127.0.0.1' or len(buf)!=20:continue
  serial,stamp,*values=struct.unpack('<Id4H',buf)
  if serial<=seq or not -.05<=time.time()-stamp<.35:continue
  if values!=[0]*4 and not all(1000<=v<=2000 for v in values):continue
  latest=values
  seq=serial
 return seq,latest

def run_link(proc,front,back,port,alive,folder,log):
 remote=('127.0.0.1',port)
 peer=None
 outgoing=Counter()
 incoming=Counter()
 satellites=-1
 valid=False
 rc=False
 rc_seq=0
 controls=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
 controls.bind(('127.0.0.1',0))
 controls.setblocking(False)
 (folder/'controls.port').write_text(str(controls.getsockname()[1]),encoding='ascii')
 serial=0
 expires=0
 last=last_rx=0
 def parse(b):
  i=0
  while i+8<=len(b):
   if b[i] not in (253,254):break
   h=10 if b[i]==253 else 6
   n=b[i+1]
   size=h+n+2+(13 if h==10 and b[i+2]&1 else 0)
   if i+size>len(b):break
   yield int.from_bytes(b[i+7:i+10],'little') if h==10 else b[i+5],b[i+h:i+h+n]
   i+=size
 while proc.poll() is None and alive():
  now=time.monotonic()
  ready=select.select([controls,back,front],[],[],.02 if rc else .1)[0]
  now=time.monotonic()
  pwm=None
  if controls in ready:
   serial,pwm=latest_sticks(controls,serial)
  if valid and peer and (pwm is not None or (rc and now>=expires)):
   rc=bool(pwm and pwm[0])
   expires=now+.35
   back.sendto(sim_channels(rc_seq,pwm if rc else [0]*4),peer)
   rc_seq=(rc_seq+1)%256
  for s in ready:
   if s==controls:continue
   try:buf,addr=s.recvfrom(65535)
   except ConnectionResetError:continue
   if addr[0]!='127.0.0.1':continue
   if s==back:
    if peer is None:peer=addr
    if peer!=addr:continue
    for mid,data in parse(buf):
     outgoing[mid]+=1
     if mid==24 and len(data)>=30:satellites=data[29]
     if mid==164:valid=True
    front.sendto(buf,remote)
   elif addr==remote and peer:
    last_rx=now
    for mid,data in parse(buf):incoming[mid]+=1
    back.sendto(buf,peer)
  if peer and satellites<0 and now-last>.8:
   back.sendto(packet(rc_seq,66,struct.pack('<HBBBB',3,1,1,2,1),148),peer)
   rc_seq=(rc_seq+1)%256
  if peer and not valid and now-last>.8:
   # Request SIMSTATE (EXTRA1) even when the GCS has not requested streams yet.
   back.sendto(packet(rc_seq,66,struct.pack('<HBBBB',5,1,1,10,1),148),peer)
   rc_seq=(rc_seq+1)%256
  if now-last>.8:
   last=now
   status(folder,'地面站双向通信' if last_rx and now-last_rx<6 else '等待地面站回包',sat=satellites,params=outgoing[22],mission=incoming[43]+incoming[44]+incoming[40]+incoming[51],writes=incoming[23],sim=valid,rc=rc)
  if (folder/'stop').exists():break
 controls.close()
 log.write('\nTX '+str(outgoing)+'\nRX '+str(incoming)+'\n')
