---
id: sawaspotlight001-9717077d-rotate-signer-before-migrating
format: 2
title: Sawa Spotlight allowlist signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mints stop if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  name: SawaSpotlight001
  code: verified
  code_url: https://etherscan.io/address/0x9717077d99971235d3f80f0013f3bc0f1fe4b00b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  file: contracts/SawaSpotlight001.sol
  lines:
  - 67
  - 70
  has: signer == digest.recover(_signature)
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: allowlist
  source: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  file: contracts/SawaSpotlight001.sol
  lines:
  - 97
  - 105
  has: signatureVerified(msg.sender, _signature)
  says: allowlistMint requires a signature over the caller from the signer
  for:
  - what
- id: setsigner
  source: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  file: contracts/SawaSpotlight001.sol
  lines:
  - 135
  - 137
  has: function setSigner(address _signer) external onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sale-setters
  source: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  file: contracts/SawaSpotlight001.sol
  lines:
  - 127
  - 133
  has: function setIsAllowlistSaleActive(bool _isAllowlistSaleActive) external onlyOwner
  says: the owner opens or closes the sales
  for:
  - what
- id: owner
  call: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  fn: owner()(address)
  is: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
  is: 44
  says: the owner has sent 44 transactions
  for:
  - notes
- id: signer
  call: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  fn: signer()(address)
  is: '0xceff654dfb9d1fe2ffe7b325bea007334cc7ae27'
  says: the stored allowlist signer at the block
  for:
  - notes
- id: signer-eoa
  code: '0xceff654dfb9d1fe2ffe7b325bea007334cc7ae27'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: allow-off
  call: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  fn: isAllowlistSaleActive()(bool)
  is: false
  says: the allowlist sale is closed at the block
  for:
  - what
- id: public-off
  call: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  fn: isPublicSaleActive()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - what
- id: minted
  call: '0x9717077d99971235d3f80f0013f3bc0f1fe4b00b'
  fn: getCurrentTokenId()(uint256)
  is: 46
  says: 46 tokens are minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9717077d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: SawaSpotlight001 allowlist mint accepts only a plain ECDSA signature from
    one stored signer (no ERC-1271); the owner can replace it with setSigner. Both sales closed at the block; the
    owner can reopen them. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint requires signer == digest.recover (SawaSpotlight001.sol:67-70); setSigner is onlyOwner (135-137); owner is codeless EOA; both sale flags read false."
  claims: "d10836f47c5cf2f1c84aa57587d680496bf0ff03d6ce859ad34ce39c7d5e6b01"
related: []
---

## What happens

This NFT's allowlist mint accepts a buyer only with an ECDSA signature from one stored signer key. If that key's account takes real code, allowlist mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working. Both sales are closed at this block; the owner can reopen them.

## Evidence

- [signatureVerified](https://etherscan.io/address/0x9717077d99971235d3f80f0013f3bc0f1fe4b00b#code) requires the stored signer to equal the ECDSA-recovered address; setSigner (owner only) replaces it.

## Reviewer notes

### Mechanism

allowlistMint (lines 97-109) runs signatureVerified (lines 60-72): it hashes the caller's address as an eth_sign message, recovers it with OpenZeppelin ECDSA and requires the stored signer to match. setSigner (lines 135-137, onlyOwner) replaces the signer. The owner is an account with no code and 44 transactions. Both sale flags are false at the block, set by owner-only setters (lines 127-133). The public mint (lines 86-95) needs no signature and is the alternative path when the owner opens it. 46 tokens of 2,000 are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: signatureVerified compares only the ECDSA-recovered address (lines 67-70).
- Ruled out: a path closed for good: both sale flags are false at the block, but the owner, an account with no code that has sent transactions, can set them again (lines 127-133).
- Ruled out: a rated issue: no fixed gas amount; the recovery is OpenZeppelin ECDSA, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
