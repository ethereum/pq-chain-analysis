# own.py : contracts that ever named one of our carded Safes as owner (OwnershipTransferred) or gave it a role (RoleGranted)
import json,re,subprocess,time,os,sys
sys.path.insert(0,'../sg')
W='/home/user/workspace/rhf';S={}
fs=subprocess.run(['git','-C',W,'ls-tree','-r','--name-only','origin/main','findings','triage'],capture_output=True,text=True).stdout.split()
fs=[f for f in fs if re.match(r'(findings|triage)/(safe|gnosissafe|safeproxy|safel2|gnosissafel2|proxy)[-a-z0-9]*-owner-ecdsa-keys',f)]
for f in fs:
    t=subprocess.run(['git','-C',W,'show','origin/main:'+f],capture_output=True,text=True).stdout;m=re.search(r'address: "?\'?(0x[0-9a-f]{40})',t);S[m[1]]=f
json.dump(S,open('safes.json','w'));print(len(S),flush=True)
OT='0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0';RG='0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
K=os.environ['ETHERSCAN_API_KEY'] if 'ETHERSCAN_API_KEY' in os.environ else None
def es(q):
    for i in range(6):
        r=subprocess.run(['bash','-c','. /tmp/es.sh; es "'+q+'"'],capture_output=True,text=True).stdout
        try: j=json.loads(r)
        except Exception: time.sleep(1);continue
        if isinstance(j.get('result'),list): return j['result']
        time.sleep(1.5)
    return None
O=json.load(open('own.json')) if os.path.exists('own.json') else {}
for n,a in enumerate(S):
    if a in O: continue
    d={}
    for k,tp in(('o',OT),('r',RG)):
        r=es(f'module=logs&action=getLogs&fromBlock=0&toBlock=26740000&topic0={tp}&topic2=0x{"0"*24}{a[2:]}&topic0_2_opr=and&page=1&offset=999')
        d[k]=None if r is None else sorted({x['address'] for x in r})
    O[a]=d
    if n%20==0: json.dump(O,open('own.json','w'));print(n,sum(len(x['o'] or [])+len(x['r'] or []) for x in O.values()),flush=True)
json.dump(O,open('own.json','w'));print('DONE',flush=True)
