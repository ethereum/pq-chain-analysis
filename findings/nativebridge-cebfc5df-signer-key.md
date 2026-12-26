---
id: nativebridge-cebfc5df-signer-key
format: 2
title: "Swap bridge refunds locked orders on two forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys refund orders already filled; the code is fixed, so a new bridge is needed."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
value:
  usd: 21938
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum signatures on refunds before unpausing."
evidence_level: source
checks:
- id: "rec-backend"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [681, 683]
  has: "require(signers[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the backend signature is recovered with ECDSA and must be in the stored signers list"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "rec-mm"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [672, 674]
  has: "require(marketMakerSigners[recoveredSigner], ErrorsLib.InvalidSignature());"
  says: "the market maker signature is recovered with ECDSA and must be in the stored list"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "refund-mm"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [593, 594]
  has: "_verifyMMSignature(mmStructHash, mmSignature);"
  says: "a refund first checks a market maker signature"
  for:
  - what
  - evidence-1
- id: "refund-backend"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [597, 602]
  has: "IERC20(order.token).safeTransfer(order.refundTo, order.amount);"
  says: "then a backend signature, and only then pays the order back"
  for:
  - what
  - evidence-1
- id: "set-signer"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [443, 448]
  has: "function setSigner(address signer, bool isSigner) public onlyOwner {"
  says: "the owner adds or removes a backend signer"
  for:
  - evidence-2
- id: "set-mm"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [453, 458]
  has: "function setMarketMakerSigner(address signer, bool isSigner) external onlyOwner {"
  says: "the owner adds or removes a market maker signer"
  for:
  - evidence-2
- id: "unpause"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [524, 526]
  has: "function unpause() external onlyOwner {"
  says: "the owner can unpause"
  for:
  - evidence-3
  - notes
- id: "refund-paused"
  source: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  file: "src/periphery/NativeBridge.sol"
  lines: [375, 381]
  has: ") external nonReentrant whenNotPaused {"
  says: "refund runs only when not paused"
  for:
  - what
- id: "owner"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "owner()(address)"
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: "the owner is this multisig"
  for:
  - evidence-3
  - admin
  - justification
- id: "safe-threshold"
  call: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  fn: "getThreshold()(uint256)"
  is: "3"
  says: "three of its owners must approve"
  for:
  - evidence-3
  - justification
- id: "paused"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "paused()(bool)"
  is: "true"
  says: "the bridge is paused at the block"
  for:
  - what
  - evidence-3
- id: "signer-set"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "signers(address)(bool)"
  args: ["0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865"]
  is: "true"
  says: "a backend signer is set"
  for:
  - what
- id: "mm-set"
  call: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "marketMakerSigners(address)(bool)"
  args: ["0x6e082210bdf8faf46f166386a1fc992f2ca26e00"]
  is: "true"
  says: "a market maker signer is set"
  for:
  - what
- id: "no-upgrade-to"
  selector: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "upgradeTo(address)"
  absent: true
  says: "the bridge has no upgradeTo function"
  for:
  - justification
- id: "no-upgrade-to-and-call"
  selector: "0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "nor an upgradeToAndCall function"
  for:
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both refund signatures are recovered with ECDSA against owner-set lists before an order is paid back; the bridge is paused under a Safe needing three signatures and has no upgrade selector; MEDIUM: a new bridge is the fix."
  claims: "cf514b17a3e7edbf6cef131bca5287e7f17d82e0c65dd00f2465046bd67eace5"
related:
- nativebridge-cebfc5df-rotate-signer-before-migrating
---

## What happens

This bridge locks users' tokens for a market maker's swap. It refunds an order when a market maker key and a backend key both sign with ECDSA. A quantum attacker who derives both can refund orders the market maker already filled. The bridge is paused at this block.

## Evidence

- [A refund](https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code) recovers both signatures with ECDSA, checks each against a stored list and sends the tokens back.
- The owner can add and remove [signers](https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code), who still sign with ECDSA.
- The [owner](https://etherscan.io/address/0x83fc28e6962e41e38f7854308eff827e3f6b906b), a 3-signature Safe, paused the bridge and can unpause it.

## Reviewer notes

### Mechanism

refund, refundFor and the external refunds run _verifyMMSignature (marketMakerSigners) and _verifySignature (signers), then safeTransfer the order's tokens to its refund address. An attacker who opens an order can take the market maker's fill and the refund. All need whenNotPaused; paused() is true, and the owner can lift it. The contract isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new deployment.

### Checks

- eth_getCode at block 26,700,000: 23,010 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Etherscan for 0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $21,938
- Ruled out: one signature being enough: both lists are checked on every refund.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5268) on the archive node and Etherscan. value.whose corrected from operator to mixed: the tokens are committed orders' deposits, the users' until a market maker fills and claims them (initiate, _claim), refunded to them otherwise (_refund). Two selector checks back the fixed code. MEDIUM holds under R1/R2 (the owner, 2026-12-25): pausing strands the orders, so the fix is a new bridge.
