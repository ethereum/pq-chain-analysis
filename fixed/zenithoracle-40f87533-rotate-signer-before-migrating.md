---
id: zenithoracle-40f87533-rotate-signer-before-migrating
format: 2
title: ZenithOracle prices stop when its signer key's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Only a key in the stored signer set may push quotes; the owner can add a new one first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40f87533706b7cafefdc0a34f2529cab0f6367ac"
  name: "ZenithOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40f87533706b7cafefdc0a34f2529cab0f6367ac#code
  proxy_of: "0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2"
  copies: 1
  family: "0x4f5831ad57b5cffab634c13bf148916ccdc87998149cea225266f3764cb699b8"
  upgradeable: "yes"
  admin: "0x17e3c2c0b684d56688102ceb67cc60d876955091"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Add a new signer with zenithSetSigner before the current signer key's account takes code.
evidence_level: source
checks:
- id: update-src
  source: "0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2"
  file: src/ZenithOracle.sol
  lines: [129, 140]
  has: "if (!zenithSigners[signer]) revert NotAuthorisedSigner();"
  says: zenithUpdatePrices accepts quotes only from a key in the stored zenithSigners set
  for: [what, evidence-1, justification]
- id: recover-src
  source: "0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2"
  file: src/ZenithOracle.sol
  line: 135
  has: "address signer = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(zenithHashPrices(publishTimeMs, ids, bids, asks)), sig);"
  says: the quote's signer is recovered with ecrecover, no ERC-1271 path
  for: [what, justification]
- id: set-src
  source: "0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2"
  file: src/ZenithOracle.sol
  line: 92
  has: "function zenithSetSigner(address signer, bool enabled) external onlyOwner {"
  says: the owner adds or removes price signers by a call
  for: [action, justification, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: zenithUpdatePrices accepts quotes only from keys in the stored zenithSigners set recovered with ecrecover (update-src, recover-src); the owner adds a new signer by a call (set-src)"
  claims: "b08825bcb92896e4ea8b187edba5e22e77945809d19da0373d0b2fee8ef3186b"
related: []
---

## What happens

This ZenithOracle instance takes price quotes only from keys in its stored zenithSigners set, recovered with ecrecover. If a signer key's holder moves that account to real code, quotes stop until the owner adds a new signer.

## Evidence

- [zenithUpdatePrices](https://etherscan.io/address/0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2#code) recovers each quote's signer and requires the stored signer set.
- [zenithSetSigner](https://etherscan.io/address/0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2#code) adds or removes signers by the owner's call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of ZenithOracle 0xc3f21a208f06ee3dbe8b44f60a8d01748f30a2c2 with an admin slot set. zenithUpdatePrices (src/ZenithOracle.sol lines 129-148) is permissionless and recovers each batch's signer (line 135) against the zenithSigners allowlist; there is no ERC-1271 path. The owner (0x17e3c2c0b684d56688102ceb67cc60d876955091 per the scaffold) can add a signer by a call (line 92), so the holder of the signer key rotates before migrating. Prices feed the paired Exchange instance, whose quotes age out (ZENITH_MAX_FUTURE_SKEW and the oracle max age), so a stalled oracle degrades trading rather than locking funds.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
