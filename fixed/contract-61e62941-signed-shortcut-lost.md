---
id: contract-61e62941-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path stops for a holder who moves to real code; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61e629419410e913060cf321989b3f6af2c09164'
  code: bytecode
  code_url: https://etherscan.io/address/0x61e629419410e913060cf321989b3f6af2c09164#code
  proxy_of: '0xaa733e18a26c23fbfdadf9b2be846f67412d0467'
  copies: 3
  family: 8d93fa7e20051c5248b9f423a83e07fe
  admin: '0x564fbe59c448743fa9382e691a0320458f6dcde5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, instead of signing a
  permit.
evidence_level: bytecode
checks:
- id: supply
  call: '0x61e629419410e913060cf321989b3f6af2c09164'
  fn: totalSupply()(uint256)
  is: '850283069'
  says: the total supply is 850283069, so holders exist
  for:
  - what
- id: permit-ok
  call: '0x61e629419410e913060cf321989b3f6af2c09164'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb84d6b94db986c617cb53724b9c605c65f444a2e0872f5d5cf56667842972371748fe516f8b809027e590138010cb384bd183eb47a6c196e4e43e09f19c43e83'
  is: 0x
  says: a permit signed by the owner's own key is accepted at the block, so the signed path runs
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-nocode
  call: '0x61e629419410e913060cf321989b3f6af2c09164'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000abcde000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb84d6b94db986c617cb53724b9c605c65f444a2e0872f5d5cf56667842972371748fe516f8b809027e590138010cb384bd183eb47a6c196e4e43e09f19c43e83'
  reverts_with: '0xbf18af43000000000000000000000000eaa9dfcf22341290d10b5d6762838246208aaa72'
  says: the same signature naming an account it does not recover to is refused
  for:
  - what
- id: permit-wrong-stub
  call: '0x61e629419410e913060cf321989b3f6af2c09164'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000abcde000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb84d6b94db986c617cb53724b9c605c65f444a2e0872f5d5cf56667842972371748fe516f8b809027e590138010cb384bd183eb47a6c196e4e43e09f19c43e83'
  override:
    '0x00000000000000000000000000000000000abcde':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xbf18af43000000000000000000000000eaa9dfcf22341290d10b5d6762838246208aaa72'
  says: with code at that account that answers the ERC-1271 magic value, the same call is refused the same way,
    so no ERC-1271 answer is asked for
  for:
  - action
  - justification
  - what
- id: approve-direct
  call: '0x61e629419410e913060cf321989b3f6af2c09164'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an account that has code calls approve itself and it succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x61e62941, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only and an ERC-1271 stub at the owner changes nothing, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a permit; permit-wrong-nocode and -stub refuse identically, so no ERC-1271 is asked; approve-direct succeeds from an account with code; supply read."
  claims: "fac865618d3b696b9af06348f6af3abcfa1486601262c2da8a0e8f75a10f094a"
related: []
---

## What happens

The contract accepts a permit signed off-chain by a holder, and the total supply is 850283069. A holder whose account takes real code can no longer sign one, because no ERC-1271 answer is asked for. The holder can still call approve directly. An EIP-7702 delegation is not covered here.

## Evidence

- [A permit signed by a test key is accepted](https://etherscan.io/address/0x61e629419410e913060cf321989b3f6af2c09164#readProxyContract) at the block.

## Reviewer notes

### Mechanism

permit-ok shows a signature by the owner's key is accepted. permit-wrong-nocode and permit-wrong-stub show a signature that does not recover to the named account is refused the same way with and without ERC-1271-answering code at that account. approve-direct shows the direct path works from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit-wrong-stub refuses with the stub in place

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
