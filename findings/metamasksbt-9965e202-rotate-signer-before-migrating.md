---
id: metamasksbt-9965e202-rotate-signer-before-migrating
format: 2
title: MetaMask SBT minting stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  name: MetaMaskSBT
  code: verified
  code_url: https://etherscan.io/address/0x9965e202f25a59d3f39a6100e03edf89fe8c33bd#code
  copies: 2
  family: 6e06323d1bfe1949ef9e462ef64a00e3
  admin: '0xa13f7b45d505a541d72e9a82da304b84c119d5fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerificationSigner before moving the signing key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  file: MetaMaskSBT.sol
  line: 86
  has: if (ECDSA.recover(digest, signature) != verificationSigner) revert InvalidSignature();
  says: mint accepts only a signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  file: MetaMaskSBT.sol
  lines:
  - 99
  - 101
  has: verificationSigner = newSigner;
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: backend
  source: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  file: MetaMaskSBT.sol
  line: 23
  has: the backend's signing key
  says: the signer is the team's backend signing key
  for:
  - action
- id: signer
  call: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  fn: verificationSigner()(address)
  is: '0x44d1cca704b92b695768510d12f54bb407961299'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x44d1cca704b92b695768510d12f54bb407961299'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  fn: owner()(address)
  is: '0xa13f7b45d505a541d72e9a82da304b84c119d5fb'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xa13f7b45d505a541d72e9a82da304b84c119d5fb'
  min: 324
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
- id: open
  call: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  fn: mintOpen()(bool)
  is: true
  says: minting is open at the block
  for:
  - what
- id: price
  call: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  fn: mintPrice()(uint256)
  is: 0
  says: minting is free at the block
  for:
  - what
- id: no1271
  bytecode: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
- id: no1271oz
  bytecode: '0x9965e202f25a59d3f39a6100e03edf89fe8c33bd'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9965e202, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaMaskSBT (verified): mint (lines 79-93) gives one free token per wallet only with a signature
    recovering to verificationSigner (no code, never sent a transaction), via OpenZeppelin ECDSA, no ERC-1271 selector
    in either form, no fixed gas. The owner (no code, 324 transactions) can replace it with setVerificationSigner.
    Minting open, one token, 0 ETH. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW).
    The refuter agreed on every part; the 90-day activity figure is the tool''s own read.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA.recover == verificationSigner (MetaMaskSBT.sol:86), no 1271 selector either form, owner can rotate via setVerificationSigner (99-101); mintOpen true, price 0"
  claims: "3146b20dba58d6a8ff0d0ac09fc779f7d1ec467c91dea07931e4a0816f0065d0"
related: []
---

## What happens

This soulbound token mints one token per wallet to a caller who brings an EIP-712 signature from one stored signer key; minting is open and free. If that key's account takes real code, every mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x9965e202f25a59d3f39a6100e03edf89fe8c33bd#code) recovers the signature with ECDSA and reverts unless it equals the stored verificationSigner.
- [setVerificationSigner](https://etherscan.io/address/0x9965e202f25a59d3f39a6100e03edf89fe8c33bd#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

mint (MetaMaskSBT.sol lines 79-93) requires mintOpen, one mint per address and msg.value equal to mintPrice, hashes MintAuthorization(minter = msg.sender) under EIP-712, and reverts InvalidSignature unless ECDSA.recover of the signature equals verificationSigner (line 86). Under EIP-8151 a signer whose account has real code recovers nothing, so OpenZeppelin's recover reverts and no mint succeeds. setVerificationSigner (lines 99-103, onlyOwner) replaces the key with any non-zero address. At the block the signer is an EOA with no code and nonce 0 (an off-chain backend key, per the NatSpec), the owner is an EOA with nonce 324, mintOpen is true, mintPrice is 0 and totalSupply is 1. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 1626ba7e nor the OpenZeppelin 5.6 shifted form 0b135d3f is in the runtime code, and mint has only the ECDSA branch (line 86).
- Ruled out: a closed path: mintOpen is true at the block and the owner (an EOA that has sent 324 transactions) can reopen it anyway via setMintOpen.
- Ruled out: a direct mint without a signature: the only minting call is in mint (line 90); the owner has burn but no mint function.
- Ruled out: the minter's own account taking code does not matter: the minter is msg.sender and is never recovered.
- Ruled out: the one other address running this code is a separate row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
