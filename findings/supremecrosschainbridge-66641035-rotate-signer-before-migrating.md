---
id: supremecrosschainbridge-66641035-rotate-signer-before-migrating
format: 2
title: SupremeCrossChainBridge validator key must rotate before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  name: SupremeCrossChainBridge
  code: verified
  code_url: https://etherscan.io/address/0x66641035f7aeeb2957b34b09e91d89c0f519b077#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new validator with addValidator and remove the old one with removeValidator before the account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  lines:
  - 354
  - 357
  has: address signer = ethSignedMessageHash.recover(signatures[i]);
  says: completeTransfer recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: validator-check
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 357
  has: require(validators[signer].active, "Invalid validator signature");
  says: the recovered signer must be an active validator in the stored set
  for:
  - evidence-1
  - what
- id: validator-mapping
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 71
  has: mapping(address => Validator) public validators;
  says: the validator set lives in the contract's storage
  for:
  - evidence-1
  - what
- id: release-token
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 364
  has: IERC20(token).transfer(user, amount);
  says: a TOKEN completion transfers the bridge's tokens to the named user
  for:
  - notes
- id: release-nft
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 366
  has: IERC721(token).safeTransferFrom(address(this), user, tokenId);
  says: an NFT completion transfers the bridge's NFT to the named user
  for:
  - notes
- id: confirm-recover
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 291
  has: address signer = ethSignedMessageHash.recover(signature);
  says: confirmTransfer recovers the caller's signature with ECDSA
  for:
  - what
- id: confirm-caller
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 292
  has: require(signer == msg.sender, "Invalid signature");
  says: confirmTransfer requires the recovered signer to be the caller
  for:
  - what
