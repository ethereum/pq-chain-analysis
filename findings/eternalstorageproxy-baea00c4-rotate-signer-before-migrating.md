---
id: eternalstorageproxy-baea00c4-rotate-signer-before-migrating
format: 2
title: 'Uninitialized AMB bridge proxy: a validator that takes real code stops counting'
status: confirmed
severity: INFORMATIONAL
justification: Nothing runs yet; its owner can start it, and a validator that then moves to real code stops counting
  until replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x5c74b9a1648b9b009c49dda99d0265c0a908239e#code
  proxy_of: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  copies: 12
  family: cfd3572663d8df924fcbc32058d5a7a3
  upgradeable: 'yes'
  admin: '0xda210d9896025d3123949f4162de76556f8914a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Initialize this proxy only with validators that will keep their accounts free of code; replace a validator's
  key before that account moves.
evidence_level: source
checks:
- id: proxy-code
  code: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  is: contract
  bytes: 992
  says: the address holds the 992-byte proxy code
  for:
  - notes
- id: impl-call
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: implementation()(address)
  is: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  says: the proxy delegates to the bridge implementation
  for:
  - proxy_of
  - what
- id: impl-slot
  storage: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  slot: '0x8'
  is: '0x0000000000000000000000005c74b9a1648b9b009c49dda99d0265c0a908239e'
  says: the proxy keeps its implementation in storage slot 8
  for:
  - proxy_of
- id: proxy-delegates
  source: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  file: EternalStorageProxy.sol
  line: 112
  has: let result := delegatecall(gas, _impl, ptr, calldatasize, 0, 0)
  says: the proxy runs every call as a delegatecall to that implementation
  for:
  - what
- id: upg-owner
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: upgradeabilityOwner()(address)
  is: '0xda210d9896025d3123949f4162de76556f8914a2'
  says: the proxy's upgradeability owner is that account
  for:
  - admin
  - upgradeable
  - what
- id: upgrade-to
  source: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: only the upgradeability owner can replace the implementation
  for:
  - upgradeable
- id: owner-code
  code: '0xda210d9896025d3123949f4162de76556f8914a2'
  is: empty
  says: the proxy's owner is an account with no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xda210d9896025d3123949f4162de76556f8914a2'
  is: 37
  says: the proxy's owner is a live account that has sent transactions
  for:
  - what
- id: init-false
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: isInitialized()(bool)
  is: false
  says: the bridge was never initialized at this address
  for:
  - justification
  - what
- id: val-zero
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: validatorContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator contract is set here
  for:
  - what
- id: owner-zero
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the bridge has no owner here
  for:
  - what
- id: chain-ids
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: sourceChainId()(uint256)
  is: 0
  says: the source chain id is unset
  for:
  - notes
- id: exec-reverts
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  fn: executeSignatures(bytes,bytes)
  args:
  - 0x
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: 'no message can be relayed here: the call reverts for a stranger'
  for:
  - what
- id: exec-src
  source: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  file: contracts/upgradeable_contracts/arbitrary_message/BasicForeignAMB.sol
  line: 16
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: a message is relayed only after the validator signatures are checked
  for:
  - evidence-1
  - what
- id: required-src
  source: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  file: contracts/libraries/Message.sol
  line: 102
  has: uint256 requiredSignatures = _validatorContract.requiredSignatures();
  says: the number of signatures comes from the validator contract
  for:
  - notes
- id: ecdsa-src
  source: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  file: contracts/libraries/Message.sol
  line: 123
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: isval-src
  source: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  file: contracts/libraries/Message.sol
  line: 124
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-src
  source: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  file: contracts/upgradeable_contracts/arbitrary_message/BasicAMB.sol
  line: 38
  has: addressStorage[VALIDATOR_CONTRACT] = _validatorContract;
  says: initialize stores the validator contract the bridge will trust
  for:
  - action
  - evidence-2
