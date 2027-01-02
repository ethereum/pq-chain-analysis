from ext import *
import re
U='http://127.0.0.1:8546/v4'
def rpc(m,p): return web(U,{'jsonrpc':'2.0','id':1,'method':m,'params':p}).get('result')
def show(h):
    t=rpc('eth_getTransactionByHash',[h]);r=rpc('eth_getTransactionReceipt',[h]);i=bytes.fromhex(t['input'][2:])
    print('##',h[:12],'from',t['from'],'to',t['to'],'val',int(t['value'],16)/1e18,t['input'][:10],len(i));print('  ascii',[x for x in re.findall(r'[ -~]{6,}',i.decode('latin1'))][:6])
    for l in r['logs'][:14]: print('   ',l['address'][:10],l['topics'][0][:10],[z[-40:][:8] for z in l['topics'][1:]],l['data'][2:66].lstrip('0')[:20],[x for x in re.findall(r'[ -~]{8,}',bytes.fromhex(l['data'][2:]).decode('latin1'))][:2])
if __name__=='__main__':
  D=json.load(open('inflow.json'));k=next(x for x in D if sys.argv[1] in x)
  for p,b,v,f,h,s in D[k]:
    if any(h.startswith(z) or f.startswith(z) for z in sys.argv[2:]): print(p[:10],b,int(v),s,f[:10]);show(h)
