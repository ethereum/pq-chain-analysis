import sys,re,subprocess,json,concurrent.futures as F;sys.path.insert(0,'/tmp/w8')
import act;from act import *
act.B=hex(26726400)
t=subprocess.run(['git','grep','-h','-B1','getThreshold()','origin/main','--','findings','triage'],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout
A=sorted(set(re.findall(r'call: ["\']?(0x[0-9a-fA-F]{40})',t.replace('-  ','  ')))|set()); A=sorted({a.lower() for a in A}); print('safes',len(A),flush=True)
cache={}
def T(a):
    if a not in cache: cache[a]=typ(a)
    return cache[a]
def can(a,d=0):
    if int(a,16)<2**20 or a.endswith('dead'+'') and int(a,16)<2**32 : return False
    r=T(a)
    if r['t']=='safe' and d<4:
        ok=0
        for o in r['own']:
            ok+=can(o.lower(),d+1)
        return ok>=r['th']
    return True
def job(a):
    try: return a,can(a),T(a)
    except Exception as e: return a,None,repr(e)[:80]
bad=[]
with F.ThreadPoolExecutor(6) as ex:
    for a,ok,r in ex.map(job,A):
        if ok is not True: print(a,ok,json.dumps(r)[:300],flush=True)
print('done',len(cache))
