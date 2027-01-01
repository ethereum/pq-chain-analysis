from shx import *
import json,urllib.request
tk='CCKCKCPHYVXQD4NECBFJTFSCU2AMSJGCNG4O6K4JVRE2BLPR7WNDBQIQ';tm='CC7EVWQR256N5M35573KIQTWKFS22737KTL5JM6UQLZH3CWGHPUFDOFX'
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('https://mainnet.sorobanrpc.com',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'x'}),timeout=25))
h=rpc('getHealth',{}).get('result');print(h)
lo,hi=h['oldestLedger'],h['latestLedger'];tr=scval.to_symbol('transfer').to_xdr();A=scval.to_address(tm).to_xdr();n=0
b=hi-9000
while b>lo-9000 and n<4:
  s=max(b,lo+5);r=rpc('getEvents',{'startLedger':s,'endLedger':s+9001,'filters':[{'type':'contract','contractIds':[tk],'topics':[[tr,A,'*','*'],[tr,'*',A,'*']]}],'pagination':{'limit':20},'xdrFormat':'base64'})
  if 'error' in r: print(r['error']);break
  for e in r['result']['events']:
    t=[scval.to_native(x) for x in e['topic']];v=scval.to_native(e['value']);print(e['ledger'],e['ledgerClosedAt'],e['txHash'],'OUT' if t[1].address==tm else 'IN',t[2].address[:8],v if isinstance(v,int) else v);n+=1
  b-=9000
