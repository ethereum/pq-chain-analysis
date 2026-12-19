---
id: liquiditygaugev6-8bd12be6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA match; a holder that moves to real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; do not rely on permit.
evidence_level: source
checks:
- id: rec
  source: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: a holder approves directly
  for:
  - action
  - justification
  - what
- id: valid
  call: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '99999999999'
  - '28'
  - '0x77c8968d574a33707b2e212e8d172ab179bfa003833205a8caa02f1e9852170c'
  - '0x2a0fea8a858932a7f296717fa1276775afd997f7fa07d5716be8d3a6c5b85d83'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: stub
  call: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '99999999999'
  - '27'
  - '0xfe4cd4644230134490141f9453f00a8db506b3950ac0cc85098c9b8ba94aa449'
  - '0x3d8da306ee2f97ab2ba01a4bc66197aad2e484ead9767d6275180b730a13cf6d'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: another key's signature is refused although the owner has code answering the ERC-1271 magic value
  for:
  - justification
  - what
- id: supply
  call: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f'
  fn: is_killed()(bool)
  is: 'false'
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
- who: r-0x8bd12be6, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573); valid/stub checks and supply 0, is_killed false back the live state; approve works directly"
  claims: "e869c3a931b2c76f3d19930363399eb9bb6096099446df6fc67a1496762c2f26"
related: []
---

## What happens

Permit sets an allowance when ecrecover returns the owner; total supply reads 0 and the killed flag reads false. An owner with code that answers ERC-1271 is not asked, so its signature stops; approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x8bd12be662a5b5c7e4822522cce6c9b26e3b171f#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

rec shows permit compares ecrecover of the digest with the owner. valid shows a signature by a throwaway key is accepted. stub shows a signature by another key is refused even when the owner has code answering the ERC-1271 magic value. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply and killed read the state; a valid signature is accepted (valid).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
