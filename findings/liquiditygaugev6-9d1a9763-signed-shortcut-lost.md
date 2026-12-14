---
id: liquiditygaugev6-9d1a9763-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer approve by signature; the holder's own approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9d1a9763b7358493c3f1be002102bb82eaefc228#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with a direct call instead of a signature before moving the account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x9593405dE3c1DBDd7CFfaD332daaedd97600f90B'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '99999999999'
  - 28
  - '0xab6f9c50ef47525c6a6993ad397b8670c9abbed246e28f0259d228c13ca44546'
  - '0x7d2730acb6f98dd6fb0aa9d5bd7a01c8028ee658c24faf3adefdd5e9d4fca57d'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: bad-nostub
  call: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x9593405dE3c1DBDd7CFfaD332daaedd97600f90B'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '99999999999'
  - 27
  - '0xab6f9c50ef47525c6a6993ad397b8670c9abbed246e28f0259d228c13ca44546'
  - '0x7d2730acb6f98dd6fb0aa9d5bd7a01c8028ee658c24faf3adefdd5e9d4fca57d'
  reverts: true
  says: a bad signature is refused
  for:
  - justification
  - what
- id: bad-stub
  call: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x9593405dE3c1DBDd7CFfaD332daaedd97600f90B'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '99999999999'
  - 27
  - '0xab6f9c50ef47525c6a6993ad397b8670c9abbed246e28f0259d228c13ca44546'
  - '0x7d2730acb6f98dd6fb0aa9d5bd7a01c8028ee658c24faf3adefdd5e9d4fca57d'
  reverts: true
  override:
    '0x9593405de3c1dbdd7cffad332daaedd97600f90b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same bad signature is refused when the owner holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x9d1a9763b7358493c3f1be002102bb82eaefc228'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '5'
  from: '0x9593405dE3c1DBDd7CFfaD332daaedd97600f90B'
  is: 'true'
  says: approve from the owner works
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
- who: r-0x9d1a9763, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover == _owner (LiquidityGaugeV6.vy:573) is read; valid accepted, bad sig refused with and without ERC-1271 stub, direct approve works, supply 0, killed false."
  claims: "92faf290749d7b6404a023832ec8b33d9c70d6dd893506062a7e0cedda176dcb"
related: []
---

## What happens

The gauge token's permit accepts an approval only when ECDSA recovery returns the owner. Total supply is 0 and the killed flag reads false; a valid signature is accepted. An owner address that holds code and answers ERC-1271 is still refused for a bad signature; a direct approve works.

## Evidence

- [permit](https://etherscan.io/address/0x9d1a9763b7358493c3f1be002102bb82eaefc228#code) compares the ECDSA recovery with the owner.

## Reviewer notes

### Mechanism

ecr shows the recovery compared with the owner. valid shows a good signature accepted; bad-nostub and bad-stub show the same bad signature refused with and without code at the owner that answers the ERC-1271 magic value. direct shows approve from the owner works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second signature check for owners with code: bad-stub gives the same result as bad-nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
