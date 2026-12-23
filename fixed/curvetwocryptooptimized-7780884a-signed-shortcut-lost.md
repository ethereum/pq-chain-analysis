---
id: curvetwocryptooptimized-7780884a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain permit signature is lost for a holder whose account takes real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use a direct approve call instead of a permit signature before the holder's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1351
  - 1363
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the allowance from the caller with no signature
  for:
  - action
  - justification
- id: supply
  call: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: goodsig
  call: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '1099511627776'
  - '27'
  - '0xe194275627e03acbf4c316465f030b50a81714dd44fd00753987a301856cc7a0'
  - '0x3d31523e72ada84eaeb44267160a0da2010702910e3850be412b7cb15227ab41'
  is: 'true'
  says: a valid permit signature of a throwaway key is accepted
  for:
  - what
- id: badsig
  call: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '1099511627776'
  - '27'
  - '0xe194275627e03acbf4c316465f030b50a81714dd44fd00753987a301856cc7a0'
  - '0x3d31523e72ada84eaeb44267160a0da2010702910e3850be412b7cb15227ab40'
  reverts: true
  says: the same permit with one changed signature byte reverts
  for:
  - what
- id: stubbad
  call: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '1099511627776'
  - '27'
  - '0xe194275627e03acbf4c316465f030b50a81714dd44fd00753987a301856cc7a0'
  - '0x3d31523e72ada84eaeb44267160a0da2010702910e3850be412b7cb15227ab40'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with code at the owner that answers the ERC-1271 magic value, the bad signature still reverts
  for:
  - justification
  - what
- id: approvecall
  call: '0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 'true'
  says: approve from the holder works
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7780884a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/title: pool is empty (supply 0, D 0), so no holders exist today; the card should state
    the dormancy and that a deposit restarts it; breaks-by-itself could not be checked: no replay listed'
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter wanted the card to call the pool dormant and restartable
    by a deposit; the card states plain read values (supply 0). No EIP-8151 replay is listed, which a notice does
    not need.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...)==_owner (CurveTwocryptoOptimized.vy:1406); badsig/stubbad revert with and without ERC-1271 stub; approve from holder works; supply 0 and a good signature accepted."
  claims: "c4a907502df8a2498a5b4773957f8e48c94a7df9de0601253ca042b3c81d119b"
related: []
---

## What happens

It accepts an ECDSA permit signature checked by ecrecover; an owner account that answers ERC-1271 does not rescue a bad one. A holder whose account takes real code can no longer sign permits; the direct approve call still works. Total supply is 0 and a valid permit signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x7780884a24e4d84a6fbb5eff5aba8b944d5ca52c#code) requires ecrecover of the signed digest to equal the owner.

## Reviewer notes

### Mechanism

recover: permit compares the ecrecover result to the owner. goodsig: a valid signature of a throwaway key is accepted. badsig and stubbad: a bad signature reverts with and without ERC-1271-answering code at the owner, so the owner is not asked. approvecall: approve from the holder succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stubbad: the same bad-signature call with the stub code at the owner still reverts, so there is no ERC-1271 branch that asks an owner with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