- id: add-owner
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 375
  has: function addValidator(address validator, uint256 stake) external onlyOwner {
  says: addValidator can be called only by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-active
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  lines:
  - 379
  - 385
  has: 'validator: validator, active: true,'
  says: addValidator stores the validator record with active true
  for:
  - evidence-2
  - what
- id: remove-owner
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 393
  has: function removeValidator(address validator) external onlyOwner {
  says: removeValidator can be called only by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-off
  source: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  file: contracts/SupremeCrossChainBridge.sol
  line: 396
  has: validators[validator].active = false;
  says: removeValidator deactivates the stored validator
  for:
  - evidence-2
  - what
- id: owner
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  fn: owner()(address)
  is: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  says: the account that owns the bridge and can change its validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-active
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  fn: getValidator(address)(address,bool,uint256,uint256,uint256)
  args:
  - '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  is:
  - '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  - true
  - 1000000000000000000000
  - 1757319899
  - 0
  says: the owner is recorded as an active validator with 1000 ether stake
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  code: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  is: delegation
  target: '0x7cf9541e433525c34df0d46996c41f0beb9e2c32'
  says: the owner is an EIP-7702 delegated account, not empty
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - justification
- id: owner-add
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  data: '0xfc6c1f02000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000003635c9adc5dea00000'
  from: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  reverts: false
  says: a call from the owner adds a new validator
  for:
  - action
- id: add-guard
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  data: '0xfc6c1f02000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000003635c9adc5dea00000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to addValidator reverts
  for:
  - notes
- id: remove-ok
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  data: '0x40a141ff000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  reverts: false
  override:
    '0x66641035f7aeeb2957b34b09e91d89c0f519b077':
      stateDiff:
        '0x2adece3ca4b697f84ffc288ceac1e38d78879787b6b486e335ee5f156ec60c4a': '0x000000000000000000000001000000000000000000000000000000000000beef'
  says: with a validator active in storage, the owner's removeValidator call passes
  for:
  - action
- id: remove-guard
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  data: '0x40a141ff000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  override:
    '0x66641035f7aeeb2957b34b09e91d89c0f519b077':
      stateDiff:
        '0x2adece3ca4b697f84ffc288ceac1e38d78879787b6b486e335ee5f156ec60c4a': '0x000000000000000000000001000000000000000000000000000000000000beef'
  says: a non-owner call to removeValidator reverts
  for:
  - notes
- id: paused
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: counter
  call: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  fn: transferCounter()(uint256)
  is: 0
  says: no transfer has been initiated through the bridge
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  is: 0
  says: the bridge holds 0 ETH at the block
  for:
  - evidence-3
- id: no-erc1271
  bytecode: '0x66641035f7aeeb2957b34b09e91d89c0f519b077'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 entry for a signer with real code
  for:
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-66641035-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SupremeCrossChainBridge 0x66641035: completeTransfer and confirmTransfer check ECDSA signatures against
    active validators; the owner 0x7e4836e7c9e9505e67b44daa72f610716b10b383 is recorded as an active validator and
    can add and remove validators with addValidator and removeValidator. INFORMATIONAL PQ-17 migration notice: replace
    the validator key before its account takes real code. Correction: ruled-out wording on the key only; refuter
    agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: completeTransfer and confirmTransfer recover ECDSA against the stored validators set (354-357, 291-292); owner 0x7e48 is active and add/removeValidator are onlyOwner."
  claims: "f0534d28e62fac0e71a27be283c6fb811a97af3e6ec7ba2e9f2dc6942e06d458"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: completeTransfer and confirmTransfer recover ECDSA against the stored validators set (354-357, 291-292); owner 0x7e48 is active and add/removeValidator are onlyOwner."
  claims: "f0534d28e62fac0e71a27be283c6fb811a97af3e6ec7ba2e9f2dc6942e06d458"
related: []
---

## What happens

completeTransfer and confirmTransfer check ECDSA signatures against active validators. The owner 0x7e48…b383 is an active validator and can replace it with addValidator and removeValidator. If that account takes real code, its signatures are refused; an EIP-7702 delegation keeps working.

## Evidence

- [completeTransfer](https://etherscan.io/address/0x66641035f7aeeb2957b34b09e91d89c0f519b077#code) recovers each signature with ECDSA and requires it to recover to an active validator in storage.
- [The owner](https://etherscan.io/address/0x7e4836e7c9e9505e67b44daa72f610716b10b383) is an active validator and can add or remove validators with addValidator and removeValidator.
- [At the block](https://etherscan.io/address/0x66641035f7aeeb2957b34b09e91d89c0f519b077#readContract) the bridge holds 0 ETH and its transfer counter is 0.

## Reviewer notes

### Mechanism

completeTransfer (lines 338-370) is external, nonReentrant and whenNotPaused; it recovers each supplied signature with ECDSA.recover over the eth-signed messageHash (line 356) and requires validators[signer].active (line 357), then releases the bridge's tokens or NFT to the named user. confirmTransfer (lines 277-305) requires an active validator caller (line 281) whose signature recovers to msg.sender (line 292). The validator set is the stored mapping validators (line 71); addValidator (onlyOwner, lines 375-388) sets active true and removeValidator (onlyOwner, lines 393-399) sets active false. The owner 0x7e4836e7c9e9505e67b44daa72f610716b10b383 is recorded active in validators and is an EIP-7702 delegated account (code to 0x7cf9541e433525c34df0d46996c41f0beb9e2c32, nonce 465). Neither path asks ERC-1271 (no 0x1626ba7e in the runtime code), so under EIP-8151 an account with real code stops recovering while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a validator with real code: both paths use one ECDSA recovery and a storage compare, and the runtime code has no 0x1626ba7e selector.
- Ruled out: A fixed gas amount: ECDSA.recover calls the precompile with all remaining gas; the code sets no gas limit.
- Ruled out: A signature rechecked after another party acted on it: completeTransfer checks the signatures in the call that releases funds.
- Ruled out: A path closed for good: paused() is false, the owner is a live delegated account (nonce 465), and an owner call adds a validator.
- Ruled out: A key no one can replace: the live owner can call addValidator; a non-owner call reverts Ownable.
- Ruled out: An implementation used only by proxies: this is a standalone contract with no proxy slots and no DELEGATECALL; the dossier lists no copies.
- Ruled out: A replay: the dossier has no scan, use or replay leads for this address.
- Ruled out: Funds at stake: the bridge holds 0 ETH and no priced tokens, and transferCounter is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
