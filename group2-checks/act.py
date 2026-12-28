import subprocess,yaml,json,urllib.request
from eth_utils import keccak
from eth_abi import decode
def sh(*a): return subprocess.run(a,capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/v',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}); return json.load(urllib.request.urlopen(r,timeout=60))
B=hex(26726400)
def c(a,f,t,args=''):
    x=rpc('eth_call',[{'to':a,'data':'0x'+keccak(text=f)[:4].hex()+args},B]).get('result')
    try: return decode([t],bytes.fromhex(x[2:]))[0]
    except Exception: return None
def typ(a):
    code=rpc('eth_getCode',[a,B])['result']
    if code=='0x': return {'t':'eoa','n':int(rpc('eth_getTransactionCount',[a,B])['result'],16)}
    if code.startswith('0xef0100'): return {'t':'7702','to':'0x'+code[8:],'n':int(rpc('eth_getTransactionCount',[a,B])['result'],16)}
    th=c(a,'getThreshold()','uint256'); ow=c(a,'getOwners()','address[]')
    if th and ow: return {'t':'safe','th':th,'own':list(ow),'ncode':sum(rpc('eth_getCode',[o,B])['result']!='0x' for o in ow)}
    return {'t':'contract','len':len(code)//2-1,'owner':c(a,'owner()','address'),'delay':c(a,'getMinDelay()','uint256'),'req':c(a,'required()','uint256')}
if __name__=='__main__':
    D={}; S={}
    for n in ('6177','6188'):
        for f in sh('git','diff','--name-only','origin/main...refs/pr/'+n).split():
            t=sh('git','show',f'refs/pr/{n}:{f}')
            if not t: continue
            h=yaml.safe_load(t.split('---')[1])
            if h['severity']!='HIGH': continue
            sw=next(x for x in h['checks'] if x['id']=='app-switch'); a=sw['from'].lower()
            S.setdefault(a,None)
            if S[a] is None: S[a]=typ(a)
            app=next(x for x in h['checks'] if x['id']=='app-config')['args'][0]
            ev=[l for l in t.split('## Evidence')[1].split('## Reviewer')[0].split('\n') if l.startswith('- ')][-1]
            D[f]={'pr':n,'app':app,'from':a,'says':sw['says'],'ev':ev,'evl':len(ev)}
            print(f.split('/')[-1][:12],app[:10],a,sw['says'][:45],'|',S[a],'|',ev)
    json.dump({'cards':D,'act':S},open('/tmp/w8/act.json','w'))
