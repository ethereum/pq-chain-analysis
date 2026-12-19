---
id: focstorefrontfactory-1174894e-rotate-signer-before-migrating
format: 2
title: Storefront creation stops if the creator-core attester takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the attester's account takes real code; the owner can set another attester."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1174894ef3a29394c4acca049538f2bed0627e48"
  name: "FocStorefrontFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1174894ef3a29394c4acca049538f2bed0627e48#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh creator-core attester with setCreatorCoreAttester before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x1174894ef3a29394c4acca049538f2bed0627e48"
  file: "contracts/FocStorefrontFactory.sol"
  line: 74
  has: "if (ECDSA.recoverCalldata(digest, signature) != creatorCoreAttester) revert CreatorAttestationInvalid();"
  says: "an attestation must recover to the stored creator-core attester"
  for: [what, evidence-1]
- id: setter
  source: "0x1174894ef3a29394c4acca049538f2bed0627e48"
  file: "contracts/CreatorCoreFactoryBase.sol"
  lines: [67, 70]
  has: "function setCreatorCoreAttester(address attester_) external onlyOwner"
  says: "the owner replaces the attester"
  for: [justification, action]
- id: attester
  call: "0x1174894ef3a29394c4acca049538f2bed0627e48"
  fn: "creatorCoreAttester()(address)"
  is: "0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e"
  says: "the attester is 0xc8c0...6d2e"
  for: [evidence-2]
- id: attester-code
  code: "0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e"
  is: "empty"
  says: "the attester is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createStorefrontWithCoreAttestation (FocStorefrontFactory.sol:74) requires ECDSA recovery equal to creatorCoreAttester, an empty-code key; setCreatorCoreAttester is onlyOwner."
  claims: "41c1fc15726f410e84bc07b8d7fa12635f3c2e24404b7ecee5383a22cd7ac07f"
related: []
---

## What happens

This factory creates storefronts for creator-core collections, and a storefront for an existing collection needs an attestation signed by its creator-core attester. If that signer's account takes real code, those creations stop until the owner sets another attester.

## Evidence

- [createStorefrontWithCoreAttestation](https://etherscan.io/address/0x1174894ef3a29394c4acca049538f2bed0627e48#code) recovers the attestation and requires creatorCoreAttester.
- [setCreatorCoreAttester](https://etherscan.io/address/0x1174894ef3a29394c4acca049538f2bed0627e48#code) is the owner's.

## Reviewer notes

### Mechanism

createStorefrontWithCoreAttestation (53-80) checks the attestation over the collection, implementation, code hashes and deadline, recovering it with ECDSA and comparing it with creatorCoreAttester (74); the other branch calls _requireCreatorCoreAttestation, which ends in _recover and the same comparison (178-194). setCreatorCoreAttester (67-70) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 4 of the post-snapshot rows (#465, task #1436).
- The attester is a plain key with nonce 0; the factory holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
