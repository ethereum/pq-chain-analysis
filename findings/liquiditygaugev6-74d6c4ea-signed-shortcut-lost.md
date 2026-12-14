---
id: liquiditygaugev6-74d6c4ea-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit signatures; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x74d6c4eaa23decb192fe04d868ab532d7b1a8176#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the account instead of signing a permit before moving it to real code.
evidence_level: onchain
checks:
- id: supply
  call: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: ecr
  source: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  - '0x0000000000000000000000000000000000005678'
  - 1000
  - 4102444800
  - 27
  - '0x4c6614dc7e769214332bc774204244bcce14704fd402fe62edf8af348b01ea0f'
  - '0x36a7f8a40221dfbbb3051ca2f9a8ebcd92f58e0bc264b7b3d0da1aaf38bbf687'
  is: true
  says: permit accepts the owner's valid signature
  for:
  - what
- id: wrong
  call: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  - '0x0000000000000000000000000000000000005678'
  - 1000
  - 4102444800
  - 27
  - '0x08aad997ac57c3e4d5cad9cf3ddee6e852c40d1afcc35332a898d3c1d7155803'
  - '0x1084f1bce2a383cdc547d15c7c36b1f4203e49488f31fe570cd3afe1089b8433'
  reverts: true
  says: permit refuses another key's signature for the owner
  for:
  - what
- id: wrongstub
  call: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  - '0x0000000000000000000000000000000000005678'
  - 1000
  - 4102444800
  - 27
  - '0x08aad997ac57c3e4d5cad9cf3ddee6e852c40d1afcc35332a898d3c1d7155803'
  - '0x1084f1bce2a383cdc547d15c7c36b1f4203e49488f31fe570cd3afe1089b8433'
  override:
    '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x74d6c4eaa23decb192fe04d868ab532d7b1a8176'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - 1000
  from: '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  override:
    '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an account that has code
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
- who: r-0x74d6c4ea, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == owner; wrong/wrongstub revert, direct approve from code account works; supply 0, killed false read"
  claims: "bfc12c93e179c52084d33ac3e01be6f4b87368b1f4e459a1f387175eca325a85"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner; a stub owner with code that answers ERC-1271 is still refused. A holder whose account takes real code loses permit; approve still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x74d6c4eaa23decb192fe04d868ab532d7b1a8176#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecr shows the only signature check; good and wrong show permit runs for a valid signature and refuses another key's; wrongstub shows owner code answering the magic value changes nothing; direct shows approve from an account with code works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: wrongstub reverts like wrong.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
