import wsol as w
rpc=w.rpc;K=w.K;O='4iUtozoQLdJ2FV7vXe9q215ETSw1Mnt8WKP4NyqNgAxz'
for s in rpc('getSignaturesForAddress',[O,{'limit':40}]):
  t=rpc('getTransaction',[s['signature'],{'encoding':'jsonParsed','maxSupportedTransactionVersion':0}])
  ps=[(i['programId'][:12],[a[:8] for a in i.get('accounts',[])][:12]) for i in t['transaction']['message']['instructions']]
  L=[l for l in t['meta']['logMessages'] if 'Instruction' in l][:8]
  if any('NGoD' in str(x) or 'NTtA' in str(x) or 'dgov' in str(x).lower() for x in ps): print(s['signature'],s['blockTime'],ps,L);break
  print(s['blockTime'],[p[0] for p in ps],L[:3])
for p in ('NGoD1yTeq5KaURrZo7MnCTFzTA4g62ygakJCnzMLCfm',):
  for sd in (b'governance',b'authority',b'gov'):
    print(p,sd,K.find_program_address([sd],K.from_string(p))[0])
