"""Which Safes a card names have too few owners left that can act? Batched reads at one block."""
import sys,re,subprocess,json,urllib.request
from eth_abi import encode,decode
B=hex(26726400);M='0xca11bde05977b3631167028862be2a173976ca11';DEAD='0x000000000000000000000000000000000000dead'
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/v',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'})
    j=json.load(urllib.request.urlopen(r,timeout=120))
    if 'error' in j: raise SystemExit('rpc error '+str(j['error'].get('code')))
    return j['result']
def multi(calls):
    out=[]
    for i in range(0,len(calls),200):
        d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(a,True,bytes.fromhex(s)) for a,s in calls[i:i+200]]]).hex()
        out+=decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d},B])[2:]))[0]
    return out
t=subprocess.run(['git','grep','-h','-B2','getThreshold()','origin/main','--','findings','triage'],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout
top=sorted({a.lower() for a in re.findall(r'call: ["\']?(0x[0-9a-fA-F]{40})',t)}); print('named',len(top))
S={};todo=set(top);seen=set()
while todo:
    L=sorted(todo);seen|=todo;r=multi([(a,s) for a in L for s in('e75235b8','a0e67e2b')]);todo=set()
    for i,a in enumerate(L):
        x,y=r[2*i],r[2*i+1]
        try: th=decode(['uint256'],x[1])[0];ow=decode(['address[]'],y[1])[0]
        except Exception: continue
        if x[0] and y[0] and ow and th: S[a]=(th,ow);todo|=set(ow)-seen
    print('level',len(L),'safes',len(S),flush=True)
def can(a,p=()):
    if int(a,16)<2**20 or a==DEAD or a in p: return False
    if a not in S: return True
    th,ow=S[a]; return sum(can(o,p+(a,)) for o in ow)>=th
print('named that are Safes',sum(a in S for a in top))
for a in S:
    if not can(a): print('CANNOT','named' if a in top else 'inner',a,S[a])
print('no Safe answer:',[a for a in top if a not in S])
