# snd.py: sender named inside the delivery transaction: Wormhole NTT, CCIP, and LayerZero Scan
from rc import *
def words(h):
  t=rpc('eth_getTransactionByHash',[h])['input'][2:];return t
def sender(h,owner,ch=None):
  t=words(h);o=owner[2:].lower()
  i=t.find('994e5454')
  if i>68: return 'NTT','0x'+t[i-4-40:i-4],o==t[i-4-40:i-4]
  w=[t[8+k:8+k+64] for k in range(0,len(t)-8,64)]
  pos=[k for k,x in enumerate(w) if x.endswith(o) and x[:24]=='0'*24]
  ad=[x[24:34] for x in w if x[:24]=='0'*24 and x[24:30].strip('0') and int(x,16)>2**120]
  return 'words',len(w),pos,ad[:14]
if __name__=='__main__':
  D=json.load(open('inflow.json'))
  for k in D:
    if not any(i in k for i in sys.argv[1:]): continue
    print('##',k)
    for p,b,v,f,h,s in D[k]:
      if f[:10] in('0xa586a732','0xcc40a491','0x4f285bbc','0x556790e9','0x00000000','0x120391e1','0x87b65c4a'): print('  ',b,int(v),s,f[:10],h[:12],sender(h,p))
