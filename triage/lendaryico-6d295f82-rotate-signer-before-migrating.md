---
id: lendaryico-6d295f82-rotate-signer-before-migrating
format: 2
title: KYC-gated purchases need a signer the owner must keep rotating
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the kyc signer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  name: "LendaryICO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952#code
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
action: Set a fresh kyc signer with setKycSigner, and rotate it before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  file: "project/contracts/KycSignatureGate.sol"
  lines: [108, 109]
  has: "if (recovered != signer) revert InvalidSignature();"
  says: "a KYC signature must recover to the stored kyc signer"
  for: [what, evidence-1]
- id: setter
  source: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  file: "project/contracts/ICO.sol"
  lines: [304, 306]
  has: "function setKycSigner(address _kycSigner) external onlyOwner {"
  says: "the owner replaces the kyc signer"
  for: [justification, action]
- id: signer
  call: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  fn: "kycSigner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no kyc signer is set at the block"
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

This ICO sells tokens only to buyers who present a KYC signature from its kyc signer, recovered with ECDSA. No kyc signer is set at the block, so no purchase passes; the owner sets one and must rotate it before its account takes real code.

## Evidence

- [_verifyAndConsumeKycSignature](https://etherscan.io/address/0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952#code) recovers the KYC signature and requires the stored signer.
- [setKycSigner](https://etherscan.io/address/0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952#code) is the owner's.

## Reviewer notes

### Mechanism

_verifyAndConsumeKycSignature (94-114) builds the KYC digest, recovers it with ECDSA.recover and requires the result to equal $.kycSigner (108-109); buyTokens calls it. setKycSigner (304-307) is onlyOwner and writes through _setKycSigner. kycSigner() is zero at the block, so the purchase path is dormant, not closed. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 89 of the post-snapshot rows (#465, task #1436).
- No kyc signer is set at the block; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
