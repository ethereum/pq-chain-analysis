import wsol as w
rpc=w.rpc;K=w.K
def acc(a): 
  v=rpc('getAccountInfo',[a,{'encoding':'jsonParsed'}])['value']; return v and (v['owner'],v['executable'],v['lamports'],str(v['data'])[:500])
print('OWNER',acc('4iUtozoQLdJ2FV7vXe9q215ETSw1Mnt8WKP4NyqNgAxz'))
p=acc(str(w.prog));print('PROGRAM',p)
pd=K.find_program_address([bytes(w.prog)],K.from_string('BPFLoaderUpgradeab1e11111111111111111111111'))[0];print('progdata',pd)
v=rpc('getAccountInfo',[str(pd),{'encoding':'base64','dataSlice':{'offset':0,'length':45}}])['value'];import base64
d=base64.b64decode(v['data'][0]);print('upgrade authority',K(d[13:45]) if d[12] else None)
for s in rpc('getSignaturesForAddress',['4iUtozoQLdJ2FV7vXe9q215ETSw1Mnt8WKP4NyqNgAxz',{'limit':5}]): print(s['signature'][:20],s['blockTime'],s['err'])
