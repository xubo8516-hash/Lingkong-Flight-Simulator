"""Local SITL launcher. Only the external ground station manages missions."""
import sys,os,time,subprocess,shutil,tempfile,socket,math
from pathlib import Path
root=Path(__file__).resolve().parent
if str(root) not in sys.path:sys.path.insert(0,str(root))
mode=sys.argv[1]
job=Path(sys.argv[2])
assert mode in ('wk','mp','wing')
wk=mode=='wk'
import station
auto='--client' in sys.argv
extra=[a.split('=',1)[1] for a in sys.argv if a.startswith('--search-dir=') and '=' in a]
app=station.lookup(wk,extra)
def alive():
 return not (job/'stop').exists() and (job/'alive').exists() and time.time()-(job/'alive').stat().st_mtime<15
engine=(app.parent/'walkeraSITL' if app else Path('E:/WKDES/walkeraSITL')) if wk else root/'SimEngine'
binary=engine/({'wk':'walkeraSITL','mp':'ArduCopter','wing':'ArduPlane'}[mode]+'.exe')
def run(tmp,log):
 port=station.client(app,wk,job,alive) if auto else (18810 if '--test-link' in sys.argv else (8810 if wk else 14550))
 front=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
 back=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
 for channel in (front,back):
  channel.bind(('127.0.0.1',0))
  channel.setsockopt(socket.SOL_SOCKET,socket.SO_RCVBUF,1048576)
 with socket.socket() as s:
  s.bind(('127.0.0.1',5762))
 defaults=['copter.parm','wind.parm'] if wk else ['quadplane.parm' if mode=='wing' else 'copter.parm']
 for name in defaults:shutil.copyfile(engine/name,tmp/name)
 direction,speed,heading=map(float,sys.argv[3:6])
 assert all(map(math.isfinite,(direction,speed,heading)))
 (tmp/'session.parm').write_text('SIM_WIND_DIR %.1f\nSIM_WIND_SPD %.2f\nSIM_SPEEDUP 1\n'%(direction%360,max(0,min(speed,12))))
 home=('36.55165868506577,104.16,1723,' if '--training' in sys.argv else '22.891017,113.394494,10,')+str(round(heading%360,2))
 cmd=[binary,'--model','quadplane' if mode=='wing' else 'quad','--home',home,'--serial0=udpclient:127.0.0.1:'+str(back.getsockname()[1]),'--serial2=none','--defaults',','.join(defaults+['session.parm'])]
 with subprocess.Popen(cmd,cwd=tmp,creationflags=subprocess.CREATE_NO_WINDOW,stdout=log,stderr=subprocess.STDOUT) as proc:
  try:
   station.run_link(proc,front,back,port,alive,job,log)
  finally:
   if proc.poll() is None:proc.terminate()
   proc.wait()
try:
 with tempfile.TemporaryDirectory(dir=job) as temp,(job/'console.txt').open('w') as log:run(Path(temp),log)
except Exception as e:
 station.status(job,str(e)[:50])
 (job/'failure.txt').write_text(str(e),encoding='utf8')
 raise
