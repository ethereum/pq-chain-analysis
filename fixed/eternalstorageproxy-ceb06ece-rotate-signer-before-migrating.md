---
id: eternalstorageproxy-ceb06ece-rotate-signer-before-migrating
format: 2
title: AMB bridge stops relaying if its single validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the validator contract's owner can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x2946f6d458f8cf8723a1d9e95043831d3937461e#code
  proxy_of: '0x2946f6d458f8cf8723a1d9e95043831d3937461e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbf3d6f830ce263cae987193982192cd990442b53'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement validator key, then remove the old one, before the validator's account moves to real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  is: contract
  bytes: 992
  says: the address holds the 992-byte proxy code
  for:
  - notes
- id: impl-call
  call: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  fn: implementation()(address)
  is: '0x2946f6d458f8cf8723a1d9e95043831d3937461e'
  says: the proxy delegates to the ForeignAMB implementation
  for:
  - proxy_of
  - what
- id: impl-slot
  storage: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  slot: '0x8'
  is: '0x0000000000000000000000002946f6d458f8cf8723a1d9e95043831d3937461e'
  says: the proxy keeps its implementation in storage slot 8
  for:
  - proxy_of
- id: proxy-delegates
  source: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  file: EternalStorageProxy.sol
  line: 112
  has: let result := delegatecall(gas, _impl, ptr, calldatasize, 0, 0)
  says: the proxy runs every call as a delegatecall to that implementation
  for:
  - what
- id: upg-owner
  call: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  fn: upgradeabilityOwner()(address)
  is: '0xbf3d6f830ce263cae987193982192cd990442b53'
  says: the proxy's upgradeability owner is that account
  for:
  - upgradeable
- id: upgrade-to
  source: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can replace the implementation
  for:
  - upgradeable
- id: init-true
  call: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  fn: isInitialized()(bool)
  is: true
  says: the bridge is initialized at this address
  for:
  - what
- id: exec-src
  source: '0x2946f6d458f8cf8723a1d9e95043831d3937461e'
  file: ForeignAMB.sol
  line: 1299
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: a message is relayed only after the validator signatures are checked
  for:
  - evidence-1
  - what
- id: ecdsa-src
  source: '0x2946f6d458f8cf8723a1d9e95043831d3937461e'
  file: ForeignAMB.sol
  line: 153
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: isval-src
  source: '0x2946f6d458f8cf8723a1d9e95043831d3937461e'
  file: ForeignAMB.sol
  line: 154
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a validator
  for:
  - evidence-1
  - justification
  - what
- id: val-contract
  call: '0xceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  fn: validatorContract()(address)
  is: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  says: the bridge trusts that validator contract
  for:
  - what
- id: required
  call: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - evidence-2
  - what
- id: val-list
  call: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  fn: validatorList()(address[])
  is:
  - '0x2d493c940f5726126fa767ba28050061a4b71185'
  says: the validator contract lists one validator
  for:
  - evidence-2
  - what
- id: val-count
  call: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  fn: validatorCount()(uint256)
  is: 1
  says: the validator count is one
  for:
  - what
- id: val-code
  code: '0x2d493c940f5726126fa767ba28050061a4b71185'
  is: empty
  says: the validator is an account with no code today
  for:
  - notes
- id: val-impl
  call: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  fn: implementation()(address)
  is: '0xeb6e0994d1184bac66615ad4035b022b3676c36d'
  says: the validator contract runs the BridgeValidators implementation
  for:
  - notes
- id: val-owner
  call: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  fn: owner()(address)
  is: '0xbf3d6f830ce263cae987193982192cd990442b53'
  says: the validator contract's owner is that account
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xbf3d6f830ce263cae987193982192cd990442b53'
  is: empty
  says: that owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xbf3d6f830ce263cae987193982192cd990442b53'
  is: 560
  says: that owner is a live account that has sent transactions
  for:
  - action
- id: add-src
  source: '0xeb6e0994d1184bac66615ad4035b022b3676c36d'
  file: BridgeValidators.sol
  line: 356
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator contract's owner adds validators
  for:
  - action
  - evidence-2
  - justification