- id: init-guard
  source: '0x5c74b9a1648b9b009c49dda99d0265c0a908239e'
  file: contracts/upgradeable_contracts/Ownable.sol
  lines:
  - 32
  - 41
  has: msg.sender == IUpgradeabilityOwnerStorage(this).upgradeabilityOwner()
  says: through a proxy, only its upgradeability owner passes the initializer's guard
  for:
  - action
  - evidence-2
  - what
- id: init-owner
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  data: '0x25fbf4ee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000008a71000000000000000000000000978d95f4e4b70b97039810cc7f3fd4aa9967678300000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000da210d9896025d3123949f4162de76556f8914a2'
  from: '0xda210d9896025d3123949f4162de76556f8914a2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy owner's initialize call succeeds and answers true
  for:
  - evidence-2
  - justification
  - what
- id: init-stranger
  call: '0xbaea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  data: '0x25fbf4ee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000008a71000000000000000000000000978d95f4e4b70b97039810cc7f3fd4aa9967678300000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000da210d9896025d3123949f4162de76556f8914a2'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same initialize call from another account reverts
  for:
  - what
- id: add-src
  source: '0x978d95f4e4b70b97039810cc7f3fd4aa99676783'
  file: BridgeValidators.sol
  line: 354
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator contract's owner adds validators
  for:
  - action
  - evidence-3
- id: remove-src
  source: '0x978d95f4e4b70b97039810cc7f3fd4aa99676783'
  file: BridgeValidators.sol
  line: 359
  has: function removeValidator(address _validator) external onlyOwner {
  says: the validator contract's owner removes validators
  for:
  - action
  - evidence-3
  - justification
- id: val-only-owner
  source: '0x978d95f4e4b70b97039810cc7f3fd4aa99676783'
  file: BridgeValidators.sol
  line: 51
  has: require(msg.sender == owner());
  says: only the validator contract's owner passes those functions' guard
  for:
  - evidence-3
- id: zero-not-validator
  source: '0x978d95f4e4b70b97039810cc7f3fd4aa99676783'
  file: BridgeValidators.sol
  line: 270
  has: return _validator != F_ADDR && getNextValidator(_validator) != address(0);
  says: the zero address is never a validator, so a failed recovery cannot pass
  for:
  - justification
  - what
- id: copy-init
  call: '0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97'
  fn: isInitialized()(bool)
  is: true
  says: the copy that runs the same code is initialized
  for:
  - notes
- id: copy-val
  call: '0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97'
  fn: validatorContract()(address)
  is: '0x7894fde7efe3a00479d57f3ca4fa9e4310817964'
  says: that copy trusts a validator contract of its own
  for:
  - notes
- id: copy-tx
  tx: '0x45dc42453c274de52bcc02515f74e409a6dc71126e1ddad882eed82914fca704'
  to: '0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97'
  ok: true
  says: a real message was relayed through that copy, not through this address
  for:
  - notes
- id: val-impl
  call: '0x7894fde7efe3a00479d57f3ca4fa9e4310817964'
  fn: implementation()(address)
  is: '0x978d95f4e4b70b97039810cc7f3fd4aa99676783'
  says: that validator contract runs the BridgeValidators implementation
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x4d2301cc000000000000000000000000baea00c4c9bd79f19d71b6a6461c7086f4b4a363'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-baea00c4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The EternalStorageProxy at 0xbaea00c4 runs the ForeignAMB code at 0x5c74b9a1 (slot 8 and implementation()
    name it) but was never initialized: isInitialized false, validatorContract and owner zero, source chain id 0,
    and executeSignatures reverts for every caller. Its upgradeability owner 0xda210d98, an account with no code
    and nonce 37, can still initialize it: an eth_call of initialize from it returns true and the same call from
    another account reverts. Once initialized, a message needs signatures from the validator set, and a validator
    whose account takes real code fails isValidator until its key is replaced; the set lives in a separate BridgeValidators
    contract, whose owner-only addValidator and removeValidator the card cites (that instance is the copy 0xbaf08dc9''s,
    which the notes say). Dormant notice, INFORMATIONAL; nothing is held at the block and nothing calls it.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The proxy's implementation() and slot 8 name 0x5c74b9a1 (ForeignAMB, verified), whose executeSignatures recovers signatures with ecrecover and requires isValidator of each recovered address with no ERC-1271 branch. This proxy was never initialized: isInitialized() is false, validatorContract() and owner() are zero, and executeSignatures reverts for every caller; an eth_call of initialize from the upgradeability owner 0xda210d98 returns true while the same call from another account reverts, so a live key can still open the path. The validator set lives in a separate BridgeValidators contract, whose onlyOwner addValidator and removeValidator the card cites; the notes say that instance belongs to the copy 0xbaf08dc9, and What happens correctly says this proxy has no validator contract. The header facts (proxy_of, upgradeable yes, admin the upgradeability owner) are backed, and a dormant notice at INFORMATIONAL is right."
  claims: "2f9d9b2c9ab4bec430e18d37b084f611907ddf7bdff430fef621b77be81d27a2"
