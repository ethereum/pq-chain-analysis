---
id: contract-9ce64964-signed-shortcut-lost
format: 2
title: Permit signatures of holders whose accounts take real code stop working
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ce649646122dc9dfc25744f9ce796e30454a7ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Approve spenders with approve before moving your account to real code; permit then stops working for it.
evidence_level: bytecode
checks:
- id: name
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: name()(string)
  is: The Coffer Project
  says: the contract's name
  for:
  - what
- id: supply
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is not zero
  for:
  - what
- id: permit-sel
  selector: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - what
- id: owner-nocode
  code: '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  is: empty
  says: the signing key's account used in the reads has no code
  for:
  - notes
- id: permit-ok
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '4102444800'
  - 28
  - '0x3c0521d5c8a70f8b10ef38bc358f1efb3859cf6325873bc9674f1c94a862c528'
  - '0x6c7d246b426151a344dbd2fef616cd9280b78dd7a1ce6abef85a82bf73fd7ec6'
  is: []
  says: a permit signed by the owner's key runs
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad-real
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '4102444800'
  - 28
  - '0xf2d703385a989f96122b305923a5bf8c684a2f664ee7150852a62041be2b95d2'
  - '0x36aa76e5c9240303d1d848351d625a3e537eda2387da2f323b6d24ba074737af'
  reverts_with: '0x4b800e4600000000000000000000000093df417dcf130d199d35abf8c6720b18cd07ef510000000000000000000000000be5de207a6468bd5e118d203c0f46ac09b1cc23'
  says: another key's signature reverts with the recovered signer and the named owner
  for:
  - what
- id: permit-bad-stub
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '4102444800'
  - 28
  - '0xf2d703385a989f96122b305923a5bf8c684a2f664ee7150852a62041be2b95d2'
  - '0x36aa76e5c9240303d1d848351d625a3e537eda2387da2f323b6d24ba074737af'
  override:
    '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000093df417dcf130d199d35abf8c6720b18cd07ef510000000000000000000000000be5de207a6468bd5e118d203c0f46ac09b1cc23'
  says: the same signature still reverts when the owner's account has code that answers the ERC-1271 magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub-answers
  call: '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00'
  override:
    '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub answers the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: approve
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  is: true
  says: the holder's direct approve works
  for:
  - action
- id: approve-stub
  call: '0x9ce649646122dc9dfc25744f9ce796e30454a7ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23'
  override:
    '0x0be5de207a6468bd5e118d203c0f46ac09b1cc23':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the direct approve works from an account that has code
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ce64964, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Permit signatures of holders whose accounts take real code stop
    working. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic value
    is refused; the holder''s direct call still works); path state as the card states it from the guards read: Live:
    a valid permit runs and the supply is not zero. Evidence: bytecode evidence (unverified code), a candidate.
    No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-bad-stub: a foreign signature still reverts with an ERC-1271 stub at the owner (ERC-1271 never asked), while approve-stub works; permit-ok and supply show the path is live."
  claims: "f2b37c979a65917caed99b20c179ab0b1a825ab087d540774e22a8c9b065a724"
related: []
---

## What happens

"The Coffer Project" sets allowances from signed permits. It checks the signature's signer and never asks the owner's account (ERC-1271). A holder whose account takes real code loses permit; approve still works for that holder. Live: a valid permit runs and the supply is not zero.

## Evidence

- [Contract code](https://etherscan.io/address/0x9ce649646122dc9dfc25744f9ce796e30454a7ae#code): a valid permit runs; another key's signature reverts even when the owner's account answers ERC-1271.
- [Direct approve](https://etherscan.io/address/0x9ce649646122dc9dfc25744f9ce796e30454a7ae#code) works from an account that has code.

## Reviewer notes

### Mechanism

permit-ok: a permit signed by a fresh key with no code runs. permit-bad-real and permit-bad-stub: a signature by another key reverts with the recovered signer and the named owner as its data, with and without a stub at the owner that answers the ERC-1271 magic value (stub-answers), so the owner's account is never asked. approve and approve-stub: the direct call works from the owner, also with code at it. permit-sel and typehash: the permit entry is in the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit-bad-stub reverts although the owner's stub answers the magic value.
- Ruled out: a closed path: permit-ok runs and supply is not zero.

### Questions

- The code is unverified; the finding stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
