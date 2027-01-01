# every owner ever removed from a tested wallet, from its own events -> c_former.json {wallet: {owner: [[added block or 0, removed block], ...]}}
import sys,json,os;sys.path[:0]=['/tmp/w14/fl']
import es
AO='0x9465fa0c962cc76958e6373a993326400c1c94f8be2fe3a952adfa7f60b2ea26';RO='0xf8d49fc529812e9a7c5c50e69c20f0dccc0db8fa95c98bc58cc9a4f1c1299eaf';MA='0xf39e6e1eb0edcf53c221607b54b00cd28f3196fed0a24994dc308b8f611b682d';MR='0x8001553a916ef2f495d26a907cc54d96ed840d7bda71e73194bf5a9df7a76b90'
H=json.load(open('/tmp/w14/pay/held.json'));CS=json.load(open('/tmp/w14/cset.json'));F='/tmp/w14/pay/c_former.json';R=json.load(open(F)) if os.path.exists(F) else {}
def ev(a,t):
    o=[]
    for z in es.q(module='logs',action='getLogs',address=a,topic0=t,fromBlock=0,toBlock=26738500,page=1,offset=1000):
        o.append((int(z['blockNumber'],16),'0x'+(z['topics'][1] if len(z['topics'])>1 else z['data'])[-40:].lower()))
    return o
def hist(a,multi=False):
    ad=sorted(ev(a,MA if multi else AO));rm=sorted(ev(a,MR if multi else RO));out={}
    for b,o in rm:
        p=[x for x,y in ad if y==o and x<=b];out.setdefault(o,[]).append([max(p) if p else 0,b])
    return out
if __name__=='__main__':
    for a in (sys.argv[1:] or [CS[n]['a'] for n in H]):
        if a in R and not sys.argv[1:]: continue
        R[a]=hist(a)
        if R[a]: print(a,{k[:10]:v for k,v in R[a].items()},flush=True)
        json.dump(R,open(F,'w'))
    print('END')
