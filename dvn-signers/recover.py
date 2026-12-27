# other chains' copies of the two verifiers: which signers signed their execute calls
import sys,os,json,time,urllib.request,urllib.parse
from eth_utils import keccak; from eth_abi import decode,encode
from eth_account import Account; from eth_account.messages import encode_defunct
K=os.environ['ETHERSCAN_API_KEY']
def es(ch,**k):
    for _ in range(5):
        try:
            q=json.load(urllib.request.urlopen('https://api.etherscan.io/v2/api?'+urllib.parse.urlencode(dict(chainid=ch,apikey=K,**k)),timeout=40))
            if q['status']=='1' or 'No trans' in q.get('message',''): return q['result']
            e=str(q)[:150]
        except Exception as x: e=type(x).__name__
        time.sleep(1.5)
    return 'ERR '+e.replace(K,'K')
SEL=keccak(text='execute((uint32,address,bytes,uint256,bytes)[])')[:4].hex()
print(SEL)
for n,sg,L in (('zenrock','0xc242767d8a3d40330db0defec1da5c99bd6b43f4',[(42161,'0x3b65e87e2a4690f14cae0483014259ded8215adc'),]),
 ('omnicat','0x01cfa8370321cf152aa764331f27d9510531193d',[(42161,'0xd1c70192cc0eb9a89e3d9032b9facab259a0a1e9'),])):
    for ch,a in L:
        r=es(ch,module='account',action='txlist',address=a,startblock=0,endblock=999999999,page=1,offset=50,sort='asc'); time.sleep(.4)
        if isinstance(r,str): print(n,ch,a[:10],r); continue
        sigs={}
        for t in r:
            sigs[t['input'][:10]]=sigs.get(t['input'][:10],0)+1
        print(n,ch,a[:10],len(r),sigs,'signer in ctor',any(sg[2:] in t['input'] for t in r))
        for t in r:
            if t['input'][2:10]==SEL:
                P=decode(['(uint32,address,bytes,uint256,bytes)[]'],bytes.fromhex(t['input'][10:]))[0]
                for v,tg,cd,ex,s in P[:1]:
                    h=keccak(v.to_bytes(4,'big')+bytes.fromhex(tg[2:])+ex.to_bytes(32,'big')+cd)
                    print('   ',t['hash'],[Account.recover_message(encode_defunct(h),signature=s[i:i+65]).lower() for i in range(0,len(s),65)]); 
                pass
