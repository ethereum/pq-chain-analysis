---
id: ecdsaproofsystem-1ac760d5-rotate-signer-before-migrating
format: 2
title: Proof system rejects proofs if its signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  name: ECDSAProofSystem
  code: verified
  code_url: https://etherscan.io/address/0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e#code
  copies: 2
  family: f8e7017de188aea3ad8a139320c537b1
  upgradeable: 'no'
  admin: '0xceaf908c05b277e92e89b51b281ec76305b9a141'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1122
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  file: src/proofSystems/ECDSAProofSystem.sol
  line: 68
  has: address recovered = ECDSA.recover(publicInputsHash, proof);
  says: verify recovers the signer of the proof with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  file: src/proofSystems/ECDSAProofSystem.sol
  line: 69
  has: return recovered == signer;
  says: a proof is valid only if the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  file: src/proofSystems/ECDSAProofSystem.sol
  lines:
  - 51
  - 53
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-only
  source: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile only
  for:
  - notes
- id: signer
  call: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  fn: signer()(address)
  is: '0xa86e00c06c259e896cf07b622c053fad0d4fa15e'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xa86e00c06c259e896cf07b622c053fad0d4fa15e'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: owner
  call: '0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e'
  fn: owner()(address)
  is: '0xceaf908c05b277e92e89b51b281ec76305b9a141'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xceaf908c05b277e92e89b51b281ec76305b9a141'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xceaf908c05b277e92e89b51b281ec76305b9a141'
  is: 54
  says: the owner has a nonce of 54, so its key has been used
  for:
  - action
- id: batch-tx
  tx: '0x4c8ec9f249336b90ee955e513d4a9d245b671db86ae99cb56978904f864d6e0f'
  to: '0x07f9e14feb43a6262141bfb598c09b678fd00163'
  ok: true
  says: a postAndVerifyBatch call whose calldata names this proof system succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ac760d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: with code at the signer, ecrecover returns nothing and ECDSA.recover reverts with ECDSAInvalidSignature,
    so every proof is rejected by a revert, not ''checks as false''; the card should say verify reverts (the card
    was edited after this answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ECDSA proof system: verify needs OZ 5.6 ECDSA recovery of the stored signer, owner can setSigner;
    PQ-17 INFORMATIONAL, candidate. Refuter objected that verify reverts rather than returning false for a signer
    with code; fixed: what-2 now says every proof is rejected (verify reverts).'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. ECDSA proof system: verify needs OZ 5.6 ECDSA recovery of the stored signer, owner can setSigner; PQ-17 INFORMATIONAL, candidate. Refuter objected that verify reverts rather than returning false for a signer with code; fixed: what-2 now says every proof is rejected (verify reverts)."
  claims: "cf08091173d6ce5e7b2b172e008edcb7c3be3705f866f6ee5a0d42dde58a5149"
related: []
---

## What happens

This proof system accepts a proof only if it is an ECDSA signature that recovers to one stored signer key. If that signer's account takes real code, every proof is rejected (verify reverts) until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x1ac760d5c985c635c18a3e5d9c5685f1ef2a721e#code) recovers the signer with ECDSA and returns whether it equals the stored signer; setSigner (owner only) replaces it.
- A [batch](https://etherscan.io/tx/0x4c8ec9f249336b90ee955e513d4a9d245b671db86ae99cb56978904f864d6e0f) posted with this proof system succeeded on 2026-11-04.

## Reviewer notes

### Mechanism

verify (ECDSAProofSystem.sol, lines 67-70) calls OpenZeppelin 5.6.0 ECDSA.recover on the raw digest and returns recovered == signer. ECDSA.recover calls only the ecrecover precompile (ECDSA.sol line 190); there is no ERC-1271 or code-size branch. signer is set in the constructor and by setSigner (lines 51-55, onlyOwner). At the block the signer is 0xa86e...a15e, an account with no code and a nonce of 0; the owner is 0xceaf...a141, an account with no code and a nonce of 54, which can call setSigner, transferOwnership and renounceOwnership. verify has no other guard: no pause, no window. Under EIP-8151 a signer whose account has real code recovers to nothing, so verify returns false for every proof until setSigner installs a new key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-first path: OpenZeppelin ECDSA 5.6.0 recover uses ecrecover only, and verify has no other branch (lines 67-70).
- Ruled out: a direct path beside the signature (PQ-19 step 3): the contract has only verify, setSigner and the Ownable functions; nothing accepts a proof without the signature.
- Ruled out: a check of a signature another party already holds (PQ-15): verify is a view called in the same transaction that posts the batch.
- Ruled out: the family's replay 0xf5956df118d7c338b74d3c8f973ad1779e13cfb5e2c2d0a37a2dd710bba456e7: its calldata does not name this address; it used the copy 0x23a2d3c9116c2014af076fda49b8c5825fedb3a8 (same code hash, its own signer 0xdf440256950bf6202ec503beb255b515714fe94c), so it is not cited here.
- Ruled out: a failure with nobody migrating: verify forwards all gas to the precompile through ECDSA.recover; the family's eip8151 replay run succeeds.

### Questions

- Which rollups list this proof system as allowed, and whose funds do they hold? This contract holds nothing; the batch calldata names it, but whose value depends on its verdict is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
