from fin2 import *
import urllib.request
def rpc(m,*p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=60)).get('result')
PX.setdefault('ae7ab965',(1533,18))
IN=collections.defaultdict(lambda:collections.defaultdict(float))
for l in open('oin.txt'):
    p=l.split()
    if len(p)==5 and p[2] in PX: pr,d=PX[p[2]];IN['0x'+p[0]]['0x'+p[1]]+=float(p[4])/10**d*pr
KC=json.load(open('kc.json')) if os.path.exists('kc.json') else {}
def info(a):
    if a not in KC:
        c=rpc('eth_getCode',a,hex(26738500));n=int(rpc('eth_getTransactionCount',a,hex(26738500)),16)
        KC[a]=[(len(c)-2)//2,n,c[2:66]];json.dump(KC,open('kc.json','w')) if len(KC)%25==0 else None
    return KC[a]
res={}
for s in sorted(R):
    if s[2:10] in HELP or R[s][4]!='candidate': continue
    e=ev(s);v,_,_2=verdict(e)
    if v!='operator': continue
    mine=set(O[s])|e['acc']|{s};L=[]
    for o in mine-{s}:
        pay=F[s][o][0] if o in F[s] else 0
        if pay<.005*e['T']: continue
        for p,x in IN[o].items():
            if p in mine or x<.005*e['T']: continue
            z,n,h=info(p)
            if z not in(0,23) and not(z in(170,171)): continue
            if n>30000: continue
            L.append((min(x,pay),p,o,n,z))
    L.sort(reverse=True);res[s]=[(x,p,o,n) for x,p,o,n,z in L]
    if L: print(s[2:10],'T',round(e['T']/1e3),[(p[2:10],round(x/1e3),f'n{n}',o[2:8]) for x,p,o,n,z in L[:8]],flush=True)
    else: print(s[2:10],'clean',flush=True)
json.dump(KC,open('kc.json','w'));json.dump(res,open('pt.json','w'))
