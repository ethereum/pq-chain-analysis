---
id: ratings-e4fc6f41-rotate-signer-before-migrating
format: 2
title: "Ratings stop if the contract's signer account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can set another signer."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe4fc6f41ec05b3f1645481425fc1e061a9abc654"
  name: "Ratings"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4fc6f41ec05b3f1645481425fc1e061a9abc654#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd6595f4e1cd11d48f798327ca647bbe716e478fb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh signer with setSignerAddress before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xe4fc6f41ec05b3f1645481425fc1e061a9abc654"
  file: "contracts/main/Ratings.sol"
  line: 206
  has: "return digest.recover(signature) == signerAddress;"
  says: "a rating signature must recover to the stored signer"
  for: [what, evidence-1]
- id: setter
  source: "0xe4fc6f41ec05b3f1645481425fc1e061a9abc654"
  file: "contracts/main/Ratings.sol"
  line: 96
  has: "function setSignerAddress(address signerAddress_) external onlyOwner {"
  says: "the owner replaces the signer"
  for: [justification, action]
- id: signer
  call: "0xe4fc6f41ec05b3f1645481425fc1e061a9abc654"
  fn: "signerAddress()(address)"
  is: "0x3a1fee9a3541bbbd1d0941b5b8f21e6e00c087ef"
  says: "the signer is 0x3a1f...87ef"
  for: [evidence-2]
- id: signer-code
  code: "0x3a1fee9a3541bbbd1d0941b5b8f21e6e00c087ef"
  is: "empty"
  says: "the signer is a plain key"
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
  note: "tools/verify_card.py, another model, from --prepare: rate (Ratings.sol:112) needs checkSignature (206) to recover the stored signer; setSignerAddress (96) is onlyOwner; no pause, end flag or ERC-1271 path exists, signer is a plain key."
  claims: "f522c6b44f73e157ec3a5d468128c7a127e72156f8fefb7445666f9dc274495f"
related: []
---

## What happens

This ratings contract accepts a rating only with a signature by its stored signer, recovered with ECDSA over an EIP-712 digest. If the signer's account takes real code, ratings stop until the owner sets another signer.

## Evidence

- [checkSignature](https://etherscan.io/address/0xe4fc6f41ec05b3f1645481425fc1e061a9abc654#code) recovers the rating digest and requires the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xe4fc6f41ec05b3f1645481425fc1e061a9abc654#code) is the owner's.

## Reviewer notes

### Mechanism

rate (112) calls checkSignature (183-207), which builds the EIP-712 digest of the rating and returns digest.recover(signature) == signerAddress (206). setSignerAddress (96-101) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 30 of the post-snapshot rows (#465, task #1436).
- The signer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
