---
id: nativebridge-e672915d-signer-key
format: 2
title: "Swap bridge refunds locked orders on two forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys refund orders already filled; the owner can replace both by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe672915d92983b1d642339eaad0ddd0f6807fc74#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum signatures on refunds."
evidence_level: source
checks:
- id: "refmm"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  line: 587
  has: "_verifyMMSignature(mmStructHash, mmSignature);"
  says: "a refund first checks the market maker's signature"
  for: [what, evidence-1]
- id: "refbe"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  line: 591
  has: "_verifySignature(refundStructHash, refundSignature);"
  says: "a refund then checks the backend signer's signature"
  for: [what, evidence-1]
- id: "mmver"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  lines: [665, 667]
  has: "require(marketMakerSigners[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the market maker signature is recovered with ECDSA and must come from an authorised key"
  for: [what, evidence-1, justification, action]
- id: "bever"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  lines: [674, 676]
  has: "require(signers[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the backend signature is recovered with ECDSA and must come from an authorised key"
  for: [what, evidence-1, justification, action]
- id: "sets"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  lines: [436, 439]
  has: "signers[signer] = isSigner;"
  says: "the owner authorises or revokes backend keys with setSigner"
  for: [evidence-2]
- id: "setmm"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  lines: [446, 449]
  has: "marketMakerSigners[signer] = isSigner;"
  says: "the owner authorises or revokes market maker keys with setMarketMakerSigner"
  for: [evidence-2]
- id: "lock"
  source: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  file: "src/periphery/NativeBridge.sol"
  line: 200
  has: "IERC20(quote.sellerToken).safeTransferFrom(msg.sender, address(this), quote.sellerTokenAmount);"
  says: "the tokens the bridge holds are users' order deposits"
  for: [what]
- id: "owner"
  call: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  fn: "owner()(address)"
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: "the owner at the block"
  for: [evidence-2]
- id: "threshold"
  call: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that needs 3 signatures"
  for: [evidence-2]
- id: "besigner"
  call: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  fn: "signers(address)(bool)"
  args: ["0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865"]
  is: true
  says: "backend key 0x03f00297 is authorised at the block"
  for: [what]
- id: "mmsigner"
  call: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  fn: "marketMakerSigners(address)(bool)"
  args: ["0x6e082210bdf8faf46f166386a1fc992f2ca26e00"]
  is: true
  says: "market maker key 0x6e082210 is authorised at the block"
  for: [what]
- id: "notpaused"
  call: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [what]
- id: "tx"
  tx: "0x2160d02994b9ce0af124a42246e02c4bef88e1e5f83ab635331c55bfdaefa80a"
  to: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  ok: true
  says: "a refund call to this bridge succeeded"
  for: [evidence-1]
- id: "set-signer"
  call: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  data: "0x31cb610500000000000000000000000003f00297c1cba2d732cd8f40a1ea5b7c5d8aa8650000000000000000000000000000000000000000000000000000000000000000"
  from: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  is: "0x"
  says: "the owner can remove a backend signer"
  for: [evidence-2, justification]
- id: "set-signer-other"
  call: "0xe672915d92983b1d642339eaad0ddd0f6807fc74"
  data: "0x31cb610500000000000000000000000003f00297c1cba2d732cd8f40a1ea5b7c5d8aa8650000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5242, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified all 15 Etherscan source and archive-node checks at block 26,700,000 for dual ECDSA refund signers and users order deposits. MEDIUM holds."
  claims: "67900414ee3959c407c71171ad47cc2c38e7723c40598338ff55a02113517477"
related:
- nativebridge-e672915d-rotate-signer-before-migrating
---

## What happens

This bridge locks users' tokens for a market maker's swap. It refunds an order when a market maker key and a backend key both sign with ECDSA. A quantum attacker who derives both can take a refund of an order the market maker already filled.

## Evidence

- [A refund](https://etherscan.io/address/0xe672915d92983b1d642339eaad0ddd0f6807fc74#code) recovers both signatures with ECDSA, checks each against a stored list and sends the tokens back.
- The [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b), a 3-signature Safe, can add and remove signers, who still sign with ECDSA.

## Reviewer notes

### Mechanism

_refund (NativeBridge.sol 574-598) waits for the refund buffer, then _verifyMMSignature (664-668) and _verifySignature (673-677) recover the two EIP-712 signatures with ECDSA and require marketMakerSigners and signers; the order's tokens go to its refund address. An attacker who opens an order can take the market maker's fill and the refund. setSigner and setMarketMakerSigner are the owner's. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new deployment.

### Checks

- eth_getCode at block 26,700,000: 22,815 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Etherscan for 0xe672915d92983b1d642339eaad0ddd0f6807fc74: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $6
- Ruled out: one signature being enough: both lists are checked on every refund.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at block 26,700,000 by siriusthemaster:reader-5242 (#5242); verified all 15 Etherscan source and archive-node checks.
