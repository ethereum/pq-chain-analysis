import json,urllib.request,base64
AL='123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz'
def b58(b):
    n=int.from_bytes(b,'big');o=''
    while n: n,r=divmod(n,58);o=AL[r]+o
    return '1'*(len(b)-len(b.lstrip(b'\0')))+o
def acc(k):
    r=json.load(urllib.request.urlopen(urllib.request.Request('https://api.mainnet-beta.solana.com',json.dumps(dict(jsonrpc='2.0',id=1,method='getAccountInfo',params=[k,{'encoding':'base64'}])).encode(),{'content-type':'application/json'}),timeout=20));return r['result']['value']
O=json.load(open('/tmp/rem.json'))
for k,v in O.items():
    for c,P,T in v:
        if c==124615329519749607:
            p=b58(bytes.fromhex(P[-1]));t=b58(bytes.fromhex(T)) if len(T)==64 else T
            a=acc(p);print(k,'pool',p,'token',t)
            if a:
                d=base64.b64decode(a['data'][0]);print('  prog',a['owner'],len(d))
                off=8+1+32+32+1+32+32
                print('  mint',b58(d[41:73]),'owner',b58(d[off:off+32]),'proposed',b58(d[off+32:off+64]),'rla',b58(d[off+64:off+96]))
