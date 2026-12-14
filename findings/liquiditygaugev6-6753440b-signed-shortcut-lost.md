---
id: liquiditygaugev6-6753440b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approval relies on ecrecover alone; the holder's direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once your account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signed approval holds only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: okpermit
  call: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 28
  - '0x663789b45f24badc9a24e649e5295ab6014680cd5f50fe7fe4deb5ef0befc1d6'
  - '0x2499c25eeba7c7e0e82002e9b7af924f6efa5c73abd56e1fd1728b69fd7fbea8'
  is: true
  says: a valid signature by a throwaway key is accepted at the block
  for:
  - justification
  - what
- id: nopermit
  call: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 28
  - '0x663789b45f24badc9a24e649e5295ab6014680cd5f50fe7fe4deb5ef0befc1d6'
  - '0x2499c25eeba7c7e0e82002e9b7af924f6efa5c73abd56e1fd1728b69fd7fbea8'
  reverts: true
  says: the same call with another owner reverts
  for:
  - notes
- id: stubpermit
  call: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 28
  - '0x663789b45f24badc9a24e649e5295ab6014680cd5f50fe7fe4deb5ef0befc1d6'
  - '0x2499c25eeba7c7e0e82002e9b7af924f6efa5c73abd56e1fd1728b69fd7fbea8'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  is: true
  says: a direct approve from a holder returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd'
  fn: is_killed()(bool)
  args: []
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
- who: r-0x6753440b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch (stubpermit reverts); direct approve works; supply 0, is_killed false, valid permit accepted."
  claims: "4c92c8f11f3e7b5f55fc9ad98e4e964bf4427ace803d448644cc420e569591ae"
related: []
---

## What happens

The gauge's permit accepts a signed approval only if ecrecover returns the owner. A holder whose account takes real code loses this signed route; a direct approve still works. Total supply is 0 and the killed flag reads false; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x6753440b91c5185ada0aa4e52662c9a1e3ffcafd#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

recover: the permit line compares ecrecover with the owner. okpermit: a valid signature by a throwaway key is accepted. nopermit and stubpermit: the same call with a wrong owner reverts with or without code answering the magic value at that owner. approve: a direct approve from a holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second signature branch for owners with code: stubpermit reverts the same as nopermit when the owner has code that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
