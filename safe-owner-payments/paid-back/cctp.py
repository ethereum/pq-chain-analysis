# sender named in Circle's message: v2 MintAndWithdraw tx -> MessageReceived(caller,sourceDomain,nonce,sender,...,messageBody); body v2: version4 burnToken32 recipient32 amount32 messageSender32
import sys;sys.path.insert(0,'/tmp/w14/apos')
from lib import rr
def msg(h):
    o=[]
    for l in rr('eth_getTransactionReceipt',[h])['logs']:
        if l['address'].lower() in('0x81d40f21f12a8f0e3252bccb954d722d4c464b64','0x0a992d191deec32afe36203ad87d7d289a738f81'):
            t=l['data'][2:];v2=l['address'].lower().startswith('0x81d4')
            for off in range(0,len(t)-520,2):
                if t[off:off+8] in('00000000','00000001') and False: pass
            # body is last dynamic bytes
            w=[t[i:i+64] for i in range(0,len(t),64)];n=len(w)
            i=int(w[2],16)//32
            try: ln=int(w[i],16);b=t[(i+1)*64:(i+1)*64+2*ln]
            except Exception: b=''
            o.append(dict(v2=v2,dom=int(w[0],16),amount=int(b[136:200],16)/1e6 if b else None,recipient=b[72:136],sender=b[200:264]))
    return o
if __name__=='__main__':
    for h in sys.argv[1:]: print(h[:12],msg(h))
