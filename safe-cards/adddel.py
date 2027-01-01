import re,subprocess,sys
M='0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'; Z='0x'+'0'*40; R='http://127.0.0.1:8546/v'
def cast(*a): return subprocess.run(['cast',*a],capture_output=True,text=True,check=True).stdout.strip()
C={'triage/gnosissafe-3a4ba64a-staked-eth-owner-keys.md':('0x3a4ba64a279aba538cd218e63e009d76db330059',[('0xe9d696084a58e16e55df9429e4d01bef54718080',3)],'one delegate, an ECDSA key, may spend 3 ETH a week'),
 'triage/safe-2bf395b8-staked-eth-owner-keys.md':('0x2bf395b88f160f38af2924cf5db1afe3859096fd',[('0x8f96f2ef155946b34d1f4c634b9224ea82eb3569',1),('0x0e310632cf41f250e457df2060419447a55fd4aa',3)],'two delegates, both ECDSA keys, may spend 1 and 3 ETH a week')}
src=lambda i,l,h,s,f:f'''- id: {i}
  source: "{M}"
  file: "/contracts/AlowanceModule.sol"
  lines: [{l}]
  has: '{h}'
  says: "{s}"
  for: [{f}]
'''
for f,(s,ds,w) in C.items():
    t=open(f).read()
    ls='["'+'", "'.join(d for d,_ in ds)+'"]'
    o=f'''- id: delegates
  call: "{M}"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["{s}", 0, 50]
  is: [{ls}, 0]
  says: "the module lists {'one delegate' if len(ds)==1 else 'two delegates'} for this Safe"
  for: [action, notes]
'''
    for n,(d,e) in enumerate(ds,1):
        v=[x.split(' ')[0] for x in cast('call',M,'getTokenAllowance(address,address,address)(uint256[5])',s,d,Z,'--block','26740000','-r',R).strip('[]').split(', ')]
        assert v[0]==str(e*10**18) and v[1]=='0' and v[2]=='10080',v
        prev=next((x for x in re.findall(r'\{\{',t)),None)
        data=cast('calldata','removeDelegate(address,bool)',d,'true')
        o+=f'''- id: allowance-{n}
  call: "{M}"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["{s}", "{d}", "{Z}"]
  is: ["{v[0]}", {v[1]}, {v[2]}, {v[3]}, {v[4]}]
  says: "this delegate may spend {e} ETH every 10,080 minutes, a week; none is spent"
  for: [action, notes]
- id: delegate-{n}
  code: "{d}"
  is: CODE{n}
  says: "the delegate is a plain account, run by an ECDSA key"
  for: [action, notes]
- id: remove-{n}
  call: "{M}"
  data: "{data}"
  from: "{s}"
  is: "0x"
  says: "the Safe can remove this delegate"
  for: [action]
'''
        c=cast('code',d,'--block','26740000','-r',R); assert c=='0x',(d,c); o=o.replace(f'CODE{n}','empty')
    o+=src('allowance-order','290, 298','uint256(allowance.resetTimeMin),','the allowance reads as amount, spent, reset time in minutes, last reset, nonce','notes')
    o+=src('allowance-reset','104, 105','allowance.spent = 0;','the spent amount returns to zero after each period','notes')
    o+=src('allowance-ecdsa','262, 270','owner = ecrecover(keccak256(transferHashData), v, r, s);',"the module takes the delegate's ECDSA signature",'action, notes')
    o+=src('allowance-own','243, 244','expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer',"the signer only has to be a delegate: no owner signs",'action, notes')
    a='- id: allowance-eth\n'; assert t.count(a)==1; t=t.replace(a,o+a)
    t=re.sub(r'^action: .*$','action: "Swap each owner for a post-quantum signer that answers isValidSignature(bytes,bytes), and removeDelegate each AllowanceModule delegate."',t,count=1,flags=re.M)
    old="- The module is Safe's AllowanceModule, through which named accounts spend limits that the owners set. It sends ETH without data or a token transfer, and an exit or a merge needs data, so it can't order one."
    assert old in t
    t=t.replace(old,f"- The module is Safe's AllowanceModule: {w}. New owners don't stop that; removeDelegate does. The module sends ETH without data or a token transfer, so it can't order an exit or a merge.")
    open(f,'w').write(t); print(f,len(t[t.index('## Reviewer'):]),len(re.search(r'^action: "(.*)"',t,re.M)[1]))
