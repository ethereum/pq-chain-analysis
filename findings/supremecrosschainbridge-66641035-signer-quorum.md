---
id: supremecrosschainbridge-66641035-signer-quorum
format: 2
title: "SupremeCrossChainBridge releases tokens on ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys release the tokens held; the owner can replace validators, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  name: "SupremeCrossChainBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x66641035f7aeeb2957b34b09e91d89c0f519b077#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7e4836e7c9e9505e67b44daa72f610716b10b383"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum validator signatures instead of this one."
evidence_level: source
checks:
- id: "recover"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  lines: [354, 357]
  has: "address signer = ethSignedMessageHash.recover(signatures[i]);"
  says: "completeTransfer recovers each signature with ECDSA"
  for:
  - evidence-1
  - what
- id: "validator-check"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  line: 357
  has: "require(validators[signer].active, \"Invalid validator signature\");"
  says: "the recovered signer must be an active validator in the stored set"
  for:
  - evidence-1
  - what
- id: "validator-mapping"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  line: 71
  has: "mapping(address => Validator) public validators;"
  says: "the validator set lives in the contract's storage"
  for:
  - evidence-1
- id: "add-owner"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  line: 375
  has: "function addValidator(address validator, uint256 stake) external onlyOwner {"
  says: "addValidator can be called only by the owner"
  for:
  - evidence-2
  - justification
  - action
- id: "add-active"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  lines: [379, 385]
  has: "validator: validator, active: true,"
  says: "addValidator stores the validator record with active true"
  for:
  - evidence-2
- id: "remove-owner"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  line: 393
  has: "function removeValidator(address validator) external onlyOwner {"
  says: "removeValidator can be called only by the owner"
  for:
  - evidence-2
- id: "remove-off"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  line: 396
  has: "validators[validator].active = false;"
  says: "removeValidator deactivates the stored validator"
  for:
  - evidence-2
- id: "release-token"
  source: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  file: "contracts/SupremeCrossChainBridge.sol"
  line: 364
  has: "IERC20(token).transfer(user, amount);"
  says: "a TOKEN completion transfers the bridge's tokens to the named user"
  for:
  - what
- id: "counter"
  call: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  fn: "transferCounter()(uint256)"
  is: 0
  says: "no transfer has been initiated through the bridge"
  for:
  - what
- id: "owner"
  call: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  fn: "owner()(address)"
  is: "0x7e4836e7c9e9505e67b44daa72f610716b10b383"
  says: "the account that owns the bridge and can change its validators"
  for:
  - justification
  - action
- id: "required"
  call: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  fn: "requiredConfirmations()(uint256)"
  is: 2
  says: "a completion needs 2 signatures"
  for:
  - what
  - notes
- id: "not-paused"
  call: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused, so completeTransfer is open"
  for:
  - what
  - notes
- id: "owner-validator"
  call: "0x66641035f7aeeb2957b34b09e91d89c0f519b077"
  fn: "validators(address)(address,bool,uint256,uint256,uint256)"
  args: ["0x7e4836e7c9e9505e67b44daa72f610716b10b383"]
  is:
  - "0x7e4836e7c9e9505e67b44daa72f610716b10b383"
  - true
  - 1000000000000000000000
  - 1757319899
  - 0
  says: "the owner is an active validator"
  for:
  - evidence-2
- id: "owner-live"
  nonce: "0x7e4836e7c9e9505e67b44daa72f610716b10b383"
  min: 468
  says: "the owner key has sent 468 transactions, so it can change validators or pause"
  for:
  - evidence-2
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: completeTransfer pays out on 2 active-validator ECDSA signatures, not paused; the contract cannot be upgraded, so the fix is a new deployment: MEDIUM fits."
  claims: "97e28d9ceaefb964b4916625b21a6771df245b78b2b1c14f8c94f630cae84703"
related:
- supremecrosschainbridge-66641035-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens and NFTs when enough of its active validators have signed the transfer with ECDSA. A quantum attacker who derives those keys can take what the bridge holds. No transfer has gone through it yet.

## Evidence

- [completeTransfer](https://etherscan.io/address/0x66641035f7aeeb2957b34b09e91d89c0f519b077#code) recovers each signature with ECDSA and requires it to recover to an active validator in storage.
- [The owner](https://etherscan.io/address/0x7e4836e7c9e9505e67b44daa72f610716b10b383) is an active validator and can add or remove validators with addValidator and removeValidator.

## Reviewer notes

### Mechanism

completeTransfer (lines 338-370) is external, nonReentrant and whenNotPaused; it recovers each supplied signature with ECDSA.recover over the eth-signed messageHash (line 356) and requires validators[signer].active (line 357), then releases the bridge's tokens or NFT to the named user. confirmTransfer (lines 277-305) requires an active validator caller (line 281) whose signature recovers to msg.sender (line 292). The validator set is the stored mapping validators (line 71); addValidator (onlyOwner, lines 375-388) sets active true and removeValidator (onlyOwner, lines 393-399) sets active false. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new deployment.

### Checks

- eth_getCode at block 26,700,000: 10,744 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x7e4836e7c9e9505e67b44daa72f610716b10b383
- Sourcify for 0x66641035f7aeeb2957b34b09e91d89c0f519b077: verified, name SupremeCrossChainBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: requiredConfirmations is 2, the bridge is not paused, and the owner, an active validator, is a key with 468 transactions that delegates to code under EIP-7702. The owner can pause (line 478), which stops payouts but does not fix the scheme.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the quorum, pause and owner checks.
