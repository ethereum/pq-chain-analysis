---
id: sovereigncoin-b6b50cab-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit asks ECDSA alone, so a holder whose account takes real code loses it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  name: SovereignCoin
  code: verified
  code_url: https://etherscan.io/address/0xb6b50cab86cf90f33fa71cb5b20f4515f7653558#code
  copies: 110
  family: e2547d317c128dc57f411e8bfecd1511
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to use approve directly, not permit.
evidence_level: source
checks:
- id: cname
  source: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  file: contracts/SovereignCoin.sol
  line: 24
  has: contract SovereignCoin is
  says: the contract is named SovereignCoin
  for:
  - evidence-2
  - name
- id: rec
  source: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers its signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner)
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - evidence-2
  - what
- id: paused
  call: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: stub
  call: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x0000000000000000000000000000000000000b0b'
  - '1'
  - '1000000000000000000000'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e4600000000000000000000000090bb182772e7ff6420621731fd9d8868d6fbbd7b00000000000000000000000000000000000000000000000000000000000a11ce'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, permit still reverts as an invalid signer
  for:
  - justification
  - what
- id: nostub
  call: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x0000000000000000000000000000000000000b0b'
  - '1'
  - '1000000000000000000000'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e4600000000000000000000000090bb182772e7ff6420621731fd9d8868d6fbbd7b00000000000000000000000000000000000000000000000000000000000a11ce'
  says: the same call without code at the owner reverts identically
  for:
  - justification
  - what
- id: appr
  call: '0xb6b50cab86cf90f33fa71cb5b20f4515f7653558'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000b0b'
  - '1'
  from: '0x00000000000000000000000000000000000a11ce'
  is: 'true'
  says: approve from the holder works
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
- who: r-0xb6b50cab, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and compares to owner (ERC20Permit.sol:61-62), stub and nostub revert alike, approve works, supply 0 and not paused read: dormant"
  claims: "ec21a5e7c82fa7f25935239f3dcf48cb03b9d7256397b2939ada2ce6124eb058"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA and requires it to equal the owner. An owner with code that answers ERC-1271 is never asked, so holders whose accounts take real code lose permit; approve still works. Total supply is 0 and it is not paused: permit is dormant.

## Evidence

- [permit](https://etherscan.io/address/0xb6b50cab86cf90f33fa71cb5b20f4515f7653558#code) recovers the signer with ECDSA and compares it with the owner, with no ERC-1271 branch.
- [SovereignCoin](https://etherscan.io/address/0xb6b50cab86cf90f33fa71cb5b20f4515f7653558#code) is the verified contract; its total supply reads 0.

## Reviewer notes

### Mechanism

rec and cmp show permit recovering with ECDSA and comparing with the owner. stub and nostub are the same permit call with the same arguments; they revert alike whether or not the owner has code that answers ERC-1271, so the owner is never asked. appr shows approve from the owner works.

### Checks

- Header facts: this address alone, at block 26,438,999; 110 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: stub and nostub revert the same, so none is asked.
- Ruled out: a closed path: supply and paused show it is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
