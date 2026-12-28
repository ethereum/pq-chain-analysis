exec(open('/home/user/workspace/repo/.amp/in/orb-backup/d6071/scan.py').read().split("known=set(")[0])
Z='0x'+'0'*40
OUT,_=json.load(open(O+'d6071/newroutes.json')); A=[x['a'] for x in OUT]
S=lambda b:'0x'+b[1][-20:].hex() if b[0] and len(b[1])==32 else None
I=lambda b:int(b[1].hex(),16) if b[0] and len(b[1])==32 else None
q=lambda sel,A:multi([(a,sel) for a in A])
def st(b):
    try: return decode(['string'],b[1])[0][:20] if b[0] else ''
    except Exception: return ''
tok=[S(x) for x in q('0xfc0c546a',A)]; wr=[S(x) for x in q('0x996c6cc3',A)]; ts=[I(x) for x in q('0x18160ddd',A)]; sy=[st(x) for x in q('0x95d89b41',A)]; lb=[S(x) for x in q('0x' + 'fc0c546a',A)]
eth=[int(x[1].hex(),16) if x[0] else 0 for x in multi([(MC,'0x4d2301cc'+a[2:].rjust(64,'0')) for a in A])]
T=[w or t for w,t in zip(wr,tok)]
bal=[I(x) for x in multi([((t if t and t!=Z else a),'0x70a08231'+a[2:].rjust(64,'0')) for t,a in zip(T,A)])]
tsy=[st(x) for x in multi([((t or a),'0x95d89b41') for t,a in zip(T,A)])]
tts=[I(x) for x in multi([((t or a),'0x18160ddd') for t,a in zip(T,A)])]
for x,t,s,y,e,b,z,u in zip(OUT,T,ts,sy,eth,bal,tsy,tts): x.update(token=t,supply=s,sym=y or z,eth=e/1e18,bal=b,tsupply=u)
F=[x for x in OUT if x['eth']>0 or (x['bal'] or 0)>0 and x['token'] or (x['token'] in(None,x['a'],Z) and (x['supply'] or 0)>0)]
json.dump(OUT,open(O+'d6071/newfund.json','w'))
print('found',len(OUT),'with money',len(F))
code=multi([(a,'0x8da5cb5b') for a in A])
for x in OUT:
    m=next(iter(x['hit'])); x['sw']=None
    if x not in F: continue
    d='0x0e72cc06'+m[2:].rjust(64,'0'); o=x['own']
    if o and o!=Z:
        r=rpc('eth_call',{'from':o,'to':x['a'],'data':d},AT); x['sw']='set' if r=='0x' else 'no:'+str(r)[:60]
    else: x['sw']='noowner'
json.dump(OUT,open(O+'d6071/newfund.json','w'))
print(collections.Counter(str(x['sw'])[:30] for x in F))
for x in F: print(x['a'],x['sym'],'eth',round(x['eth'],5),'bal',x['bal'],'sup',x['supply'],'own',(x['own'] or '')[:8],str(x['sw'])[:20],len(x['hit']))
