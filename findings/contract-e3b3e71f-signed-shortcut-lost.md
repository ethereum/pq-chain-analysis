---
id: contract-e3b3e71f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses the signed permit path; its own approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  code: bytecode
  code_url: https://etherscan.io/address/0xe3b3e71f81d2dadaa58192777952c5651235de90#code
  proxy_of: '0x9bca94179745ef148b8445671f13e6c6014eb922'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  fn: totalSupply()(uint256)
  is: '1200000000000000000000000'
  says: the token's total supply at the block
  for:
  - what
- id: impl
  storage: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009bca94179745ef148b8445671f13e6c6014eb922'
  says: the EIP-1967 implementation slot names the code the address runs
  for:
  - evidence-1
- id: permit-valid
  call: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  reverts: false
  says: a permit signed by the owner's own key goes through
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c1d0dee9db3120f2ddeec2fac2486c0c3649a0ff8bde49cddba2082ad01961e922bbffabf6d7dbda21fb445fc3ee0c186a2ca675f172dfc614ad04b817f1fb2ca'
  for:
  - justification
  - what
- id: permit-wrong
  call: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  reverts: true
  says: the same permit signed by another key reverts
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ca756edd83d3a8789b2b0348108361bc6c9b0c7790e5e859811725e2ea777c7c60b8cf34b21ebb022e35027d66987892ba7e802eebf04f6aa3ec0ad2e27514977'
  for:
  - what
- id: permit-wrong-stub
  call: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with the owner given code that answers the ERC-1271 magic value, the permit signed by another key still
    reverts
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ca756edd83d3a8789b2b0348108361bc6c9b0c7790e5e859811725e2ea777c7c60b8cf34b21ebb022e35027d66987892ba7e802eebf04f6aa3ec0ad2e27514977'
  for:
  - justification
  - what
- id: approve-stub
  call: '0xe3b3e71f81d2dadaa58192777952c5651235de90'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '5'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same owner, holding that code, can still call approve directly
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe3b3e71f, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-valid passes, permit-wrong and permit-wrong-stub (owner given ERC-1271 stub code) revert, approve-stub returns true: owner-key-only permit, live at the block, direct approve kept."
  claims: "deacdd3de031c6a205defcb85612ca7ba5c89fe9abf3c685260dbc9d2956ebc7"
related: []
---

## What happens

Total supply is 1200000000000000000000000. Permit accepts a signature made by the owner's own key and rejects one made by another key, even when the owner holds code that answers ERC-1271. The holder's own approve call still works.

## Evidence

- [The address's code](https://etherscan.io/address/0xe3b3e71f81d2dadaa58192777952c5651235de90#code) runs the implementation named in its EIP-1967 slot.

## Reviewer notes

### Mechanism

permit-valid and permit-wrong show a signature is accepted only from the owner's key; permit-wrong-stub shows a stub at the owner does not change that; approve-stub shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit-wrong-stub differs from permit-wrong in nothing but the owner's code, and both revert.

### Questions

- Who can upgrade the implementation is not read: owner() and paused() give no answer and no check names an upgrade guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
