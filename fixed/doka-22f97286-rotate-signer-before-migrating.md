---
id: doka-22f97286-rotate-signer-before-migrating
format: 2
title: Doka whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  name: Doka
  code: verified
  code_url: https://etherscan.io/address/0x22f9728672a2093b73046c1af26ea289381df2cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4797ca0ef1572dfe1a49e16a6d5481fdb526be41'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the whitelist signer with setSigner before its account moves to real code or before reopening the
  whitelist phase.
evidence_level: source
checks:
- id: recover
  source: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  file: src/Doka.sol
  line: 216
  has: if (ECDSA.recover(ethHash, signature_) != __signer) revert ErrInvalidSignature();
  says: a whitelist reservation reverts unless the ECDSA-recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: closed
  source: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  file: src/Doka.sol
  line: 202
  has: if (__phase == Phase.closed) revert ErrReserveClosed();
  says: reserve reverts while the phase is closed
  for:
  - what
- id: setsigner
  source: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  file: src/Doka.sol
  lines:
  - 304
  - 306
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  file: src/Doka.sol
  lines:
  - 308
  - 310
  has: function setPhase(Phase phase_) external onlyOwner {
  says: the owner can reopen reservations
  for:
  - what
- id: signer
  call: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  fn: signer()(address)
  is: '0x09385797554ab8bf8e9793e51a7c8505464e2903'
  says: the stored signer at the block
  for:
  - what
- id: phase
  call: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  fn: phase()(uint8)
  is: 0
  says: the reservation phase is closed at the block
  for:
  - what
- id: owner
  call: '0x22f9728672a2093b73046c1af26ea289381df2cd'
  fn: owner()(address)
  is: '0x4797ca0ef1572dfe1a49e16a6d5481fdb526be41'
  says: the owner that can replace the signer and reopen reservations
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4797ca0ef1572dfe1a49e16a6d5481fdb526be41'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x4797ca0ef1572dfe1a49e16a6d5481fdb526be41'
  min: 27
  says: the owner has sent transactions
  for:
  - justification
- id: signercode
  code: '0x09385797554ab8bf8e9793e51a7c8505464e2903'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22f97286, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Doka: whitelist reserve recovers an ECDSA signature and requires the stored signer; setSigner
    lets the owner (an account without code, 27 transactions) replace it. Reservations are closed at the block (phase
    0) and the owner can reopen them. Migration notice, PQ-17, INFORMATIONAL (from LOW). Refuter agreed; no corrections
    by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Doka.sol 216 requires the ECDSA-recovered address to equal the stored signer; setSigner and setPhase are onlyOwner; phase() is 0 (closed) at the block"
  claims: "f6fd35bbf521f22bc6a6efb4104cf5a8ff3bfc78497527f3352270e902fd039f"
related: []
---

## What happens

Doka takes paid whitelist reservations only with a signature from one stored signer key. If that key's account takes real code, whitelist reservations fail; an EIP-7702 delegation keeps working. Reservations are closed at this block; the owner can reopen them and replace the key.

## Evidence

- [reserve](https://etherscan.io/address/0x22f9728672a2093b73046c1af26ea289381df2cd#code) recovers the whitelist signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x22f9728672a2093b73046c1af26ea289381df2cd#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

reserve (Doka.sol, lines 185-299) reads the phase, price and stored signer; it reverts while the phase is closed (line 202) and refuses whitelist reservations outside the wl phase (line 203). For a whitelist reservation it hashes sender, amount and flag, recovers the signer with OpenZeppelin ECDSA and reverts with ErrInvalidSignature unless it equals the stored signer (line 216). Public reservations need no signature. setSigner (lines 304-306) and setPhase (lines 308-310) are onlyOwner. At the block the phase is 0 (closed), the signer is 0x09385797554ab8bf8e9793e51a7c8505464e2903 (no code, nonce 0, the address recovered in 196 reservation calls in 2023), and the owner is 0x4797ca0ef1572dfe1a49e16a6d5481fdb526be41, an account without code with nonce 27.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code check for the signer: reserve compares the ECDSA result only (line 216).
- Ruled out: path closed for good: the phase is closed but the owner, a live account without code, can reopen it with setPhase (lines 308-310).
- Ruled out: a direct path: public reservations need no signature, and the owner can mint with airdrop, but a whitelist reservation (two per wallet at the whitelist terms) has no path without the signer's signature.
- Ruled out: breaks by itself: ECDSA.recover forwards all gas; no fixed gas amount, and no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
