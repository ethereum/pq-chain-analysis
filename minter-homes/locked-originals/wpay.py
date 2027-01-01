import wsol as w
rpc=w.rpc;n=0
for s in rpc('getSignaturesForAddress',['DgcSdd765KeKTgCCJds1VeYiVNpEPxafFXZ7rqEf1Pfo',{'limit':40}]):
  if s['err']: continue
  t=rpc('getTransaction',[s['signature'],{'encoding':'jsonParsed','maxSupportedTransactionVersion':0}])
  if not t: continue
  L=[l[26:] for l in t['meta']['logMessages'] if 'Instruction:' in l and 'Transfer' not in l][:6]
  k=[str(a['pubkey']) for a in t['transaction']['message']['accountKeys']]
  i=k.index('DgcSdd765KeKTgCCJds1VeYiVNpEPxafFXZ7rqEf1Pfo') if 'DgcSdd765KeKTgCCJds1VeYiVNpEPxafFXZ7rqEf1Pfo' in k else -1
  f=lambda z:next((float(x['uiTokenAmount']['uiAmountString']) for x in t['meta'][z] if x['accountIndex']==i),0)
  d=f('postTokenBalances')-f('preTokenBalances');print(s['signature'],s['blockTime'],round(d,2),L);n+=1
  if d<0 or n>14: break
