import json,sys,re,glob,subprocess
sys.path.insert(0,'../sgb')
from ext import es
from lib7 import *
import lib7
from home10 import cd as CD
B0=hex(26738500)
E_={'bitwayoft-3a63de35':30102,'wolf-044fe338':30110,'fxrpoft-ce6170ea':30295,'vatreniethereumoft-4cda244c':30109,'wfraxtokenoftupgradeable-04acaf8d':30255,'bridgedgensyntokenmintburnoftadapter-44a39b6b':30412,'bridgedfp-d34a99bc':30184,'peaqoft-1eef2089':30302,'oadapter-ffc10029':30110,'oftimplementation-bdf43eca':30280,'pudgypenguinsoft-6418c0dd':30168}
def ec(to,d,fr=None,b=B0):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[dict(to=to,data=d,**({'from':fr} if fr else {})),b]}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result') or 'ERR '+str(r.get('error',{}).get('data') or r.get('error'))[:80]
out={}
for w,e in E_.items():
    a=A[w+'-dvn-mint'];ow='0x'+ec(a,CD('owner()'))[-40:];p=ec(a,CD('peers(uint32)',e));cl=ec(a,CD('setPeer(uint32,bytes32)',e,b'\0'*32),ow);no=ec(a,CD('setPeer(uint32,bytes32)',e,b'\0'*32),'0x'+'11'*20)
    th=ec(ow,CD('getThreshold()'));code=rpc('eth_getCode',[ow,B0]);dl='0x'+ec(EP,CD('delegates(address)',a))[-40:]
    imp=rpc('eth_getStorageAt',[a,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc',B0]);imp='0x'+imp[-40:] if int(imp,16) else a
    line=None
    r=es(1,module='contract',action='getsourcecode',address=imp)[0];src=r['SourceCode']
    files={}
    if src.startswith('{{'): files={k:v['content'] for k,v in json.loads(src[1:-1])['sources'].items()}
    elif src.startswith('{'): files={k:v['content'] for k,v in json.loads(src).items()}
    else: files={r['ContractName']+'.sol':src}
    for f,c in files.items():
        for i,l in enumerate(c.split('\n'),1):
            if 'revert NoPeer(' in l: line=(f,i,l.strip())
    out[w]=dict(a=a,e=e,owner=ow,peer=p,close=cl,other=no,thr=th[-4:],code=len(code)//2,delegate=dl,imp=imp,line=line);print(w,json.dumps(out[w]),flush=True)
    if 'fxrp' in w or 'oadapter' in w:
        for f,c in files.items():
            for i,l in enumerate(c.split('\n'),1):
                if re.search(r'limitWindow|window|24 hours|1 days',l) : print('   ',f[-40:],i,l.strip()[:110])
json.dump(out,open('pre.json','w'))
