---
id: odds-fd248dca-rotate-signer-before-migrating
format: 2
title: Signed drops stop if the Odds verifier moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A signed drop needs the stored verifier's ECDSA signature; the owner can replace that key before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd248dca94c2fa2f335b0c6f00e081f6095354fa'
  name: Odds
  code: verified
  code_url: https://etherscan.io/address/0xfd248dca94c2fa2f335b0c6f00e081f6095354fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9183232c85fef8309439ca63c528754d031326c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the verifier with setOperators before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfd248dca94c2fa2f335b0c6f00e081f6095354fa'
  file: contracts/drops/Odds.sol
  line: 196
  has: if (_verifier != ECDSA.recover(digest, signature)) {
  says: the recovered address must equal the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xfd248dca94c2fa2f335b0c6f00e081f6095354fa'
  file: contracts/drops/Odds.sol
  lines:
  - 190
  - 200
  has: ECDSA.recover(digest, signature)
  says: the signed drop is the entry point that reads the signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfd248dca94c2fa2f335b0c6f00e081f6095354fa'
  file: contracts/drops/Odds.sol
  lines:
  - 129
  - 132
  has: function setOperators(address manager, address verifier) external onlyOwner {
  says: the owner replaces the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfd248dca94c2fa2f335b0c6f00e081f6095354fa'
  fn: owner()(address)
  is: '0x9183232c85fef8309439ca63c528754d031326c6'
  says: the owner that can rotate the key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fd248dca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Odds checks each signed drop with ECDSA against a private _verifier that setOperators replaces
    under onlyOwner. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The refuter
    agreed: the verifier has no code at the block, the owner is live, and the drop is open (197 of 999 minted).'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Odds requires _verifier == ECDSA.recover(digest, signature) at line 196, and setOperators replaces that key under onlyOwner (lines 129-132)."
  claims: "0417ec3b1516355ac3fff2a9279e00fc1316d4bb58f38befe9653336b9b67519"
related: []
---

## What happens

Odds checks drop signatures with ECDSA and requires the recovered address to equal the stored verifier. If that key takes real code the recovery returns nothing and every signed drop is refused until the owner sets a new verifier.

## Evidence

- [Odds.sol](https://etherscan.io/address/0xfd248dca94c2fa2f335b0c6f00e081f6095354fa#code) recovers the drop signature with ECDSA and requires it to equal the stored verifier.
- [setOperators](https://etherscan.io/address/0xfd248dca94c2fa2f335b0c6f00e081f6095354fa#code) lets the owner replace the verifier at any time.

## Reviewer notes

### Mechanism

Odds.sol line 196 requires _verifier == ECDSA.recover(digest, signature) in the signed drop. _verifier is a private storage address (line 39) set in the initializer (line 75) and replaced by setOperators under onlyOwner (lines 129-132).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on it.
- Ruled out: no way to rotate: setOperators (lines 129-132) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the signed drop has no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the verifier is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
