import json,os,re,sys,collections,urllib.request,time
sys.path.insert(0,'/tmp/w14/apos')
Z='0x'+'0'*40;B=26738500
def rpc(m,p):
    for t in range(4):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'Content-Type':'application/json'}),timeout=60))
            if 'result' in r: return r['result']
            if 'revert' in str(r): return None
        except Exception: pass
        time.sleep(1)
    raise Exception('node')
def cache(fn,k,f):
    p=f'/tmp/w14/pay/c_{fn}.json'
    D=cache.d.setdefault(fn,json.load(open(p)) if os.path.exists(p) else {})
    if k not in D: D[k]=f()
    return D[k]
cache.d={}
def save():
    for fn,D in cache.d.items(): json.dump(D,open(f'/tmp/w14/pay/c_{fn}.json','w'))
def owners(a):
    def f():
        r=rpc('eth_call',[{'to':a,'data':'0xa0e67e2b'},hex(B)])
        if not r or len(r)<130: return []
        n=int(r[66:130],16);return ['0x'+r[130+64*i+24:130+64*i+64] for i in range(min(n,50))]
    return cache('own',a,f)
def price(toks):
    D=cache.d.setdefault('px',json.load(open('/tmp/w14/pay/c_px.json')) if os.path.exists('/tmp/w14/pay/c_px.json') else {})
    L=[t for t in toks if t not in D]
    for i in range(0,len(L),60):
        u='https://coins.llama.fi/prices/historical/1798000000/'.replace('1798000000',str(TS))+','.join('ethereum:'+t for t in L[i:i+60])+'?searchWidth=12h'
        for z in range(4):
            try: r=json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'x'}),timeout=40))['coins'];break
            except Exception as e: time.sleep(3);r={}
        for t in L[i:i+60]:
            c=r.get('ethereum:'+t);D[t]=c['price'] if c and c.get('confidence',1)>=.8 else 0
        time.sleep(.3)
    return D
TS=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16)
C=json.load(open('/tmp/w14/cset.json'));L3=json.load(open('/tmp/w14/fl/l3.json'))
OUT={}
def one(k,c):
    a=c['a'];p=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(p): return
    d=json.load(open(p));tok=[t for t in d['tok'] if int(t['blockNumber'])<=B];note=' '.join(c['n']);txt=c['t']
    ow=set(owners(a));fm=set((L3.get(a) or {}).get('former',{}))-ow
    pref={x for x in re.findall(r'0x[0-9a-f]{8}',note)}
    par={t['from'] for t in tok}|{t['to'] for t in tok}|{t['from'] for t in d['int']+d['tx']}|{t['to'] for t in d['int']+d['tx']}
    named={x for x in par if x[:10] in pref and x!=a}
    PX=price({t['contractAddress'] for t in tok});E=1533.7177
    v=lambda t:int(t['value'])/10**int(t['tokenDecimal'] or 0)*PX.get(t['contractAddress'],0)
    IN=collections.defaultdict(float);OU=collections.defaultdict(float);OT=collections.defaultdict(lambda:collections.Counter());tot=0;M=[]
    for t in tok:
        if v(t)>5e9: continue
        if t['to']==a:
            tot+=v(t)
            if t['from']==Z:
                if v(t)>1000: M.append((v(t),t))
            else: IN[t['from']]+=v(t)
        if t['from']==a: OU[t['to']]+=v(t);OT[t['to']][t['tokenSymbol'][:12]]+=v(t)
    for t in d['int']+d['tx']:
        if t.get('isError')=='1': continue
        x=int(t['value'])/1e18*E
        if t['to']==a: IN[t['from']]+=x;tot+=x
        elif t['from']==a: OU[t['to']]+=x;OT[t['to']]['ETH']+=x
    P=ow|fm|named;fl=[]
    M.sort(key=lambda x:-x[0]);nm=0
    for x,t in [m for m in M if m[0]>.004*tot][:30]:
        h=t['hash'];T=cache('tx',h,lambda:rpc('eth_getTransactionByHash',[h]));s=T['from']
        if s not in P: continue
        r=cache('rc',h,lambda:[(l['topics'][1][26:],l['topics'][2][26:],l['address']) if l['topics'] and l['topics'][0].startswith('0xddf252ad') and len(l['topics'])>2 else ('T',l['topics'][0][:10] if l['topics'] else '',l['address']) for l in rpc('eth_getTransactionReceipt',[h])['logs']])
        gave=int(T['value'],16)>0 or any(q[0]==s[2:] or q[0]==(T['to'] or '0x')[2:] for q in r) 
        selfpaid=any(q[0]==a[2:] for q in r)
        fl.append(dict(v=round(x),h=h,s=s,to=T['to'],sel=T['input'][:10],tok=t['tokenSymbol'],gave=gave,safe_gave=selfpaid,cctp=any(q[1] in('0x8c5261668','0x58200b4c','0xff48c13e','0x1b2a7ff0') for q in r if q[0]=='T')))
    OUT[k]=dict(st=c['st'],w=c['w'],ref=c['ref'],tot=round(tot),own_in=round(sum(IN[o] for o in ow)),own_out=round(sum(OU[o] for o in ow)),named={x:(round(IN[x]),round(OU[x]),'own' if x in ow else 'former' if x in fm else 'named',dict(OT[x].most_common(4))) for x in P if IN[x]+OU[x]>1000},mint=fl,note=note)
for k,c in C.items():
    if c['w'] in('operator','mixed'):
        try: one(k,c)
        except Exception as e: print(k,type(e).__name__,str(e)[:100])
        K_=globals().get('K_',0)+1
        if K_%5==0: save()
json.dump(OUT,open('/tmp/w14/pay/out.json','w'))
print(len(OUT))
bad=[(k,m) for k,o in OUT.items() for m in o['mint'] if not m['gave'] and not m['safe_gave']]
for k,m in bad: print(k,OUT[k]['w'],OUT[k]['st'],m['v'],m['tok'],m['s'][:10],m['to'][:10],m['sel'],m['h'])
