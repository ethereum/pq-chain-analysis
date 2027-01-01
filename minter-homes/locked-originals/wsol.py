import json,urllib.request,base64,time
from solders.pubkey import Pubkey as K
def rpc(m,p,u='https://api.mainnet-beta.solana.com'):
    for i in range(4):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'x'}),timeout=15)).get('result')
        except Exception as e: er=e;time.sleep(2)
    return {'err':str(er)}
prog=K(bytes.fromhex('057f97be1c39478e57974f6cc9dbfbeebb0e5ce340c2efd52b8295e889a9ede4'));print(prog)
cfg=K.find_program_address([b'config'],prog)[0];print('config',cfg)
d=base64.b64decode(rpc('getAccountInfo',[str(cfg),{'encoding':'base64'}])['value']['data'][0]);print(len(d),d.hex())
o=9;print('owner',K(d[o:o+32]));o+=32
if d[o]: o+=33
else:o+=1
mint=K(d[o:o+32]);o+=64;print('mint',mint,'mode',d[o],'(0 burning,1 locking) chain',int.from_bytes(d[o+1:o+3],'little'));rest=d[o+3:];print(rest.hex())
print('supply',rpc('getTokenSupply',[str(mint)])['value']['uiAmountString'])
au=K.find_program_address([b'token_authority'],prog)[0]
for a in rpc('getTokenAccountsByOwner',[str(au),{'mint':str(mint)},{'encoding':'jsonParsed'}])['value']: print('custody',a['pubkey'],a['account']['data']['parsed']['info']['tokenAmount']['uiAmountString'])
print('transceiver registered', [K(x) for x in []])
for s,c in((b'peer',2),(b'transceiver_peer',2),(b'inbox_rate_limit',2)):
  a=K.find_program_address([s,c.to_bytes(2,'big')],prog)[0];v=rpc('getAccountInfo',[str(a),{'encoding':'base64'}])['value'];print(s,a,base64.b64decode(v['data'][0]).hex() if v else None, v and v['owner'])
