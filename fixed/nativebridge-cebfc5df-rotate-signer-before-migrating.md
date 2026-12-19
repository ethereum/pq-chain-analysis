---
id: nativebridge-cebfc5df-rotate-signer-before-migrating
format: 2
title: Bridge refund signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Refunds stop once a stored signer's account has real code; the owner multisig can add a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  name: NativeBridge
  code: verified
  code_url: https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code
  copies: 3
  family: c41a1cf301b820318a861b43076ed11c
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 21941
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add new refund and market maker signers with setSigner and setMarketMakerSigner before moving either key
  to real code.
evidence_level: source
checks:
- id: rec-backend
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 681
  - 683
  has: require(signers[recoveredSigner], ErrorsLib.InvalidSignature());
  says: the backend signature is recovered with ECDSA and must be in the stored signers list
  for:
  - evidence-1
  - justification
  - what
- id: rec-mm
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 672
  - 674
  has: require(marketMakerSigners[recoveredSigner], ErrorsLib.InvalidSignature());
  says: the market maker signature is recovered with ECDSA and must be in the stored list
  for:
  - evidence-1
  - justification
  - what
- id: refund-mm
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 593
  - 594
  has: _verifyMMSignature(mmStructHash, mmSignature);
  says: a refund first checks a market maker signature
  for:
  - what
- id: refund-backend
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 597
  - 602
  has: IERC20(order.token).safeTransfer(order.refundTo, order.amount);
  says: then a backend signature, and only then pays the order back
  for:
  - what
- id: set-signer
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 443
  - 448
  has: function setSigner(address signer, bool isSigner) public onlyOwner {
  says: the owner adds or removes a backend signer
  for:
  - action
  - evidence-2
  - justification
- id: set-mm
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 453
  - 458
  has: function setMarketMakerSigner(address signer, bool isSigner) external onlyOwner {
  says: the owner adds or removes a market maker signer
  for:
  - action
  - evidence-2
  - justification
- id: unpause
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 524
  - 526
  has: function unpause() external onlyOwner {
  says: the owner can unpause
  for:
  - what
- id: refund-paused
  source: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  file: src/periphery/NativeBridge.sol
  lines:
  - 375
  - 381
  has: ) external nonReentrant whenNotPaused {
  says: refund runs only when not paused
  for:
  - what
- id: owner
  call: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner is this multisig
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  says: three of its owners must approve
  for:
  - action
  - evidence-2
- id: safe-nonce
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: nonce()(uint256)
  is: '214'
  says: the multisig has executed 214 transactions
  for:
  - notes
- id: paused
  call: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  fn: paused()(bool)
  is: 'true'
  says: the bridge is paused at the block
  for:
  - what
- id: paused-before
  call: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  fn: paused()(bool)
  is: 'false'
  at: 24640926
  says: it was not paused when refunds last ran
  for:
  - what
- id: signer-set
  call: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  fn: signers(address)(bool)
  args:
  - '0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865'
  is: 'true'
  says: a backend signer is set
  for:
  - notes
- id: mm-set
  call: '0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2'
  fn: marketMakerSigners(address)(bool)
  args:
  - '0x6e082210bdf8faf46f166386a1fc992f2ca26e00'
  is: 'true'
  says: a market maker signer is set
  for:
  - notes
- id: signer-code
  code: '0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865'
  is: empty
  says: the backend signer has no code yet
  for:
  - notes
- id: mm-code
  code: '0x6e082210bdf8faf46f166386a1fc992f2ca26e00'
  is: empty
  says: the market maker signer has no code yet
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cebfc5df, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NativeBridge (verified): refunds need signatures from both a stored market-maker signer and a
    stored backend signer, recovered with ECDSA, no ERC-1271; the owner, a live 3-of-5 Safe, replaces either. A
    signer that takes real code stops refunds: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL.
    Paused at the block (not paused at block 24,640,926, the last refunds seen). claim pays the market maker with
    no signature. whose the 13,168 USDT and the other token are stays an open question, so it stays a candidate.
    This address only. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _refund and _refundExternalBridge (NativeBridge.sol:581-662) need ECDSA-only MM and backend signers from owner-set mappings; the owner Safe is 3-of-5 at the block"
  claims: "d3286e7629a0d2439848c2019c6c419cde11ba0ecb4b0ac449aa5ee6927c211d"
related: []
---

## What happens

This bridge refunds a locked order only when a stored market maker signer and a stored backend signer both sign with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The contract is paused at this block, so refunds wait for the owner to unpause it.

## Evidence

- [Refund checks](https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code) recover both signatures with ECDSA and look them up in the stored signer lists.
- [Owner setters](https://etherscan.io/address/0xcebfc5dfbd5ce21694fe2acefa63ad6f828831d2#code) add or remove each kind of signer; the owner is a 3-of-5 multisig.

## Reviewer notes

### Mechanism

refund, refundFor, refundExternalBridge and refundExternalBridgeFor call _refund or _refundExternalBridge, which first run _verifyMMSignature (ECDSA.recover, then marketMakerSigners[recovered]) and then _verifySignature (ECDSA.recover, then signers[recovered]) before paying the order's tokens back. externalBridge also needs a backend signature. Both lists are owner-only mappings (setSigner, setMarketMakerSigner). The owner at the block is a Safe 1.3.0 with threshold 3 and five owners, which has executed transactions. At the block signers(0x03f0...a865) and marketMakerSigners(0x6e08...6e00) are true; both accounts have no code. claim pays the market maker without a signature check here (msg.sender must equal the quote signer). The contract is paused at the block and was not at block 24,640,926.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: _verifySignature and _verifyMMSignature use ECDSA.recover only (lines 671-684).
- Ruled out: a direct path for the user: no function returns a Committed order's tokens without both signatures; the owner can rotate either key, so this is a stored-key notice.
- Ruled out: an upgrade path: the contract is not a proxy.
- Ruled out: copies: two other addresses run this code and are rows of their own.

### Questions

- Whose tokens are held (users' locked orders or other balances) needs the sourceOrder entries, which only event logs list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
