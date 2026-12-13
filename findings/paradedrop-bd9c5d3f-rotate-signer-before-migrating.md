---
id: paradedrop-bd9c5d3f-rotate-signer-before-migrating
format: 2
title: Allowlist mints need a stage signer the owner must keep rotating
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a stage signer's account takes real code; the owner sets the stages and their signers."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  name: "ParadeDrop"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaba5a66de92cd4c5c86e4c0aa8fa65ba83d3cd87"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set each allowlist stage's signer with updateMintSchedule, and rotate it before its account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  file: "project/collection-templates/payout-auto/ParadeDrop.sol"
  line: 318
  has: "if (ECDSA.recover(digest, signature) != stage.signer) revert InvalidAllowlistSignature();"
  says: "an allowlist voucher must recover to the stage's signer"
  for: [what, evidence-1]
- id: setter
  source: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  file: "project/collection-templates/payout-auto/ParadeDrop.sol"
  lines: [374, 374]
  has: "function updateMintSchedule(MintScheduleConfig calldata config) external onlyOwner {"
  says: "the owner writes the stages and their signers"
  for: [justification, action]
- id: stages
  call: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  fn: "allowlistStageCount()(uint256)"
  is: "0"
  says: "no allowlist stage is configured at the block"
  for: [what]
- id: team-signer
  call: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  fn: "teamReservedDrop()((uint256,uint256,uint256,uint256,bool,bytes32,address))"
  is: [0, 100, 1796697600, 1796699400, true, "0x0000000000000000000000000000000000000000000000000000000000000000", "0xb19076a9a5e864e3820a67593c71abc3eb947b79"]
  says: "the team drop's signer is 0xb190...7b79 and its window closed before the block"
  for: [what, evidence-2]
- id: team-signer-code
  code: "0xb19076a9a5e864e3820a67593c71abc3eb947b79"
  is: "empty"
  says: "the team drop's signer is a plain key"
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover must equal the stage signer (ParadeDrop.sol:318); onlyOwner updateMintSchedule (374) sets signers; no ERC-1271; dormant state stated and checked."
  claims: "8e06871ec9058aebf7258d826f4219eb4f67088031245ecc04e39a6273b9265b"
related: []
---

## What happens

This drop's allowlist mint needs a signature from its stage's signer, and the team-reserved mint from the team drop's signer. No allowlist stage is set at the block; the team drop's signer is set and its window closed. The owner sets both with updateMintSchedule and rotates them before they migrate.

## Evidence

- [mintSignedAllowlist](https://etherscan.io/address/0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9#code) requires the voucher to recover to the stage's signer.
- [updateMintSchedule](https://etherscan.io/address/0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9#code) is the owner's and writes each stage's signer, and the team drop's, 0xb190...7b79.

## Reviewer notes

### Mechanism

mintSignedAllowlist (294-330) reads the active stage, builds the EIP-712 digest over the stage epoch and nonce, and requires ECDSA.recover(digest, signature) == stage.signer (318); mintTeamReserved does the same for the team drop (356). updateMintSchedule (374-439) is onlyOwner and writes _allowlistStageDrops[i] with its signer (405). allowlistStageCount() is 0 at the block and the team drop's window (1,796,697,600 to 1,796,699,400) closed before block 26,590,000, so both paths are dormant, not closed; the team drop's signer is 0xb190...7b79. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 9 of the post-snapshot rows (#465, task #1436).
- No allowlist stage is configured at the block; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
