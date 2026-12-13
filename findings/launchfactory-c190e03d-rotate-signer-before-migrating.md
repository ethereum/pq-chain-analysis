---
id: launchfactory-c190e03d-rotate-signer-before-migrating
format: 2
title: "Peer launches stop if the launch factory's signer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the pve signer's account takes real code; the owner can set another signer."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  name: "LaunchFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44568a59113af4d60ca32588eebd7bee4a4bdda6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh pve signer with setPveSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  file: "src/core/LaunchFactory.sol"
  line: 493
  has: "if (pveSigner == address(0) || ECDSA.recover(digest, signature) != pveSigner) revert InvalidPeerSignature();"
  says: "a peer launch must recover to the stored pve signer"
  for: [what, evidence-1]
- id: setter
  source: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  file: "src/core/LaunchFactory.sol"
  lines: [311, 313]
  has: "function setPveSigner(address signer) external onlyOwner {"
  says: "the owner replaces the pve signer"
  for: [justification, action]
- id: signer
  call: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  fn: "pveSigner()(address)"
  is: "0x85eb95d5c271a8b63551969efa5191aa8b815980"
  says: "the pve signer is 0x85eb...5980"
  for: [evidence-2]
- id: signer-code
  code: "0x85eb95d5c271a8b63551969efa5191aa8b815980"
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
  note: "tools/verify_card.py, another model, from --prepare: _launchPve (LaunchFactory.sol:493) requires ECDSA.recover == pveSigner, a plain key; onlyOwner setPveSigner (311) replaces it; no ERC-1271 path; peer launches need the signature."
  claims: "a510b27b17b05d8fa523e0e256dc0caade2941c4bf9fc71fdb97237379527c57"
related: []
---

## What happens

This launch factory allows an Omnichain launch only with a signature by its pve signer, recovered with ECDSA. If that signer's account takes real code, peer launches stop until the owner sets another signer.

## Evidence

- [_launchPve](https://etherscan.io/address/0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3#code) recovers the launch digest and requires the stored pve signer.
- [setPveSigner](https://etherscan.io/address/0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3#code) is the owner's.

## Reviewer notes

### Mechanism

_launchPve (479-499) checks the deadline, builds the launch digest and requires ECDSA.recover(digest, signature) == pveSigner (493). setPveSigner (311-314) is onlyOwner; zero disables the lane. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 97 of the post-snapshot rows (#465, task #1436).
- The signer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
