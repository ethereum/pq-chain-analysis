import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from graph import *
R=[r for r in json.load(open('/tmp/w9/ivr.json')) if r['own']];B=hex(26733100)
def ask(a):
    out=[]
    for s,t in(('isValidSignature(bytes32,bytes)',['bytes32','bytes']),('isValidSignature(bytes,bytes)',['bytes','bytes'])):
        for n in(65,):
            d='0x'+(bytes.fromhex(sel(s))+encode(t,[b'\x11'*32,b'\x22'*64+b'\x1b'])).hex()
            try:r=rpc('eth_call',[{'to':a,'data':d},B]);out.append(r[:12] if len(r)>2 else 'empty')
            except RuntimeError as e:out.append('ERR'+str(e)[18:60])
    return out
for r in R:
    c=rpc('eth_getCode',[r['tgt'] or r['a'],B]);r['disp']=bool(re.search(r'63(?:1626ba7e|20c13b0b)(?:81|82|83)?14|631626ba7e90?1?4',c)) or bool(re.search(r'(?:80|81|82|5b)63(?:1626ba7e|20c13b0b)',c))
    if not r['exp'] and not r['dg']:
        print(r['a'],round(r['v']),{k:round(v) for k,v in r['t'].items()},'disp' if r['disp'] else 'only calls it',ask(r['a']),[x[0].split('/')[-1][:55] for x in r['cards']],flush=True)
json.dump(R,open('/tmp/w9/ivr2.json','w'))
print('--- with exposure of another kind');
for r in R:
    if r['exp'] and not set(r['exp'])&{'PQ-12','PQ-9','PQ-11'} :print(r['a'],round(r['v']),'disp' if r['disp'] else 'only calls it',ask(r['a']),r['exp'],[x[0].split('/')[-1][:55] for x in r['cards']],flush=True)
