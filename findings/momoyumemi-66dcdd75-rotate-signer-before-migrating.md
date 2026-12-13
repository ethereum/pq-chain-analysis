---
id: momoyumemi-66dcdd75-rotate-signer-before-migrating
format: 2
title: Momoyumemi metadata actions stop if the curator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the curator account takes real code; the owner can replace the curator key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  name: Momoyumemi
  code: verified
  code_url: https://etherscan.io/address/0x66dcdd758a4dd80c5386a2dc85997e94448719f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xadf8f27f0076080a69dbe4c6d295282dccc9f2dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2113
impact: liveness
action: Replace the curator key with setActionSigner before its account moves to real code, unless that code answers
  ERC-1271.
evidence_level: source
checks:
- id: curator
  source: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  file: src/Momoyumemi.sol
  line: 240
  has: if (!SignatureChecker.isValidSignatureNow(actionSigner, execution.digest, curatorSignature)) {
  says: executeMetadataAction checks the curator signature against the stored actionSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-first
  source: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  file: lib/creator-token-standards/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 30
  - 31
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is first recovered with ECDSA and accepted if it matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  file: lib/creator-token-standards/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: only when ECDSA does not match is the signer asked through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: setter
  source: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  file: src/Momoyumemi.sol
  lines:
  - 121
  - 126
  has: function setActionSigner(address newSigner) external onlyOwner {
  says: the owner can replace the curator key with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  fn: actionSigner()(address)
  is: '0x9d32e2ebe2406cc0bf76e03273728070d316d860'
  says: the curator key is set at the block
  for:
  - what
- id: signer-eoa
  code: '0x9d32e2ebe2406cc0bf76e03273728070d316d860'
  is: empty
  says: the curator account has no code at the block
  for:
  - what
- id: owner
  call: '0x66dcdd758a4dd80c5386a2dc85997e94448719f9'
  fn: owner()(address)
  is: '0xadf8f27f0076080a69dbe4c6d295282dccc9f2dd'
  says: the owner who can call setActionSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xadf8f27f0076080a69dbe4c6d295282dccc9f2dd'
  is: 297
  says: the owner account has sent 297 transactions, so it is live
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-66dcdd75, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Momoyumemi (verified): executeMetadataAction reverts unless the stored curator key signs (Momoyumemi.sol
    line 240), checked with OpenZeppelin 4.8.0 SignatureChecker, which tries ECDSA first and calls ERC-1271 only
    when that does not match (per LESSONS, 4.x and 5.0 give a notice, 5.1 and later do not). Re-rated LOW to INFORMATIONAL,
    PQ-17: metadata actions stop only if the curator key 0x9d32...d860 (no code, nonce 0, presumed live) moves to
    code that does not answer ERC-1271, and the owner (no code, 297 transactions; ownership cannot be renounced)
    can replace it with setActionSigner first. 0 ETH; whose empty. The holder''s own signature on the same function
    is a separate shortcut, not folded in. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: actionSigner checked by OZ 4.8 SignatureChecker, tryRecover before ERC-1271 (lines 30-40); onlyOwner setActionSigner; owner nonce 297"
  claims: "d977b312fb1f6438a6287ea263e46b1b047058db5870ef9443ac4480666be087"
related: []
---

## What happens

This NFT collection changes a token's metadata only with a signature from its stored curator key, checked with ECDSA first. If that account takes real code that does not answer ERC-1271, metadata actions stop until the owner sets a new key.

## Evidence

- [executeMetadataAction](https://etherscan.io/address/0x66dcdd758a4dd80c5386a2dc85997e94448719f9#code) requires the curator's signature, tried with ECDSA before ERC-1271.
- The [owner](https://etherscan.io/address/0xadf8f27f0076080a69dbe4c6d295282dccc9f2dd) can replace the curator key with setActionSigner.

## Reviewer notes

### Mechanism

executeMetadataAction calls _validateMetadataAction, which builds the EIP-712 digest and requires SignatureChecker.isValidSignatureNow(actionSigner, digest, curatorSignature) (Momoyumemi.sol line 240). The bundled OpenZeppelin 4.8.0 SignatureChecker tries ECDSA.tryRecover first (lines 30-31) and falls back to an ERC-1271 staticcall to the signer only when that does not match (lines 35-40). Under EIP-8151 the recovery returns nothing once the curator account has real code, so the action then passes only if that code answers ERC-1271. setActionSigner (lines 121-126, onlyOwner) replaces actionSigner with any non-zero address. At the block actionSigner is 0x9d32...d860, an account with no code and nonce 0; the owner is 0xadf8...f2dd, an account with no code and nonce 297, and renounceOwnership is disabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271-first path: OpenZeppelin 4.8.0 SignatureChecker tries ECDSA first and asks ERC-1271 only as a fallback (lines 30-40), so a curator whose new code does not answer ERC-1271 loses the path.
- Ruled out: an owner path that sets an existing token's metadata without the curator: _customTokenURI is written only by mintBurnBacked (a new token) and _applyMetadataAction (lines 164, 284).
- Ruled out: the holder signature on the same function: a holder can skip it by being the executor and calling directly (line 245), so it is a separate signed shortcut, not this card.
- Ruled out: a fixed gas amount: the recovery goes through the Solidity ecrecover builtin with all gas; no replays are listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