- id: remove-src
  source: '0xeb6e0994d1184bac66615ad4035b022b3676c36d'
  file: BridgeValidators.sol
  line: 361
  has: function removeValidator(address _validator) external onlyOwner {
  says: the validator contract's owner removes validators
  for:
  - action
  - evidence-2
  - justification
- id: val-only-owner
  source: '0xeb6e0994d1184bac66615ad4035b022b3676c36d'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: only the validator contract's owner passes those functions' guard
  for:
  - action
- id: zero-not-validator
  source: '0xeb6e0994d1184bac66615ad4035b022b3676c36d'
  file: BridgeValidators.sol
  line: 271
  has: return _validator != F_ADDR && getNextValidator(_validator) != address(0);
  says: the zero address is never a validator, so a failed recovery cannot pass
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x4d2301cc000000000000000000000000ceb06ecea3f588cb60e39bd4db7869013c6f65a5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the address holds no ETH
  for:
  - notes
- id: zeroread
  call: '0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf'
  fn: isValidator(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, which a failed recovery returns, is not a validator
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
- who: r-ceb06ece, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ForeignAMB bridge proxy (implementation 0x2946f6d4 by slot 8, added): relays need one signature from
    the single listed validator (no code) of validator contract 0x01db9f9a, no ERC-1271; that contract''s owner,
    also bridge and upgradeability owner (560 transactions), can add a new validator and then remove the old one.
    Migration notice, PQ-17, INFORMATIONAL. Refuter agreed. Corrections by the reader after verify_card rejections:
    dropped ''the bridge has no setter for it, so only an upgrade changes it'', and added a check that isValidator(0)
    is false.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures (ForeignAMB.sol:1299,153-154) needs 1 ecrecover sig from the sole listed validator; owner 0xbf3d6f83 (nonce 560) can add/remove validators (BridgeValidators.sol:356-361)"
  claims: "6027f632783731704c715ee42b84b8181b96d3b49972a0c88125c560a7ef7191"
related: []
---

## What happens

This proxy runs an AMB bridge that relays a message from another chain when its validators sign it. It trusts one validator, and one signature suffices. If that validator's account takes real code, relaying stops until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x2946f6d458f8cf8723a1d9e95043831d3937461e#code) recovers each signature with ecrecover and requires the validator contract to accept the recovered address.
- The [validator contract](https://etherscan.io/address/0x01db9f9a32d4d11d82882bf705e01c39e0ddb5cf#code) lists one validator, requires one signature, and its owner can add and remove validators.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy (992 bytes, verified) that delegates every call (line 112) to the implementation in slot 8, ForeignAMB 0x2946f6d4 (verified, interfaces version 5.0.1). executeSignatures (ForeignAMB.sol line 1299) calls Message.hasEnoughValidSignatures, which reads requiredSignatures from the validator contract (line 132), recovers that many signatures with ecrecover (line 153) and requires isValidator(recovered) (line 154), with no ERC-1271 branch. The validator contract is set in initialize (line 747). At the block the bridge is initialized, trusts validator contract 0x01db9f9a (an EternalStorageProxy running BridgeValidators 0xeb6e0994), which lists one validator, 0x2d493c94 (an account with no code, nonce 9), and requires one signature. BridgeValidators addValidator and removeValidator (lines 356-364) are onlyOwner (line 52); its owner is 0xbf3d6f83, an account with no code and nonce 560, which is also the bridge's owner and upgradeability owner. isValidator excludes the zero address (line 271), and isValidator(0) returns false at the block, so a failed recovery under EIP-8151 does not pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: hasEnoughValidSignatures (ForeignAMB.sol lines 125-158) has no isValidSignature call; the word is absent from the implementation's source.
- Ruled out: An unused implementation: this address is the proxy; slot 8 and implementation() name 0x2946f6d4, and the bridge is initialized here.
- Ruled out: Key unset: the validator 0x2d493c94 is listed and isValidator returns true for it at the block.
- Ruled out: A fixed gas amount: the source calls the ecrecover builtin with all gas; the dossier lists no replay of this address.
- Ruled out: Value: the address holds no ETH and no priced token at the block, so whose money is at stake is left empty; how much the bridge relays was not read (logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
