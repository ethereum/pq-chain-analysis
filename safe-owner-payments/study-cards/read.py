# reading of who paid in for the 21 study cards on both lists (#6921): every token the Safe received, priced by DefiLlama at the block
import sys,json,urllib.request,time;sys.path.insert(0,'/tmp/w14/sf');sys.path.insert(0,'/tmp/w14/fl')
import whose as W
from whose import *
K='ee136c03 7ee29373 2bf916f8 68a99f89 9fc3dc01 d67f25ef 245cc372 f20b3387 e40d278a 96f49d0e 29065a4c a99f29a2 2291f52b 8180d59b 0632dcc3 507b3f6d 705199fe 56e60979 81ad394c db6e9e73 9e475717'.split()
gt={r['s'][2:10]:r for r in json.load(open('/tmp/w14/pos/gt.json'))};PF='/tmp/w14/sf/llama21.json'
LL=json.load(open(PF)) if __import__('os').path.exists(PF) else {}
def llama(L):
    L=[t for t in L if t not in LL]
    for i in range(0,len(L),60):
        u='https://coins.llama.fi/prices/historical/1798577879/'+','.join('ethereum:'+t for t in L[i:i+60])+'?searchWidth=12h'
        r=json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'curl/8'}),timeout=60))['coins']
        for t in L[i:i+60]: x=r.get('ethereum:'+t);LL[t]=[x['price'],x.get('decimals',18),x.get('symbol','?')] if x and x.get('confidence',1)>=.8 else None
        json.dump(LL,open(PF,'w'));time.sleep(1)
def own(a):
    r=rr('eth_call',[{'to':a,'data':'0xa0e67e2b'},B]) or '0x';r=r[2:]
    try: return ['0x'+r[128+64*i+24:192+64*i] for i in range(int(r[64:128],16))] if len(r)>=192 else []
    except Exception: return []
thr=lambda a:int(rr('eth_call',[{'to':a,'data':'0xe75235b8'},B]) or '0x0',16)
CS='0x5f5b3681101560145780353b81526020016001565b365ff3'
def warm(L):
    L=[a for a in dict.fromkeys(L) if a and a not in W.CD]
    for i in range(0,len(L),800):
        c=L[i:i+800];r=rr('eth_call',[{'to':'0x00000000000000000000000000000000c0de5123','data':'0x'+''.join(a[2:].rjust(64,'0') for a in c),'gas':'0x10000000'},B,{'0x00000000000000000000000000000000c0de5123':{'code':CS}}])[2:]
        for j,a in enumerate(c): z=int(r[64*j:64*j+64],16);W.CD[a]=0 if z==23 else z
_w=warm
def warm(L):
    _w(L);C=[a for a in dict.fromkeys(L) if W.CD.get(a) and a not in W.AT_]
    r=mc([(a,dd('b16a19de')) for a in C]) if C else []
    for a,x in zip(C,r): W.AT_[a]=[a] if x[0] and len(x[1])==64 else []
OUT='/tmp/w14/sf/w21.json';R=json.load(open(OUT)) if __import__('os').path.exists(OUT) else {}
m=lambda v:f'{v/1e6:.2f}M'
if __name__=='__main__':
    for p in sys.argv[1:] or K:
        if p in R and not sys.argv[1:]: continue
        g=gt[p];s=g['s'];o=own(s);J['S'][s]=dict(a=s,usd=g['miss']+g['seen']-g['debt'],o=o)
        try:
            for a in [s]+o:
                llama(sorted({t['contractAddress'].lower() for t in tx('tokentx',a)}))
            for t,x in LL.items():
                if x and t not in P: P[t]=(x[0],x[1],x[2])
            for a in [s]+o: warm([x for f,t,*_ in money(a) for x in(f,t)])
            e=read(s)
        except Exception as ex: print(p,'ERR',type(ex).__name__,str(ex)[:200],flush=True);continue
        e['s']=s;e['o']=o;e['th']=thr(s);R[p]=e
        e['safes']={a:(own(a),thr(a)) for _,a in e['top'] if int(a,16) and code(a) in range(100,400)}
        json.dump(R,open(OUT,'w'))
        print(p,e['v'] or 'open',e['why'],'H',m(e['H']),'own',m(e['I']),'-',m(e['U']),'T',m(e['T']),'fund',[(a[:10],m(v)) for v,a in e['fund']],'other',m(e['ot']),[(a[:10],m(v),e['codes'][a],nonce(a),('SAME' if set(e['safes'].get(a,([],0))[0])==set(o) else '')) for v,a in e['top']],'pass',m(e['P']),[(a[:10],m(v),nonce(a)) for v,a in e['ps']],flush=True)
    print('DONE')
