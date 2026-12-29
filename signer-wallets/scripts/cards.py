import sys,subprocess;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from node import *
import yaml
B=26732540
def cast(*a): return subprocess.run(['cast',*a],capture_output=True,text=True,check=True).stdout.strip()
def addr(k): return cast('wallet','address','--private-key','0x'+f'{k:064x}').lower()
def sign(k,h): return bytes.fromhex(cast('wallet','sign','--no-hash','--private-key','0x'+f'{k:064x}','0x'+h.hex())[2:])
W=lambda x:x.to_bytes(32,'big')
def seq(calls,final):
    """code that makes each call (revert bubbles up), then returns one word from the final call"""
    def build(off0):
        out=b'';off=off0
        for i,(to,b) in enumerate(calls+[final]):
            last=i==len(calls);n=len(b).to_bytes(3,'big')
            c=b'\x62'+n+b'\x62'+off.to_bytes(3,'big')+b'\x5f\x39'+(b'\x60\x20' if last else b'\x5f')+b'\x5f\x62'+n+b'\x5f\x5f\x73'+bytes.fromhex(to[2:])+b'\x5a\xf1'
            ok=len(out)+len(c)+4+7
            c+=b'\x62'+(ok+0).to_bytes(3,'big')+b'\x57'+b'\x3d\x5f\x5f\x3e\x3d\x5f\xfd\x5b'
            # dest = position of the last byte
            p=len(out)+len(c)-1;c=c[:-8-1-3]+p.to_bytes(3,'big')+c[-9:]
            out+=c;off+=len(b)
        return out+b'\x60\x20\x5f\xf3'
    n=len(build(0));return '0x'+(build(n)+b''.join(b for _,b in calls+[final])).hex()
def ec(to,data,ov=None,fr=None):
    t={'to':to,'data':data}
    if fr:t['from']=fr
    try:return rpc('eth_call',[t,hex(B)]+([ov] if ov else []))
    except RuntimeError as e:return 'ERR '+str(e)
cd=lambda s,types,v:bytes.fromhex(sel(s))+encode(types,v)
