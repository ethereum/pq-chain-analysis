---
id: komethburn-0a6d4fbe-rotate-signer-before-migrating
format: 2
title: NFT burn-to-mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4'
  name: KomethBurn
  code: verified
  code_url: https://etherscan.io/address/0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4'
  file: contracts/project/kometh/KomethBurn.sol
  lines:
  - 68
  - 79
  has: '"INVALID_SIGNATURE"'
  says: burn requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4'
  file: contracts/project/kometh/KomethBurn.sol
  line: 117
  has: return ECDSA.recover(digest, _sign);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4'
  file: contracts/project/kometh/KomethBurn.sol
  lines:
  - 122
  - 123
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4'
  fn: signer()(address)
  is: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  says: the signer is set at the block
  for:
  - what
- id: signercode
  code: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4'
  fn: owner()(address)
  is: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  is: 268
  says: the owner has sent 268 transactions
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
- who: r-0a6d4fbe, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KomethBurn''s burn accepts a request only when ECDSA.recover returns the stored signer (no ERC-1271
    path); the live owner (268 transactions, no code) replaces it with setSigner. Re-rated LOW to INFORMATIONAL,
    PQ-17: nothing breaks unless the signer''s account takes real code. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burn requires ECDSA.recover to equal the stored signer (KomethBurn.sol:68-79,117) with no ERC-1271 path; onlyOwner setSigner (122-124) lets a codeless live owner rotate it"
  claims: "7526d0b7560d19a904528cda55481d0c3663042c8338400f644669199a0cda9c"
related: []
---

## What happens

This contract burns a holder's NFTs and mints new ones only when the stored signer key has signed the request with ECDSA. If that signer's account takes real code, every burn fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [burn](https://etherscan.io/address/0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4#code) requires the address recovered from the signature to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x0a6d4fbe31ed0ac6b7492158156c99efe0b10cd4#code) lets the [owner](https://etherscan.io/address/0x83739a8ec78f74ed2f1e6256fea391db01f1566f), an account without code, replace the signer.

## Reviewer notes

### Mechanism

burn (KomethBurn.sol, lines 61-95) builds an EIP-712 digest of the burn contract, mint contract, token ids, quantity and msg.sender, recovers it with OpenZeppelin ECDSA.recover (line 117, which calls ecrecover) and requires the result to equal the stored signer (lines 68-79). It then burns each token the caller owns and calls mintTo on the mint contract. setSigner (lines 122-124, onlyOwner) replaces the signer at any time. At the block the signer is 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1, an account without code and with nonce 0; the owner is 0x83739a8ec78f74ed2f1e6256fea391db01f1566f, an account without code and with nonce 268.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: burn has none; it compares only the recovered address (lines 68-79).
- Ruled out: a direct path without a signature: burn is the only minting function and always checks the signature (lines 61-95).
- Ruled out: a proxy or implementation: the address has no proxy slots and is not upgradeable; it holds no ETH or priced tokens and had no calls in the 90 days to the block (scaffold facts).
- Ruled out: a rated effect under EIP-8151 alone: the recovery forwards all gas through ECDSA.recover, with no fixed gas amount; the signer has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
