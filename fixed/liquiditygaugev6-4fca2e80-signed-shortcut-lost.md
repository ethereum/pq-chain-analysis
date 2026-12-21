---
id: liquiditygaugev6-4fca2e80-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only for signers whose key recovers to them; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4fca2e802f006cbf434b3f9dc338cda51e5fa417#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve from the account itself before that account takes real code; do not
  rely on permit.
evidence_level: source
checks:
- id: supply
  call: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: ecrec
  source: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: owner-src
  source: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit refuses a zero owner
  for:
  - notes
- id: deadline-src
  source: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit refuses an expired deadline
  for:
  - notes
- id: approve-src
  source: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - what
- id: permit-live
  call: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x540f33be04f0e3ba0103f17d449e64fe76b8e23bd3157734c41b7c36eaa361a6'
  - '0x040486f27030a2b2f7ce529485a28ec6fadc7ea4633237053a6e573cace18bf8'
  is: 'true'
  says: a valid signature of a fresh key is accepted
  for:
  - justification
  - what
- id: stub-refused
  call: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000a1271'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x540f33be04f0e3ba0103f17d449e64fe76b8e23bd3157734c41b7c36eaa361a6'
  - '0x040486f27030a2b2f7ce529485a28ec6fadc7ea4633237053a6e573cace18bf8'
  override:
    '0x00000000000000000000000000000000000a1271':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner with code answering the ERC-1271 magic value is refused without a recovering signature
  for:
  - justification
  - what
- id: approve-direct
  call: '0x4fca2e802f006cbf434b3f9dc338cda51e5fa417'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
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
- who: r-0x4fca2e80, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); permit-live, stub-refused, approve-direct, supply 0 and is_killed false all read as stated; path live."
  claims: "6dd332e4563bdc5cd5cefebbe794ea09d04af1e5580dd0f59e2a408c5a229fec"
related: []
---

## What happens

Total supply is 0 and no one holds a balance; the killed flag reads false. A valid permit signature is accepted; it must recover to the owner. An owner with code answering ERC-1271 but no signature is refused. A holder whose account takes real code loses permit; approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x4fca2e802f006cbf434b3f9dc338cda51e5fa417#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

permit requires a non-zero owner (check owner-src), an unexpired deadline (check deadline-src) and ecrecover equal to the owner (check ecrec). A valid signature is accepted (permit-live); an owner with ERC-1271-answering code and no signature is refused (stub-refused). approve sets the caller's own allowance (approve-src, approve-direct).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: stub-refused shows an owner that answers the magic value is refused when no ECDSA signature recovers to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
