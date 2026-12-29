"""Send one call from many callers: accounts in one batch, contracts one by one, so that no implementation's code is replaced by the helper."""
import scan
from node import codes
def run(H,t,d,b):
    """d: 0x calldata; returns [(ok, returned bytes)] in H's order"""
    H=list(H);cd=codes(H,b);E=[a for a in H if cd[a][0]==0 or cd[a][0]==23];out={}
    for i in range(0,len(E),120):
        P=E[i:i+120];r=scan.multi([(a,'0x'+t[2:]+d[2:]) for a in P],{a:{'code':scan.F_} for a in P},b)
        for a,q in zip(P,r): out[a]=(q[1][0],q[1][1:]) if q[1] else (0,b'?')
    for a in [a for a in H if a not in out][:25]:
        s,w=scan.call(t,d,a,b);w=w.split('|')[0];out[a]=(1,b'') if s=='ok' else (0,bytes.fromhex(w[2:]) if w.startswith('0x') else w.encode())
    return [out.get(a,(0,b'?')) for a in H]
