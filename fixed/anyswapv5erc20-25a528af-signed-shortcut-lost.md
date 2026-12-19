---
id: anyswapv5erc20-25a528af-signed-shortcut-lost
format: 2
title: anywsSQUID permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x25a528af62e56512a19ce8c3cab427807c28cc19#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 48426
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 453
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - justification
  - what
- id: twp-req
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 472
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 493
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 499
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also requires the recovered signer to be the target
  for:
  - what
- id: approve-direct
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 413
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 518
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  file: .sol
  line: 355
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: supply
  call: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anywsSQUID is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-15m
  call: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  fn: totalSupply()(uint256)
  is: '0'
  at: 15000000
  says: no supply at block 15,000,000
  for:
  - evidence-2
- id: supply-20m
  call: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: no supply at block 20,000,000
  for:
  - evidence-2
- id: backing
  call: '0x3b1388eb39c72d2145f092c01067c02bb627d4be'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  is: '222424036240862770'
  says: the token holds 0.2224 wsSQUID
  for:
  - evidence-2
  - what
- id: underlying
  call: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  fn: underlying()(address)
  is: '0x3b1388eB39c72D2145f092C01067C02Bb627d4BE'
  says: the token wraps this address
  for:
  - notes
- id: no-1271
  bytecode: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x25a528af62e56512a19ce8c3cab427807c28cc19'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit (lines 453, 472) require ecrecover == target with no ERC-1271; approve (413) and transfer (518) stay direct; PQ-19 fits."
  claims: "b2bda3f67f230eac67034b9e6411b4f4538980d194bb65a0e196c681dc6210eb"
related: []
---

## What happens

No anywsSQUID is outstanding; the token holds 0.22 wsSQUID. permit and transferWithPermit accept only an ECDSA signature from the named holder. A holder whose account takes real code loses them; approve, transfer and withdraw still work.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x25a528af62e56512a19ce8c3cab427807c28cc19#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x25a528af62e56512a19ce8c3cab427807c28cc19#readContract) has no supply, now or at blocks 15,000,000 and 20,000,000, and holds 0.22 wsSQUID.

## Reviewer notes

### Mechanism

permit (lines 441-458) and transferWithPermit (460-480) require verifyEIP712 or verifyPersonalSign (486-500): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (411-416), transfer (513-522) and withdraw (354-356) act for msg.sender unsigned. The token is anywsSQUID over wsSQUID; its vault is the only listed minter and a contract. Nothing is outstanding, so no holder is affected today; the notice applies to a future holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: an upgrade path: not a proxy, upgradeable no.
- Ruled out: same bytes as the parent card's token: the code hash differs from anySCLP's (0xa4fff...), so this card rests on this address's own source; name, supply and underlying are its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
