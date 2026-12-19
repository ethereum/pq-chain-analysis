---
id: eternalstorageproxy-7301cfa0-rotate-signer-before-migrating
format: 2
title: Bridge validator key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the one validator's account takes real code; the validator contract's owner can add another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6#code
  copies: 1
value:
  usd: 155
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addValidator, then remove the old one, before the validator's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 172
  - 174
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: each signature is recovered with ecrecover and the signer must be a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 397
  - 409
  has: Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract());
  says: executeSignatures checks the validator signatures, then releases the transfer
  for:
  - evidence-1
  - what
- id: pay
  source: '0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 461
  - 463
  has: return erc20token().transfer(_recipient, _amount);
  says: a release transfers the bridge's ERC-20 token to the recipient
  for:
  - what
- id: impl
  call: '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  fn: implementation()(address)
  is: '0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5'
  says: the proxy runs ForeignBridgeErcToNative 0x37d5b903
  for:
  - notes
- id: init
  call: '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  fn: isInitialized()(bool)
  is: 'true'
  says: the bridge is initialized
  for:
  - notes
- id: impl-uninit
  call: '0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5'
  fn: isInitialized()(bool)
  is: 'false'
  says: the implementation is not initialized on its own
  for:
  - notes
- id: vc
  call: '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  fn: validatorContract()(address)
  is: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  says: the bridge's validator contract is 0xb289f0e6
  for:
  - notes
- id: sai
  call: '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  fn: erc20token()(address)
  is: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  says: the bridge's token is SAI
  for:
  - what
- id: sai-bal
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  is: '1173370721166252153'
  says: the bridge holds about 1.17 SAI
  for:
  - notes
- id: sai-live
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: stopped()(bool)
  is: 'false'
  says: SAI transfers are not stopped
  for:
  - notes
- id: req
  call: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature releases a transfer
  for:
  - justification
  - what
- id: count
  call: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  fn: validatorCount()(uint256)
  is: '1'
  says: the validator contract lists one validator
  for:
  - what
- id: isval
  call: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  fn: isValidator(address)(bool)
  args:
  - '0x9ad83402c19af24f76afa1930a2b2eec2f47a8c5'
  is: 'true'
  says: 0x9ad83402 is the validator
  for:
  - what
- id: val-added
  logs: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  topic: '0xe366c1c0452ed8eec96861e9e54141ebff23c9ec89fe27b996b45f5ec3884987'
  from: 6477040
  to: 6477040
  has: 9ad83402c19af24f76afa1930a2b2eec2f47a8c5
  says: 0x9ad83402 was added as validator at block 6,477,040
  for:
  - notes
- id: val-eoa
  code: '0x9ad83402c19af24f76afa1930a2b2eec2f47a8c5'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
- id: val-nonce
  nonce: '0x9ad83402c19af24f76afa1930a2b2eec2f47a8c5'
  is: 4802
  says: the validator key has sent transactions
  for:
  - notes
- id: vimpl
  call: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  fn: implementation()(address)
  is: '0x26fc9fc1c98607e1634f87b47e6798d436823299'
  says: the validator contract runs BridgeValidators 0x26fc9fc1
  for:
  - notes
