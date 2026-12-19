---
id: stateoftheart-2b0bfa93-rotate-signer-before-migrating
format: 2
title: State of the Art merge signer must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Merging stops if the signer moves to real code; the owner or admin can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4'
  name: StateOfTheArt
  code: verified
  code_url: https://etherscan.io/address/0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa84234ee92a65e31af7ba40af58cd5b89e8b52b4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Replace the merge signer with setMergeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4'
  file: StateOfTheArt.sol
  line: 278
  has: ECDSA.recover(msgHash, sig) == mergeSigner
  says: merge recovers the signer with ECDSA and compares it with the stored mergeSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4'
  file: StateOfTheArt.sol
  lines:
  - 268
  - 269
  has: function setMergeSigner(address newMergeSigner) external adminOrOwner
  says: admin or owner can replace the merge signer
  for:
  - action
  - justification
- id: signer
  call: '0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4'
  fn: mergeSigner()(address)
  is: '0x6853AC5C7426d958301f2AdaB8E76879F757482D'
  says: the stored merge signer
  for:
  - what
- id: signer-eoa
  code: '0x6853ac5c7426d958301f2adab8e76879f757482d'
  is: empty
  says: the merge signer is a plain account today
  for:
  - justification
  - what
- id: merge-closed
  call: '0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4'
  fn: mergeOpen()(bool)
  is: false
  says: merging is closed at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b0bfa93, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: merge (StateOfTheArt.sol:275-278) needs ECDSA.recover == mergeSigner; setMergeSigner (268) lets admin/owner rotate; no ERC-1271 or direct path; mergeOpen false stated."
  claims: "c7adc0ed9dc226b03edb9580e721ce4fd758ea80dd7a53b3e2e52d95660aa634"
related: []
---

## What happens

Merging tokens needs a signature from the stored merge signer. If that signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. Merging is closed now.

## Evidence

- [merge](https://etherscan.io/address/0x2b0bfa93beb22f44e7c1be88efd80396f8d9f1d4#code) recovers the signature and compares it with the stored merge signer.

## Reviewer notes

### Mechanism

merge (StateOfTheArt.sol 275-278) requires mergeOpen and ECDSA.recover(hash, sig) == mergeSigner. setMergeSigner (268-269) replaces the signer and is callable by the admin or owner (modifier at 70-72). At the block the signer has no code, and mergeOpen is false; the owner or admin can reopen merging.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No direct-call alternative to the signed merge: merge requires the signature in every case (lines 275-278).
- Ruled out: No ERC-1271 path for a signer with real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
