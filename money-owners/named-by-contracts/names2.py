import json,urllib.request,urllib.error,concurrent.futures as cf,os,time
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/v4';B=hex(26740000)
S=json.load(open('s.json'));D=json.load(open('names.json')) if os.path.exists('names.json') else {}
[S.setdefault(k,{}).update({a:1 for a in v}) for k,v in json.load(open('c.json')).items()]
K=sorted((k for k in S if len(S[k])<=20),key=lambda k:k in D)
def src(a):
    if a in D: return
    for k in range(12):
        try:
            d=json.load(urllib.request.urlopen(urllib.request.Request(f'https://sourcify.dev/server/v2/contract/1/{a}?fields=abi,compilation,proxyResolution',headers={'user-agent':'x'}),timeout=40))
            D[a]=[(d.get('compilation') or {}).get('name'),[f['name'] for f in d.get('abi') or [] if f['type']=='function' and not f.get('inputs') and len(f.get('outputs') or [])==1 and f['outputs'][0]['type']=='address'],[i['address'].lower() for i in (d.get('proxyResolution') or {}).get('implementations') or []]];return
        except urllib.error.HTTPError as e:
            if e.code==404: D[a]=[None,[],[]];return
            if e.code==429: time.sleep(65)
        except Exception: pass
        time.sleep(2)
def many(W,t):
    with cf.ThreadPoolExecutor(2) as ex:
        for i,_ in enumerate(ex.map(src,W)):
            if i%300==0: print(t,i,len(W),flush=True);json.dump(dict(D),open('names.json','w'))
many(K,'c');many(sorted({i for k in K for i in D.get(k,[0,0,[]])[2]}),'i');json.dump(D,open('names.json','w'))
Q=[]
for k in K:
    g=set(D.get(k,[0,[],[]])[1])
    for i in D.get(k,[0,[],[]])[2]: g|=set(D.get(i,[0,[],[]])[1])
    Q+=[(k,x) for x in sorted(g)]
print('calls',len(Q),flush=True);O=[]
def agg(L):
    data='0x'+(keccak(text='aggregate3((address,bool,bytes)[])')[:4]+encode(['(address,bool,bytes)[]'],[[(k,True,keccak(text=g+'()')[:4]) for k,g in L]])).hex()
    for t in range(3):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':'0xca11bde05977b3631167028862be2a173976ca11','data':data},B]}).encode(),{'content-type':'application/json'}),timeout=200))
            if 'result' in r: return decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]
        except Exception: time.sleep(2)
    if len(L)>1:
        h=len(L)//2;return list(agg(L[:h]))+list(agg(L[h:]))
    return [(False,b'')]
for i in range(0,len(Q),150):
    for (k,g),(ok,b) in zip(Q[i:i+150],agg(Q[i:i+150])):
        if ok and len(b)==32 and '0x'+b[-20:].hex() in S[k]: O.append([k,g,'0x'+b[-20:].hex()])
json.dump(O,open('get.json','w'));print('NDONE',len(O),flush=True)
