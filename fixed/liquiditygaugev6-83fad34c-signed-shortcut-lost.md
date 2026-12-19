---
id: liquiditygaugev6-83fad34c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only an ECDSA recovery; the direct approve call stays open to the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x83fad34c8cd8bdd21d66a46778395c2277b0f43b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with the direct approve call, not a permit signature, once the holder's account takes real
  code.
evidence_level: source
checks:
- id: src
  source: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  file: LiquidityGaugeV6.vy
  lines:
  - 533
  - 577
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is an ecrecover comparison with the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xE69EBc5dd947dC12360cF2993f47E6Aef00c8203'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 27
  - '0xbc27eb8a082f967ae9f28e68c7909864537c08f1fd6043198f4b6e9eb9fe1c7d'
  - '0x788e632f090285f8eb02fbef890e8e3b91e8a79e25950c77bc9d0a273a6844cd'
  is: true
  says: a valid signature of a throwaway key is accepted
  for:
  - what
- id: badplain
  call: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xE69EBc5dd947dC12360cF2993f47E6Aef00c8203'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 28
  - '0x93eb497b21ff67454d4cd7b0ccb6fc0652a91454a64784dd622c78fc181a5d1d'
  - '0x746460ca448503cc6e0d644fb76677b294c27c0b5abac2c1ea5f8f13358d82e1'
  reverts: true
  says: a signature of another key reverts
  for:
  - what
- id: badstub
  call: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xE69EBc5dd947dC12360cF2993f47E6Aef00c8203'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 28
  - '0x93eb497b21ff67454d4cd7b0ccb6fc0652a91454a64784dd622c78fc181a5d1d'
  - '0x746460ca448503cc6e0d644fb76677b294c27c0b5abac2c1ea5f8f13358d82e1'
  override:
    '0xe69ebc5dd947dc12360cf2993f47e6aef00c8203':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts when the owner holds code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xE69EBc5dd947dC12360cF2993f47E6Aef00c8203'
  override:
    '0xe69ebc5dd947dc12360cf2993f47e6aef00c8203':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the holder's direct approve succeeds with that code at the owner
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x83fad34c8cd8bdd21d66a46778395c2277b0f43b'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x83fad34c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ends in assert ecrecover(...) == _owner (LiquidityGaugeV6.vy:572) with no ERC-1271 call; badstub reverts, approve works, supply 0 and killed false read."
  claims: "39b538462af7ce46635a6ef491f4d8f65c6e57a98fcfe8df4c86cfa9c05c4dd5"
related: []
---

## What happens

Permit accepts a holder's signature through an ECDSA recovery and has no other signature check. An owner that holds code and answers the ERC-1271 magic value is not asked: a wrong signature still reverts. Approve works directly from the holder. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x83fad34c8cd8bdd21d66a46778395c2277b0f43b#code) ends in an ecrecover comparison with the owner.

## Reviewer notes

### Mechanism

src shows permit ends with an ecrecover comparison against the owner. valid shows a valid signature of a throwaway key is accepted; badplain and badstub show a wrong signature reverts with and without answering code at the owner; approve shows the direct call from that owner succeeds; supply and killed read the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch in permit: badstub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
