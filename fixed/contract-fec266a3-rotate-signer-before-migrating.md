---
id: contract-fec266a3-rotate-signer-before-migrating
format: 2
title: Session signers of this account would stop counting once they take real code
status: confirmed
severity: INFORMATIONAL
justification: No session signer is set; one the owner adds later stops counting with real code, and the owner can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  code: verified
  code_url: https://etherscan.io/address/0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea#code
  copies: 739
  family: 6804d8782770450edbf64692c48de82d
  admin: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any ECDSA session signer with removeSessionSignerAtIndex and addSessionSignerAddress before its
  account takes real code.
evidence_level: source
checks:
- id: delegation
  code: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  is: delegation
  target: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  says: the account is an EIP-7702 delegation to the DSRV smart account logic
  for:
  - evidence-2
  - what
  - whose
- id: owner-self
  call: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  fn: owner()(address)
  is: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  says: the account's owner is the account itself
  for:
  - whose
- id: owner-nonce
  nonce: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  is: 1
  says: the account's own key has sent a transaction and is live
  for:
  - action
- id: sessions-none
  call: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  fn: activeSignerCount()(uint256)
  is: '0'
  says: no session signer is active at the block
  for:
  - evidence-2
  - justification
  - what
- id: session-ecdsa
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/DSRVSmartAccount.sol
  line: 873
  has: return _verifyECDSASignature(hash, signatureData, ecdsaSigner);
  says: an ECDSA session signer is checked by ECDSA recovery against its stored address
  for:
  - evidence-1
  - justification
  - what
- id: recover-compare
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/DSRVSmartAccount.sol
  lines:
  - 932
  - 933
  has: recovered == expectedSigner
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: session-p256
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/DSRVSmartAccount.sol
  lines:
  - 876
  - 887
  has: WebAuthnVerifier.verify({
  says: a passkey session signer is checked by WebAuthn, not by ECDSA recovery
  for:
  - what
- id: add-session
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/auth/SessionAuthorization.sol
  line: 97
  has: function addSessionSignerAddress(address signer, uint48 expiresAt) external onlyOwner {
  says: the owner adds ECDSA session signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove-session
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/auth/SessionAuthorization.sol
  line: 167
  has: function removeSessionSignerAtIndex(uint256 index, bytes calldata signer) external onlyOwner {
  says: the owner removes a session signer
  for:
  - action
  - evidence-1
  - justification
- id: only-owner
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/auth/SingleOwner.sol
  line: 30
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: owner-only functions are called by the account itself
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fec266a3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: a dormant migration notice (no session signer at the block); the refuter
    agreed'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegation, the absence of active session signers, the ECDSA-only check of session signers and the owner-only add and remove functions are all backed by passing checks. The card states the path is dormant. INFORMATIONAL fits."
  claims: "cdfd6f3e1595feb5a99b683eeb1c4705ed06362171ca7fd52c04803173be3119"
related: []
---

## What happens

This account runs DSRV smart account logic through an EIP-7702 delegation and accepts calls signed by session signers its owner adds. No session signer is set today. An ECDSA session signer whose account takes real code stops counting; a passkey signer or a delegation keeps working.

## Evidence

- [The account logic](https://etherscan.io/address/0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea#code) checks an ECDSA session signer only by recovering its address; the owner adds and removes signers.
- [The account](https://etherscan.io/address/0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0) delegates to that logic and has no active session signer.

## Reviewer notes

### Mechanism

execute and tryExecute decode a SignatureWrapper and call _isValidSignatureFromComponents. For the Session type it loads the stored signer at signerIndex; an ECDSA signer is checked by _verifyECDSASignature (DSRVSmartAccount line 873), which requires ECDSA.tryRecover to return the stored address (lines 932-933). A P256 signer is checked by WebAuthn (lines 876-887). There is no ERC-1271 call for a session signer. The owner (the account itself, msg.sender == address(this), SingleOwner line 30) adds ECDSA signers with addSessionSignerAddress (SessionAuthorization line 97) and removes them with removeSessionSignerAtIndex (line 167). At the block activeSignerCount() is 0, so the path is dormant; the owner key is live (account nonce 1) and can add a signer at any time. Under EIP-8151 a stored ECDSA session signer whose account takes real code no longer recovers, so its signed batches fail until the owner replaces it; the owner still acts directly with executeBatch and by its own signature, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 739 addresses run this code.
- Ruled out: an ERC-1271 path for session signers: the session branch only recovers with ECDSA or verifies WebAuthn (lines 865-890), and isValidSignature refuses session signers (line 651).
- Ruled out: the recover signer: it acts by msg.sender (line 467), not by a signature, and getRecoverSigner() is zero at the block.
- Ruled out: the owner's own key: owner signatures are checked against address(this) (line 864); that is a separate issue already filed for this address as contract-fec266a3-7702-own-key-only.
- Ruled out: a fixed gas amount: the logic uses OpenZeppelin ECDSA.tryRecover with the ecrecover builtin and all gas; nothing breaks with nobody migrating.
- Ruled out: other copies: the row stands for 739 addresses running the same logic with their own signers; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
