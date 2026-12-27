---
id: somacard-b71e51b4-rotate-signer-before-migrating
format: 2
title: Genesis Card claims stop if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the voucher signer moves to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  name: SomaCard
  code: verified
  code_url: https://etherscan.io/address/0xb71e51b46160e127089a1465cb8292dcf8d6b9a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  file: src/SomaCard.sol
  lines:
  - 128
  - 129
  has: if (recovered != signer) revert BadSignature();
  says: claim recovers the voucher signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  file: src/SomaCard.sol
  lines:
  - 94
  - 96
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  fn: owner()(address)
  is: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  says: the owner that can call setSigner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - what
- id: pending
  call: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - evidence-2
- id: signer
  call: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  fn: signer()(address)
  is: '0xe425b747a1174acbd38440cfd9746e785d712803'
  says: the stored voucher signer
  for:
  - what
- id: signer-code
  code: '0xe425b747a1174acbd38440cfd9746e785d712803'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: minted
  call: '0xb71e51b46160e127089a1465cb8292dcf8d6b9a3'
  fn: minted()(uint256)
  is: '1'
  says: one card is minted of the 250
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b71e51b4, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SomaCard. claim mints a card for a voucher signed by one stored key; the owner can replace it with
    setSigner. PQ-17, INFORMATIONAL. The owner holds an EIP-7702 delegation, which can still call. The refuter agrees;
    no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires a voucher recovered to the stored signer, no ERC-1271; the owner's direct setSigner replaces it; 1 of 250 minted, read at the block."
  claims: "1ed6079a559baa61a6985a037be3b1e489525d6f351ad60398649a7a807723b1"
related: []
---

## What happens

Soma Genesis Card mints a numbered NFT to anyone who submits a voucher signed by one stored signer key; 1 of 250 cards is minted. If that signer's account takes real code, new claims fail until the owner sets another key; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xb71e51b46160e127089a1465cb8292dcf8d6b9a3#code) recovers the voucher signature with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0xb71e51b46160e127089a1465cb8292dcf8d6b9a3#code) lets the owner replace the signer; the owner is set and no ownership transfer is pending.

## Reviewer notes

### Mechanism

claim(to, claimId, signature) (SomaCard.sol lines 119-135) builds the EIP-712 hash of CardVoucher(to, claimId), recovers it with OpenZeppelin ECDSA.recover (line 128) and reverts with BadSignature unless the result equals the stored signer (line 129). It then marks claimId used and mints the next token, up to 250. setSigner (lines 94-98) is onlyOwner and replaces the signer with any non-zero address. At the block the signer is 0xe425b747a1174acbd38440cfd9746e785d712803, an account with no code and nonce 0, and the owner is 0x7fa70944eb2e093ce8199ae617d68cd910e0854b, an account with an EIP-7702 delegation (nonce 53); pendingOwner is zero. minted() is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim uses ECDSA.recover only (line 128); the src files have no isValidSignature.
- Ruled out: a direct mint without a voucher: the contract has no owner mint; claim is the only path that calls _safeMint (line 133).
- Ruled out: a rated voucher finding: the owner can already void outstanding vouchers by setSigner without anyone migrating, so migrating adds nothing for the holders.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
