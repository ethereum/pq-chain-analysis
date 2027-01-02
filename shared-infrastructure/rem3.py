exec(open('rem2.py').read().split("O=json.load")[0])
src=open('read.py').read();exec(src[:src.index("R={r['f']")])
def raw(u,to,d):
    for i in range(3):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps(dict(jsonrpc='2.0',id=1,method='eth_call',params=[{'to':to,'data':'0x'+d.hex()},'latest'])).encode(),{'content-type':'application/json','user-agent':'Mozilla/5.0'}),timeout=12));return r.get('result')
        except Exception as e: pass
A=lambda x:'0x'+x[-40:] if x and len(x)==66 else None
# routers of 2.0 pools
for n,p in (('Berachain','0x57baee98'),('Ink','0x6608920e'),('Rootstock','0xaf44a593'),('Soneium','0xfcec3b6c'),('Sei','0x0dd6b1ff'),('BOB','0x125a84d6'),('Monad','0x4a145720')):
    u=[v[1] for v in R.values() if v[0]==n][0];full=['0x'+x[1][-1] for v in json.load(open('/tmp/rem.json')).values() for x in v if x[1] and ('0x'+x[1][-1]).startswith(p)][0]
    dc=raw(u,full,s('getDynamicConfig()'));rt='0x'+dc[26:66] if dc and len(dc)>66 else None
    print(n,A(raw(u,full,s('owner()'))),'router',rt,A(raw(u,rt,s('owner()'))) if rt else None, bytes.fromhex((raw(u,rt,s('typeAndVersion()')) or '0x')[2:])[64:90] if rt else None)
b=26738500
for nm,tok,offs in (('ba0e1c1f','0x325dc9ebcec31940c658acaca45f8293418d811e',['0x7afe7088aff57173565f4b034167643aa8b9171c','0xefc4a18af59398ff23bfe7325f2401ad44286f4d']),('057152db','0xb2f30a7c980f052f02563fb518dcc39e6bf38175',['0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7'])):
    for o in offs:
        m=multi([(o,s('getStaticConfig()')),(o,s('getSupportedTokens()'))],b);cs=decode(['address','uint64','uint64','address'],m[0][1][:128]);sel=cs[2];on=cs[3]
        u=R[sel][1];st={'0x325dc9ebcec31940c658acaca45f8293418d811e':None}
        # source token: same address assumed for solv? search
        for t in [tok]+([x for x in ['0xb2f30a7c980f052f02563fb518dcc39e6bf38175']]):
            p=A(raw(u,on,s('getPoolBySourceToken(uint64,address)')+encode(['uint64','address'],[5009297550715157269,t])))
            print(nm,R[sel][0],'ramp',on[:10],t[:10],p, A(raw(u,p,s('owner()'))) if p else None,'tok owner',A(raw(u,t,s('owner()'))))
