# the EIP-1967 beacon slot of every EigenPod with validators, at the cards' block
import json,time,urllib.request,subprocess,os,sys
from PIL import Image
raw=Image.open('pods.png').convert('L').tobytes(); P=[(('0x'+raw[i:i+20].hex()),int.from_bytes(raw[i+20:i+28],'big'),int.from_bytes(raw[i+28:i+32],'big')) for i in range(0,563*32,32)]
assert len({p[0] for p in P})==563; print(sum(p[1] for p in P)/1e9,sum(p[2] for p in P),flush=True)
B=26740000; S='0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'; out='eigenpods.tsv'
def rp(m,p):
    for t in range(8):
        try: return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/s4338',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=60))['result']
        except Exception: time.sleep(2)
with open(out,'w') as f:
    f.write('address\tvalidators\tbalance_gwei\tbeacon_slot\n')
    for i,(a,e,n) in enumerate(P):
        v=rp('eth_getStorageAt',[a,S,hex(B)]); f.write(f'{a}\t{n}\t{e}\t{v}\n'); f.flush()
print('END')
