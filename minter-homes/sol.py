import json,urllib.request,base64,time
AL='123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz'
def b58(b):
    n=int.from_bytes(b,'big');s=''
    while n: n,r=divmod(n,58);s=AL[r]+s
    return '1'*(len(b)-len(b.lstrip(b'\0')))+s
def rpc(m,p,u='https://api.mainnet-beta.solana.com'):
    for i in range(4):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'x'}),timeout=15)).get('result')
        except Exception as e: er=e;time.sleep(2)
    return {'err':str(er)}
P=json.load(open('peers.json'))
for w in P:
    h=P[w].get('30168')
    if not h: continue
    a=b58(bytes.fromhex(h));r=rpc('getAccountInfo',[a,{'encoding':'base64'}]);v=(r or {}).get('value')
    if not v: print(w,a,r);continue
    d=base64.b64decode(v['data'][0]);mint=b58(d[17:49]);esc=b58(d[49:81]);t=d[8]
    s=rpc('getTokenSupply',[mint]);e=rpc('getTokenAccountBalance',[esc])
    print(w,a,'owner program',v['owner'],'len',len(d),'type',t,'(0 mints, 1 locks)','mint',mint,'supply',((s or {}).get('value') or {}).get('uiAmountString'),'escrow',esc,((e or {}).get('value') or {}).get('uiAmountString') if isinstance(e,dict) else e)