related: []
---

## What happens

This proxy runs an AMB bridge: it relays a message from another chain when validators sign it. It was never initialized: it has no validator contract or bridge owner, and relays nothing. The proxy's owner can still initialize it; a validator that then takes real code stops counting.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x5c74b9a1648b9b009c49dda99d0265c0a908239e#code) recovers each signature with ecrecover and requires the validator contract to accept the recovered address.
- [initialize](https://etherscan.io/address/0x5c74b9a1648b9b009c49dda99d0265c0a908239e#code) stores the validator contract, and only the proxy's upgradeability owner, an account with no code, can call it here.
- The set is changed in the validator contract: [BridgeValidators](https://etherscan.io/address/0x978d95f4e4b70b97039810cc7f3fd4aa99676783#code) lets its owner add and remove validators.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy (992 bytes, verified) that delegates every call to the implementation in slot 8, ForeignAMB 0x5c74b9a1. executeSignatures (BasicForeignAMB.sol line 16) is the only inbound path; it calls Message.hasEnoughValidSignatures, which reads requiredSignatures from the validator contract (Message.sol line 102), recovers the first N signatures with ecrecover (line 123) and requires isValidator(recovered) (line 124), with no ERC-1271 path. initialize (BasicAMB.sol lines 25-47) writes the validator contract into storage (line 38) under onlyRelevantSender (Ownable.sol lines 32-41), which through this proxy admits only its upgradeability owner. At the block the proxy reads isInitialized false, validatorContract 0, owner 0, source chain id 0, and executeSignatures reverts for every caller. An eth_call of initialize from the upgradeability owner 0xda210d98 (no code, nonce 37) returns true; from another account it reverts. The set itself lives in the validator contract: BridgeValidators 0x978d95f4, the implementation behind the validator proxy 0x7894fde7 of the copy 0xbaf08dc9 that runs the same bridge code, has addValidator and removeValidator (lines 354-362) as onlyOwner (line 51), and isValidator excludes the zero address (line 270), so a validator whose account takes real code fails the check until its key is replaced. An EIP-7702 delegation still recovers under the change; only real code stops the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an address not in use, removable: the proxy's upgradeability owner can initialize it (a call from 0xda210d98 returns true, from another account it reverts) and nothing disables the initializer, so the path is dormant, not closed.
- Ruled out: the same code in use elsewhere: the copy 0xbaf08dc9 is initialized with its own validator contract 0x7894fde7 and relayed a real message in block 26,414,651; it is its own row, not this card.
- Ruled out: the dossier's family replay 0x45dc4245: it calls 0xbaf08dc9, not this address, so it is not cited here.
- Ruled out: ERC-1271: hasEnoughValidSignatures has no isValidSignature call anywhere (Message.sol lines 95-128).
- Ruled out: a fixed gas amount: the source calls the ecrecover builtin, and the scan found no constant gas for it; the dossier lists no replay of this address.
- Ruled out: value: the address holds no ETH and the tool counts no priced token, so nothing is at stake today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
