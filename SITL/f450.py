"""Disposable F450 ArduCopter lab. No GCS bridge, hardware, persistent vehicle or serial devices."""
import json, math, socket, subprocess, sys, tempfile, time, struct, os
from pathlib import Path
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from station import packet, sim_channels
engine=root/'SimEngine'
job=Path(sys.argv[1])
test='--test' in sys.argv
clock=time.monotonic
pack=struct.pack
def emit(name,obj):
    temp=job/(name+'.new')
    temp.write_text(json.dumps(obj,ensure_ascii=False,allow_nan=False),encoding='utf8')
    try:os.replace(temp,job/name)
    except PermissionError:pass
def frames(b):
    while len(b)>7 and b[0] in (253,254):
        n=b[1]
        v=b[0]==253
        start=10 if v else 6
        if len(b)<start+n+2:return
        yield (int.from_bytes(b[7:10],'little') if v else b[5]),b[start:start+n].ljust(255,b'\0')
        b=b[start+n+2+(13 if v and b[2]&1 else 0):]
def run(proc,s):
    seq=0
    def send(mid,data,extra):
        nonlocal seq
        s.send(packet(seq,mid,data,extra))
        seq=(seq+1)%256
    def cmd(n,p=0,q=0):
        send(76,pack('<7fHBBB',p,q,0,0,0,0,0,n,1,1,0),152)
    state=dict(roll=0,pitch=0,yaw=0,alt=0,count=0,total=0,armed=False,version='',ack='',info='',channels=[])
    params={}
    found=set()
    dirty=False
    pending=None
    connected=False
    started=clock()
    last=lastfile=lastpub=lastreq=lastctrl=0
    lastinput=started
    pilot=[0,0,0,0]
    written=False
    moved=False
    lastarm=0
    while proc.poll() is None and not (job/'stop').exists():
        now=clock()
        age=now-started
        if test:
            if age>39:break
        elif now-lastinput>6:break
        if not connected and age>15:raise RuntimeError('SITL timeout')
        try:
            data,addr=s.recvfrom(65535)
            if not connected:
                if addr[0]!='127.0.0.1' or not any(m==0 and p[5]==3 for m,p in frames(data)):continue
                s.connect(addr)
                connected=True
            for mid,p in frames(data):
                if mid==0:state['armed']=bool(p[6]&128)
                elif mid==30:
                    state['roll'],state['pitch'],state['yaw']=struct.unpack_from('<3f',p,4)
                elif mid==33:state['alt']=struct.unpack_from('<i',p,16)[0]*.001
                elif mid==65:state['channels']=struct.unpack_from('<4H',p,4)
                elif mid==148:
                    v=struct.unpack_from('<I',p,16)[0]
                    state['version']='%d.%d.%d'%(v>>24,v>>16&255,v>>8&255)
                elif mid==253:state['info']=p[1:51].split(b'\0')[0].decode('utf8','replace')
                elif mid==22:
                    value,total,i,name,typ=struct.unpack_from('<fHH16sB',p)
                    name=name.split(b'\0')[0].decode('ascii','ignore')
                    if not name or not math.isfinite(value):continue
                    params[name]=[value,typ]
                    dirty=True
                    if i<total:found.add(i)
                    state.update(count=len(found),total=total)
                    if pending and name==pending[0]:
                        if not pending[2]:
                            pending[2]=True
                            send(20,pack('<hBB16s',-1,1,1,name.encode()),214)
                        else:
                            state['ack']=name+(' OK ' if math.isclose(value,pending[1],rel_tol=1e-5,abs_tol=1e-7) else ' rejected ')+str(round(value,7))
                            pending=None
        except socket.timeout:pass
        if not connected:continue
        if now-last>.85:
            send(0,pack('<IBBBBB',0,6,8,0,4,3),50)
            for stream in [3,6,10]:send(66,pack('<HBBBB',25,1,1,stream,1),148)
            if not state['version']:cmd(512,148)
            if state['total']==0:send(21,b'\x01\x01',159)
            elif state['count']<state['total'] and age>10:
                for i in sorted(set(range(state['total']))-found)[:25]:
                    send(20,pack('<hBB16s',i,1,1,b''),214)
            last=now
        if pending and now-pending[3]>4:
            state['ack']=pending[0]+' timeout'
            pending=None
        if now-lastctrl>.035:
            req=None
            arm=False
            if test:
                if 'ATC_RAT_RLL_P' in params and not written and state['count']==state['total']:
                    req=['ATC_RAT_RLL_P',.158]
                    written=True
                if written and not state['armed'] and now-lastarm>2:
                    arm=True
                    lastarm=now
                if state['armed']:
                    if not moved:moved=now
                    t=now-moved
                    pilot=[.14 if 2<t<3 else 0,.38 if t<2 else .08,.18 if 2<t<3 else 0,.1 if 3<t<4 else 0]
                    if t>5:break
            else:
                try:
                    control=json.loads((job/'input').read_text())
                    if control['id']!=lastreq:
                        lastreq=control['id']
                        pilot=control['pilot']
                        arm=control.get('arm')
                        req=control.get('set')
                        lastinput=now
                except (OSError,ValueError,KeyError):pass
                if now-lastinput>.45:pilot=[0,-1,0,0]
            if req and not pending and req[0] in params and math.isfinite(req[1]):
                name,value=req
                state['ack']='...'
                pending=[name,value,False,now]
                send(23,pack('<fBB16sB',value,1,1,name.encode(),params[name][1]),168)
            yaw,thr,roll,pitch=pilot
            rc=[1500+round(500*x) for x in (roll,-pitch,thr if state['armed'] else -1,yaw)]
            s.send(sim_channels(seq,rc))
            seq=(seq+1)%256
            if arm:cmd(400,0 if state['armed'] else 1)
            lastctrl=now
        if now-lastfile>.5 and dirty:
            emit('params',params)
            lastfile=now
            dirty=False
        if now-lastpub>.04:
            emit('state',state)
            if test and int(age*2)!=int((lastpub-started)*2):print(round(age,1),state,flush=True)
            lastpub=now
    if proc.poll() is not None:raise RuntimeError('ArduCopter stopped')
    if test and not (' OK ' in state['ack'] and moved and state['count']==state['total']):raise RuntimeError('SITL verification incomplete')
def main():
    with tempfile.TemporaryDirectory(dir=job) as temp,socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as s,(job/'sim.log').open('w') as f:
        s.bind(('127.0.0.1',0))
        s.settimeout(.008)
        s.setsockopt(socket.SOL_SOCKET,socket.SO_RCVBUF,1048576)
        settings=Path(temp)/'sim.parm'
        settings.write_text((engine/'copter.parm').read_text().replace('FRAME_TYPE\t0','FRAME_TYPE\t1')+'\nFLTMODE_CH 0\nSIM_SPEEDUP 1\n')
        args=[engine/'ArduCopter.exe','-I','7','--model','quadX','--home','-35.363261,149.16523,584,0','--defaults','sim.parm','--serial0=udpclient:127.0.0.1:'+str(s.getsockname()[1]),'--serial1=none','--serial2=none']
        with subprocess.Popen(args,cwd=temp,creationflags=subprocess.CREATE_NO_WINDOW,stdout=f,stderr=subprocess.STDOUT) as proc:
            try:run(proc,s)
            finally:
                if proc.poll() is None:proc.terminate()
                proc.wait()
if __name__=='__main__':
    try:main()
    except Exception as exc:
        emit('error',str(exc))
        raise
