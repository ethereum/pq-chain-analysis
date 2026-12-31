# codes, tx senders and payer-Safe owners needed by fin3
import json,os,collections,urllib.request
from an import *
def rpc(m,*p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=60)).get('result')
Q=json.load(open('px3.json'));Q['0x1a88df1cfe15af22b3c4c783d4e6f7f9e0c1885d']=[1.0,18,'stkGHO','x'];Q['0x04c154b66cb340f3ae24111cc767e0184ed00cc6']=[1533.7,18,'pxETH','x'];Q.pop('0xcea18a8752bb7e7817f9ae7565328fe415c0f2ca',None);json.dump(Q,open('px3.json','w'))
C2=json.load(open('codes2.json')) if os.path.exists('codes2.json') else {}
Z=json.load(open('zs.json')) if os.path.exists('zs.json') else {}
def tx(h):
    if h not in Z:
        x=rpc('eth_getTransactionByHash',h);Z[h]=[x['from'],x['to'] or '',x['input'][:10]]
    return Z[h]
B=hex(26738500)
for l in open('more.txt'):
    p=l.split()
    if len(p)!=7 or '0x'+p[4] not in Q: continue
    pr,d=Q['0x'+p[4]][:2];v=float(p[6])/10**d*pr
    if v<10000: continue
    if p[2][0]=='Z': tx('0x'+p[2][1:])
    elif '0x'+p[2] not in C and '0x'+p[2] not in C2:
        c=rpc('eth_getCode','0x'+p[2],B);C2['0x'+p[2]]=[(len(c)-2)//2,c[2:130]]
json.dump(C2,open('codes2.json','w'))
# old mint list again, now with the tx target
J=[]
for l in open('un2.txt'):
    if len(l.split())!=5: continue
    s,c,t,n,v=l.split()
    if c[0]=='Z' and t in PX: J.append(['0x'+s,'0x'+c[1:],float(v)/10**PX[t][1]*PX[t][0],t])
for l in open('un.txt'):
    p=l.split()
import glob
for f in glob.glob('es/*.json'):
    if 'res.json' in f: continue
    d=json.load(open(f));s=d['s'];own={t['hash'] for t in d['tokentx'] if t['from']==s}
    for t in d['tokentx']:
        t8=t['contractAddress'][2:10]
        if t['to']==s and not int(t['from'],16) and t['hash'] not in own and t8 in PX: J.append([s,t['hash'],int(t['value'])/10**PX[t8][1]*PX[t8][0],t8])
seen=set();K=[]
for j in J:
    if j[2]<10000: continue
    k_=(j[0],j[1],j[3],round(j[2]))
    if k_ in seen: continue
    seen.add(k_);tx(j[1]);K.append(j)
json.dump(K,open('mints.json','w'));json.dump(Z,open('zs.json','w'))
SO=json.load(open('safeown.json')) if os.path.exists('safeown.json') else {}
for s in R:
    T=N[s]['i']+N[s]['ot']
    for a,x in F[s].items():
        if kind(a)=='safe' and a not in SO and x[0]-x[1]>.005*max(T,1):
            r=rpc('eth_call',{'to':a,'data':'0xa0e67e2b'},B);SO[a]=['0x'+r[2+128+i*64+24:2+128+i*64+64] for i in range(int(r[66:130],16))] if r and len(r)>130 else []
json.dump(SO,open('safeown.json','w'));print('PREDONE',len(K),len(C2),len(SO))
