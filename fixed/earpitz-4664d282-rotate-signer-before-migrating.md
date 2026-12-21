---
id: earpitz-4664d282-rotate-signer-before-migrating
format: 2
title: Earpitz whitelist reservations stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4664d282072bff886fadcb2a7e20fe737c58fdca'
  name: Earpitz
  code: verified
  code_url: https://etherscan.io/address/0x28b21fc906804e7ee49af44043fbae4ec887ea91#code
  proxy_of: '0x28b21fc906804e7ee49af44043fbae4ec887ea91'
  copies: 1
  upgradeable: 'yes'
  admin: '0x22c58d566a9c9139592790eef5fe3357f9661df7'
value:
  usd: 18
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code, and before reopening reservations.
evidence_level: source
checks:
- id: verify
  source: '0x28b21fc906804e7ee49af44043fbae4ec887ea91'
  file: contracts/Earpitz.sol
  lines:
  - 357
  - 359
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: reserve-sig
  source: '0x28b21fc906804e7ee49af44043fbae4ec887ea91'
  file: contracts/Earpitz.sol
  line: 118
  has: require(_verifySignature(keccak256(abi.encode(msg.sender, maxAmount)), signature), "Signature does not match");
  says: whitelistReserve requires the signer's signature over the caller and its allowance
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x28b21fc906804e7ee49af44043fbae4ec887ea91'
  file: contracts/Earpitz.sol
  lines:
  - 294
  - 296
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstatus
  source: '0x28b21fc906804e7ee49af44043fbae4ec887ea91'
  file: contracts/Earpitz.sol
  lines:
  - 290
  - 292
  has: function setStatus(Status _status) external onlyOwner {
  says: the owner opens and closes reservations
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x4664d282072bff886fadcb2a7e20fe737c58fdca'
  fn: signer()(address)
  is: '0x13dC6B0FAf1dcD754A7337C47476741aF123e53F'
  says: the stored signer key at the block
  for:
  - what
- id: status
  call: '0x4664d282072bff886fadcb2a7e20fe737c58fdca'
  fn: status()(uint8)
  is: '0'
  says: reservations are CLOSED at the block
  for:
  - what
- id: owner
  call: '0x4664d282072bff886fadcb2a7e20fe737c58fdca'
  fn: owner()(address)
  is: '0x22c58D566a9C9139592790eef5fE3357F9661dF7'
  says: the owner that can replace the signer and reopen reservations
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x22c58d566a9c9139592790eef5fe3357f9661df7'
  is: 173
  says: the owner account has sent transactions and is live
  for:
  - evidence-2
  - justification
- id: used
  call: '0x4664d282072bff886fadcb2a7e20fe737c58fdca'
  fn: whitelistReservationCount()(uint256)
  is: '3314'
  says: 3,314 whitelist reservations were made through the signed path
  for:
  - what
- id: impl
  storage: '0x4664d282072bff886fadcb2a7e20fe737c58fdca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028b21fc906804e7ee49af44043fbae4ec887ea91'
  says: the proxy runs the Earpitz implementation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r46-4664d282, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Earpitz proxy (copy in use of 0x28b21fc9): whitelist reservations need the stored signer''s ECDSA
    signature; the live owner can replace it, reopen and upgrade. PQ-17 migration notice, INFORMATIONAL from LOW.
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reservations compare ecrecover with the stored signer; setSigner and setStatus onlyOwner; status 0; owner EOA with 173 txs"
  claims: "2a47cf40115de1e9d7b897ad5a826d4968ee7425277d26530b7d03d1bce4966f"
related: []
---

## What happens

This Earpitz NFT contract takes paid whitelist reservations only with an ECDSA signature from one stored signer key. If that key's account takes real code, the signature fails; an EIP-7702 delegation keeps working. Reservations are closed now; the owner can reopen them and replace the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x28b21fc906804e7ee49af44043fbae4ec887ea91#code) recovers the signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x22c58d566a9c9139592790eef5fe3357f9661df7) can replace the signer with setSigner and reopen reservations with setStatus.

## Reviewer notes

### Mechanism

The proxy delegates to the Earpitz implementation (EIP-1967 slot). whitelistReserve (lines 105-145) requires status RESERVE, then _verifySignature(keccak256(abi.encode(msg.sender, maxAmount))) (line 118), which recovers the eth-signed hash with ECDSA and compares it with the stored signer (lines 357-359). setSigner (lines 294-296) and setStatus (lines 290-292) are onlyOwner. At block 26,438,999 status is CLOSED (0), the signer is 0x13dC...e53F (no code, nonce 0, presumed live), the owner is an account without code with nonce 173, and whitelistReservationCount is 3,314, so the signed path was used. Upgrades go through UUPS _authorizeUpgrade, onlyOwner (line 103).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 357-359).
- Ruled out: a closed-for-good path: status is CLOSED, but setStatus is onlyOwner and the owner is a live account (nonce 173, no code), so reservations can reopen.
- Ruled out: a direct call by the signer that does the same act: the signer only authorises others; waitlistReserve needs no signature but is a separate, signature-free reservation; the owner can mint by airdrop without a signature.
- Ruled out: the implementation 0x28b21fc9 on its own: its constructor disables initializers; this proxy is the address in use.
- Ruled out: a break with nobody migrating: the recovery goes through the precompile with all gas forwarded by the library; no fixed gas amount in Earpitz.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
