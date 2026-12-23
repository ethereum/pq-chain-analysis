---
id: liquiditygaugev6-a9eb5eb1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit loses owners whose accounts take real code; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the holder's account instead of signing a permit before moving that account to real
  code.
evidence_level: source
checks:
- id: rec
  source: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x27F0a9a2CC66fE4FEDEBEB087C1760b37c65F489'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '99999999999'
  - '27'
  - '0x699ddca9063cfa332bdd78f6f9b39dba399d2e2c427c347baf263926efd501bd'
  - '0x103b36cbffbc697c88c181ec73afb6e054f603a602cf8e4b1a042aa3b9db467f'
  is: 'true'
  says: a valid signature by a throwaway owner is accepted
  for:
  - justification
  - what
- id: bad
  call: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '99999999999'
  - '27'
  - '0x699ddca9063cfa332bdd78f6f9b39dba399d2e2c427c347baf263926efd501bd'
  - '0x103b36cbffbc697c88c181ec73afb6e054f603a602cf8e4b1a042aa3b9db467f'
  reverts: true
  says: the same signature for another owner without code is refused
  for:
  - what
- id: stub
  call: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '99999999999'
  - '27'
  - '0x699ddca9063cfa332bdd78f6f9b39dba399d2e2c427c347baf263926efd501bd'
  - '0x103b36cbffbc697c88c181ec73afb6e054f603a602cf8e4b1a042aa3b9db467f'
  reverts: true
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call is still refused when the owner holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  from: '0x27F0a9a2CC66fE4FEDEBEB087C1760b37c65F489'
  is: 'true'
  says: a holder approves a spender directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157'
  fn: is_killed()(bool)
  args: []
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
- who: r-0xa9eb5eb1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); valid accepted, bad and stub (owner with code) refused; approve works; supply 0, is_killed false read."
  claims: "9c7f4f36868a3baee2f700449fc82146705ca4277f7339fdcf57ca4fd83fd73b"
related: []
---

## What happens

Permit approves a spender when the signature recovers to the owner. It never asks an owner that holds code, so a holder whose account takes real code loses permit; approve still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa9eb5eb1155b2ff5cd50f4859b6073eea41c6157#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

rec shows the recovery compared with the owner. valid shows a valid signature accepted for a throwaway owner. bad and stub show the same wrong signature refused with and without code at the owner that answers the ERC-1271 magic value. approve shows the direct call from a holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub vs bad: code that answers the ERC-1271 magic value does not make permit accept.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