- id: add
  source: '0x26fc9fc1c98607e1634f87b47e6798d436823299'
  file: BridgeValidators.sol
  lines:
  - 169
  - 175
  has: function addValidator(address _validator) external onlyOwner {
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x26fc9fc1c98607e1634f87b47e6798d436823299'
  file: BridgeValidators.sol
  lines:
  - 177
  - 183
  has: require(validatorCount() > requiredSignatures());
  says: the owner can remove a validator once more validators than required are listed
  for:
  - action
  - evidence-2
- id: onlyowner
  source: '0x26fc9fc1c98607e1634f87b47e6798d436823299'
  file: BridgeValidators.sol
  lines:
  - 105
  - 106
  has: require(msg.sender == owner());
  says: onlyOwner admits only owner()
  for:
  - action
  - justification
- id: owner
  call: '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  fn: owner()(address)
  is: '0x77d8f1a73713d9ccee07a39a837c5c68682fa7d2'
  says: the validator contract's owner is 0x77d8f1a7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x77d8f1a73713d9ccee07a39a837c5c68682fa7d2'
  is: 17
  says: the owner is a key that has sent transactions
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x77d8f1a73713d9ccee07a39a837c5c68682fa7d2'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: claim
  source: '0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 452
  - 453
  has: require(_token != address(erc20token()));
  says: the owner's claimTokens cannot take the bridge's SAI
  for:
  - notes
- id: proxy-owner
  call: '0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6'
  fn: upgradeabilityOwner()(address)
  is: '0x7fdda1dd4310b99f94af644ccb14b5660e92fd21'
  says: the bridge proxy's upgrade owner is 0x7fdda1dd
  for:
  - notes
- id: xdai-impl
  call: '0x4aa42145aa6ebf72e164c9bbc74fbd3788045016'
  fn: implementation()(address)
  is: '0x257bdd093cab1bd39ebf837dcb60f33d031d7d49'
  says: the xDai bridge runs another implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7301cfa0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EternalStorageProxy running ForeignBridgeErcToNative 0x37d5b903 (verified): releases pay out SAI
    on one validator''s ECDSA signature (0x9ad83402, no code, 4,802 txs), no pause; the validator contract''s owner
    0x77d8f1a7 (no code, 17 txs) can replace it with addValidator/removeValidator. Holds 1.17 SAI (and 154.8 DAI
    the signed path does not pay). PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EternalStorageProxy running ForeignBridgeErcToNative 0x37d5b903 (verified): releases pay out SAI on one validator's ECDSA signature (0x9ad83402, no code, 4,802 txs), no pause; the validator contrac..."
  claims: "8f425d1529784a2eaa264b660e797fc55e7b17646b61358c00690e4b5bc0c276"
related: []
---

## What happens

This bridge pays out the SAI it holds when one validator signs the release with ECDSA. If that validator's account takes real code, its signatures stop counting until the validator contract's owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5#code) recovers each signature with ecrecover and requires the validator contract to list the signer.
- [addValidator and removeValidator](https://etherscan.io/address/0x26fc9fc1c98607e1634f87b47e6798d436823299#code) let the validator contract's owner replace the validator.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy running ForeignBridgeErcToNative 0x37d5b903 (implementation() at the block), initialized, with validator contract 0xb289f0e6 (an EternalStorageProxy running BridgeValidators 0x26fc9fc1). executeSignatures (lines 397-410) calls Message.hasEnoughValidSignatures (lines 160-180): for requiredSignatures() signatures it ecrecovers the message hash and requires validatorContract.isValidator(recovered), with no ERC-1271 path. It then checks the message names this bridge, marks the deposit hash relayed, and onExecuteMessage (lines 461-463) transfers erc20token (SAI 0x89d24a6b) to the recipient. At the block requiredSignatures is 1, validatorCount is 1, and 0x9ad83402 (an EOA, nonce 4802, added at block 6,477,040) is a validator. No pause, limit or phase guards executeSignatures in this version, so the path is open. BridgeValidators.addValidator and removeValidator (lines 169-183) are onlyOwner (lines 105-106); owner() is 0x77d8f1a7, an EOA with nonce 17. removeValidator requires validatorCount > requiredSignatures, so the owner adds the new key first. The bridge's own claimTokens (lines 452-453) refuses the SAI token, so SAI leaves only by a validator-signed release or by an upgrade from the proxy owner 0x7fdda1dd.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: hasEnoughValidSignatures has none (lines 160-180).
- Ruled out: a dormant or closed path: executeSignatures has no pause, daily limit or phase check in this implementation (lines 397-410); the validator contract is initialized with one live validator, and SAI's stopped() is false at the block.
- Ruled out: unused-implementation: this address is an initialized proxy (isInitialized true); the implementation 0x37d5b903 itself is not initialized (isInitialized false, validatorContract zero), so it is not used on its own.
- Ruled out: other copies: no other proxy running 0x37d5b903 is known; the xDai bridge 0x4aa42145 runs another implementation (0x257bdd09) at the block, and is not this card.
- Ruled out: key-state: the validator 0x9ad83402 has no code at the block (an EOA, nonce 4802).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
