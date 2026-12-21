---
id: gem721mintv2-1d5976d8-rotate-signer-before-migrating
format: 2
title: Open-edition mints stop if the settings signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the settings signer's account takes real code; the owner can update the settings."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c"
  name: "GEM721MintV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x77b35947d508012589a91ca4c9d168824376cc7d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh signer in updateSettings before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c"
  file: "src/GEM721MintV2.sol"
  line: 118
  has: "if (s.signer != ECDSA.recover(digest, pd.signature)) revert InvalidSignature();"
  says: "each mint signature must recover to the settings signer"
  for: [what, evidence-1]
- id: setter
  source: "0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c"
  file: "src/GEM721MintV2.sol"
  lines: [175, 176]
  has: "function updateSettings(Settings calldata newSettings) external onlyOwner {"
  says: "the owner replaces the settings, the signer among them"
  for: [justification, action]
- id: signer
  call: "0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c"
  fn: "settings()((address,address,uint256,address,uint256,address,address,uint256,uint256))"
  is: ["0x15082c97d806e645f4b367f514a88d73b165303b", "0xe561b9ccd7acfbfbe3495c73627cf7cb0417e68f", 25000000000000000, "0xe561b9ccd7acfbfbe3495c73627cf7cb0417e68f", 0, "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "0x72c5a3cfce11981a426cb964f282fb51a278b648", 998, 998]
  says: "the settings signer is 0x1508...303b"
  for: [evidence-2]
- id: signer-code
  code: "0x15082c97d806e645f4b367f514a88d73b165303b"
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
  note: "tools/verify_card.py, another model, from --prepare: purchase recovers each signature and requires s.signer (GEM721MintV2.sol:118); only the owner's updateSettings (175-176) replaces it, and the signer has empty code."
  claims: "cfc5387d103521bee1607382dad30ad887b11a4f3aeae548463d9362a06d700c"
related: []
---

## What happens

This open edition mints NFTs only against per-token signatures from the signer in its settings, recovered with ECDSA. If that signer's account takes real code, purchases stop until the owner updates the settings with another signer.

## Evidence

- [purchase](https://etherscan.io/address/0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c#code) recovers each token's signature and requires the settings signer.
- [updateSettings](https://etherscan.io/address/0x1d5976d8d7eb4db61b59967a65dc364b6226cb0c#code) is the owner's.

## Reviewer notes

### Mechanism

purchase (87-130) checks supply, allowance and payment, then for each token recovers the EIP-712 mint digest and requires it to equal s.signer (117-118), read from the Settings struct (32). updateSettings (175-176) is onlyOwner and writes the whole struct. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 21 of the post-snapshot rows (#465, task #1436).
- The signer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
