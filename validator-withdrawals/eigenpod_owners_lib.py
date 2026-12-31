import os,json,urllib.request,csv,collections
def rpc(m,*p):
    for _ in range(4):
        try:
            j=json.load(urllib.request.urlopen(urllib.request.Request(os.environ['ETH_RPC_URL'],json.dumps({"jsonrpc":"2.0","id":1,"method":m,"params":p}).encode(),{"Content-Type":"application/json"}),timeout=90))
            if 'result' in j: return j['result']
            err=j['error']
        except Exception as e: err=e
    return None
B=hex(26740000)
body=bytes.fromhex('5f5b36811015')+b'\x60\x00\x57'+bytes.fromhex('80358 03b'.replace(' ',''))+bytes.fromhex('8260021b52')+bytes.fromhex('60605f')+bytes.fromhex('8360021b602001')+bytes.fromhex('833c50602001600156')
end=len(body); body=body[:7]+bytes([end])+body[8:]; CODE='0x'+(body+bytes.fromhex('5b3660021b5ff3')).hex()
X='0x00000000000000000000000000000000000a77ac'
def codes(A,B=B):
    out={}
    for i in range(0,len(A),300):
        a=A[i:i+300]; r=rpc('eth_call',{'to':X,'data':'0x'+''.join(x[2:].rjust(64,'0') for x in a)},B,{X:{'code':CODE}})[2:]
        for j,x in enumerate(a): q=r[j*256:j*256+256]; n=int(q[:64],16); out[x]=(n,q[64:64+2*min(n,96)])
    return out
pad=lambda x:hex(x)[2:].rjust(64,'0')
def multi(calls,B=B):
    res=[]
    for i in range(0,len(calls),200):
        cs=calls[i:i+200]; el=[];off=[];o=len(cs)*32
        for to,d in cs:
            d=d[2:];L=len(d)//2; e=to[2:].rjust(64,'0')+pad(1)+pad(96)+pad(L)+d.ljust((L+31)//32*64,'0'); off.append(o); el.append(e); o+=len(e)//2
        r=rpc('eth_call',{'to':'0xca11bde05977b3631167028862be2a173976ca11','data':'0x82ad56cb'+pad(32)+pad(len(cs))+''.join(map(pad,off))+''.join(el)},B)[2:]
        w=lambda k:int(r[k*2:k*2+64],16); base=64
        for k in range(len(cs)):
            p=base+w(base+32*k); ok=w(p); q=p+w(p+32); L=w(q); res.append(r[(q+32)*2:(q+32+L)*2] if ok else None)
    return res
