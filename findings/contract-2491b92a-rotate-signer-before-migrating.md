---
id: contract-2491b92a-rotate-signer-before-migrating
format: 2
title: Launchpad price signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed launches stop counting if the signer's account takes real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7#code
  copies: 2
  family: 2bd5fd43a428308c4f8ffa164fba16a1
  upgradeable: 'no'
  admin: '0xa586197e2642495191f73c798384267ab33028d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Have the owner call setPriceSigner with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  has: 82805260015afa15610ed1575f516001600160a01b03
  says: the runtime calls the ecrecover precompile with all gas and takes an address from it
  for:
  - justification
  - what
- id: noerc1271
  selector: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 call selector
  for:
  - justification
  - what
- id: signer
  call: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  fn: priceSigner()(address)
  is: '0x9296698ab7dCDe04D0E4B05d0d87cB21b6bC5CA2'
  says: the stored price signer is the address the launch transaction recovered
  for:
  - evidence-1
  - what
- id: ownerfn
  call: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  fn: owner()(address)
  is: '0xa586197E2642495191F73c798384267AB33028d3'
  says: the owner is an account
  for:
  - action
  - what
- id: setowner
  call: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  fn: setPriceSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000002'
  says: a non-owner cannot replace the signer; the owner's own call is shown by the owner check
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x9fba23e2ce6ab3c1fa22247d90b876802944029cf37a2a560d97dba91653bdb1'
  to: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  ok: true
  says: a launch call to this contract succeeded, recovering the price signer
  for:
  - evidence-1
  - what
- id: launchcount-now
  call: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  fn: launchCount()(uint256)
  is: '2'
  says: two launches exist at the pinned block
  for:
  - what
- id: launchcount-then
  call: '0x2491b92a149c37e8e86263ef3d02b3aa4e7d31a7'
  fn: launchCount()(uint256)
  at: 25898600
  is: '0'
  says: none before the last two launches, which were at blocks 25898642 and 25898644
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2491b92a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: card does not say the launchpad is idle (2 launches ever, none since block 25898644);
    add the sentence with launchcount-now and launchcount-then (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; state: the card does not say the launchpad has been idle: launchCount is 2
    and no launch since block 25898644. Resolved: the card was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover present, no 0x1626ba7e, priceSigner stored, owner-only setPriceSigner (reverts for non-owner), launch tx 0x9fba..bdb1 succeeded; no other card for this address"
  claims: "5ff3bcb46e3dbcff648cd76ebfc640236c68b814cfd0bada5f0a691995360191"
related: []
---

## What happens

The contract recovers a price signer's ECDSA signature when a launch is created. Two launches exist, none since block 25898644. It never asks the signer through ERC-1271, so a signer whose account takes real code stops counting. The owner can replace the signer; an EIP-7702 delegation keeps working.

## Evidence

- [Launch creation](https://etherscan.io/tx/0x9fba23e2ce6ab3c1fa22247d90b876802944029cf37a2a560d97dba91653bdb1) succeeded with a signature from the price signer.

## Reviewer notes

### Mechanism

Unverified code (bytecode only). The runtime has one ecrecover staticcall (precompile 1, all gas) and no 0x1626ba7e selector, so the recovered address is only compared with the stored price signer, read by priceSigner(). setPriceSigner(address) is owner-only (OpenZeppelin 5 Ownable error for a non-owner) and the owner is an account with no code. The traced launch transactions 0x9fba..bdb1 and 0x8827..f91d recovered the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the 0x1626ba7e selector is absent from the runtime.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas.
- Ruled out: a direct owner shortcut doing what the signature does: not shown, the code is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
