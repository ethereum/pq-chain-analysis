---
id: cryptoartvault-14b12dec-rotate-signer-before-migrating
format: 2
title: Vault unlocks need an authority signer whose account must stay key-only
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the authority signer's account takes real code; the owner can set another signer."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  name: "CryptoartVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14b12dec45b3f13a9f256f089557f76b36f787b4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh authority signer with updateAuthoritySigner, and rotate it before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  line: 662
  has: "return signer == authoritySigner;"
  says: "an unlock signature must recover to the authority signer"
  for: [what, evidence-1]
- id: setter
  source: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  file: "src/CryptoartVault.sol"
  lines: [516, 521]
  has: "function updateAuthoritySigner(address newSigner) external onlyOwner {"
  says: "the owner replaces the authority signer"
  for: [justification, action]
- id: signer
  call: "0x14b12dec45b3f13a9f256f089557f76b36f787b4"
  fn: "authoritySigner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no authority signer is set at the block"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault releases a locked NFT only with an unlock signature from its authority signer, recovered with ECDSA. No authority signer is set at the block, so no unlock validates; the owner can set one and must rotate it before its account takes real code.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x14b12dec45b3f13a9f256f089557f76b36f787b4#code) requires the unlock signature to recover to the authority signer.
- [updateAuthoritySigner](https://etherscan.io/address/0x14b12dec45b3f13a9f256f089557f76b36f787b4#code) is the owner's.

## Reviewer notes

### Mechanism

_validateUnlockSignature (620-646) builds the content hash and calls _isValidSignature (654-663), which recovers it with ECDSA and returns signer == authoritySigner (662). updateAuthoritySigner (516-523) is onlyOwner. authoritySigner() is zero at the block, so the path is dormant, not closed. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 29 of the post-snapshot rows (#465, task #1436).
- No authority signer is set at the block; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
