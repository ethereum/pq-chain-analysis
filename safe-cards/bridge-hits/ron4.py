import json,urllib.request,time
from eth_abi import encode,decode
from eth_utils import keccak
w='0xd7d870220a28d01f2fe914f06f0418c8bbe7b261';MC='0xca11bde05977b3631167028862be2a173976ca11';CODE=open('/tmp/mc3.hex').read().strip()
TK={'WETH':'0xc99a6a985ed2cac1ef41640596c5a5f9f4e19ef5','USDC':'0x0b7007c13325c48911f73a2dad5fa5dcbf808adc','AXS':'0x97a9107c1793bc407d6f527b77e7fff4d812bece','SLP':'0xa8754b9fa15fc18bb59458815510e40a12cd2014'}
def r(m,p):
    for k in range(60):
        try:
            d=json.load(urllib.request.urlopen(urllib.request.Request('https://ronin-mainnet.gateway.tatum.io',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'curl/8'}),timeout=40))
            if 'error' in d: raise SystemExit(str(d)[:300])
            time.sleep(12);return d['result']
        except SystemExit: raise
        except Exception as x: time.sleep(13)
    raise SystemExit('dead')
def S(b):
    c=[(t,True,keccak(text='balanceOf(address)')[:4]+encode(['address'],[w])) for t in TK.values()]
    x=r('eth_call',[{'to':MC,'data':'0x'+(keccak(text='aggregate3((address,bool,bytes)[])')[:4]+encode(['(address,bool,bytes)[]'],[c])).hex()},hex(b),{MC:{'code':CODE}}])
    o=decode(['(bool,bytes)[]'],bytes.fromhex(x[2:]))[0];return [int.from_bytes(y[1],'big') if y[0] else 0 for y in o]
N=lambda b:int(r('eth_getTransactionCount',[w,hex(b)]),16)
if __name__=='__main__':
    KN={9179184:[9178932,9178936,9178973,9179035,9179108],10314942:[10314867,10314879,10314906],10625358:[10624218]}
    for last,kn in KN.items():
        a=last-201600;na,nl=N(a),N(last-1);print('== week',a,last,'nonce',na,nl,'known',len(kn),flush=True);o=list(kn)
        # the transactions not yet known lie before the first known one
        lo=a;nf=N(kn[0]-1);cur=na
        while cur<nf:
            x,y=lo,kn[0]-1
            while y-x>1:
                m=(x+y)//2
                if N(m)>cur:y=m
                else:x=m
            o.append(y);print('  tx at',y,flush=True);cur=N(y);lo=y
        o.sort();p=[a]+o+[last]
        for i in range(len(p)-1):
            b,e=p[i],p[i+1]-1
            if e<=b: continue
            u,v=S(b),S(e);print('  quiet' if u==v else '  GAP',b,e,dict(zip(TK,u)) if u==v else {k:(x,y) for k,x,y in zip(TK,u,v) if x!=y},flush=True)
    print('RDONE',flush=True)
