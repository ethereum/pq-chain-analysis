# for each minter with originals locked at home: which of Ethereum's other routes also lead there
import json,sys,re
from home10 import rpc,cd as CD,H as HH
import lib7
from lib7 import mc,ad
M=json.load(open('../c7391/lzm.json'));R={}
for k,v in M.items():
    for d in v.get('deployments',[]) or []:
        if str(d.get('version'))=='2' and d.get('eid') and 30000<int(d['eid'])<40000: R[int(d['eid'])]=(k,[r['url'] for r in v.get('rpcs') or [] if r.get('url')])
PUB={30102:'https://bsc-dataseed.binance.org',30184:'https://mainnet.base.org',30110:'https://arb1.arbitrum.io/rpc',30106:'https://api.avax.network/ext/bc/C/rpc',30109:'https://polygon-bor-rpc.publicnode.com',30111:'https://mainnet.optimism.io',30295:'https://flare-api.flare.network/ext/C/rpc',30367:'https://rpc.hyperliquid.xyz/evm',30280:'https://evm-rpc.sei-apis.com',30302:'https://peaq.api.onfinality.io/public'}
def urls(e): return ([PUB[e]] if e in PUB else [])+R.get(e,('?',[]))[1]
def call(e,a,s,*v):
    for u in urls(e)[:6]:
        r=rpc(u,'eth_call',[{'to':a,'data':CD(s,*v)},'latest'])
        if 'result' in r: return r['result']
        if 'revert' in str(r.get('error')): return None
    return 'NO'
C=lambda s,*v:bytes.fromhex(CD(s,*v)[2:])
# card, home eid, home contract
L=[('bitwayoft-3a63de35',30102),('wolf-044fe338',30110),('fxrpoft-ce6170ea',30295),('vatreniethereumoft-4cda244c',30109),('wfraxtokenoftupgradeable-04acaf8d',30255),('bridgedgensyntokenmintburnoftadapter-44a39b6b',30412),('bridgedfp-d34a99bc',30184),('peaqoft-1eef2089',30302),('oadapter-ffc10029',30110),('oftimplementation-bdf43eca',30280),('pudgypenguinsoft-6418c0dd',30168),
('zerogravityoft-4b948d64',30388),('somniaoft-1b0f6590',30380),('vana-7ff7fa94',30330),('aixbtoft-0d37af9d',30184),('myoft-bf59dbc1',30184),('remotecatoft-d3e53499',30339),('silenciooft-7fa16ced',30302),('ofttoken-84eaac1b',30381),
('fartokenoft-f9fa60ef',30109),('flowmintburnoftadapter-c1b45896',30336),('katoftupgradeable-8f051ca7',30375),('myoft-911eb8e7',30359),('myoft-0a9e3dde',30168),('usduc-ecedb6f8',30168),('xavier-69b1ac63',30168)]
ids=sorted(R);B=lib7.hex if 0 else None
for w,h in L:
    if len(sys.argv)>1 and not any(x in w for x in sys.argv[1:]): continue
    import glob
    s=open(glob.glob(f'/home/user/wcap/findings/{w}-dvn-mint.md')[0]).read();a=re.search(r'address: ["\']?(0x[0-9a-f]{40})',s)[1];lib7.B=hex(int(re.search(r'(?m)^block: (\d+)',s)[1]))
    r=[]
    for i in range(0,len(ids),150): r+=mc([(a,C('peers(uint32)',e)) for e in ids[i:i+150]])
    P={e:x[1].hex() for e,x in zip(ids,r) if x[0] and len(x[1])==32 and int.from_bytes(x[1],'big')}
    hp=P.get(h);ev=hp and hp.startswith('0'*24);H='0x'+hp[24:] if ev else hp;o=[]
    for e,p in P.items():
        if e==h: continue
        back=call(h,H,'peers(uint32)',e) if ev else 'home not EVM'
        q=call(e,'0x'+p[24:],'peers(uint32)',h) if p.startswith('0'*24) else 'not EVM'
        q1=call(e,'0x'+p[24:],'peers(uint32)',30101) if p.startswith('0'*24) else 'not EVM'
        f=lambda z:z if z in('NO','not EVM','home not EVM') else ('none' if not z or int(z,16)==0 else z[2:])
        b,c,d=f(back),f(q),f(q1);ok=lambda z,t:True if z==t else z if z in('NO','not EVM','home not EVM') else False
        o.append((e,R[e][0],'home accepts',ok(b,p),'sends home',ok(c,hp),'takes from Ethereum',ok(d,a[2:].rjust(64,'0'))))
    own=call(h,H,'owner()') if ev else None
    print('==',w,'peers',len(P),'home',h,R[h][0],'home owner',own and own[-40:]);[print('    ',*z) for z in o];sys.stdout.flush()
