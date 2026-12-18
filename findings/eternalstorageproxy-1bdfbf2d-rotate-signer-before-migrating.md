---
id: eternalstorageproxy-1bdfbf2d-rotate-signer-before-migrating
format: 2
title: Bridge validators must rotate their keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code, and the validator set's owner can
  rotate keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x7fc8b3a967a23700c0e58d509825561ce0be19f0#code
  proxy_of: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2096b96e51c839182df8ca0a5c88033390de1fb9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the validator set's owner replace a validator before its account takes real code; once two of the three
  have real code, relaying stops.
evidence_level: source
checks:
- id: proxy-code
  code: '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  is: contract
  bytes: 1137
  says: the address runs an EternalStorageProxy
  for:
  - notes
- id: impl-ptr
  call: '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  fn: implementation()(address)
  is: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  says: the proxy's implementation is the ForeignBridgeErcToErcV2 code read here
  for:
  - proxy_of
  - upgradeable
- id: proxy-owner
  call: '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  fn: proxyOwner()(address)
  is: '0x2096b96e51c839182df8ca0a5c88033390de1fb9'
  says: the proxy's upgradeability owner is set at the block
  for:
  - upgradeable
- id: upgrade-path
  source: '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  file: EternalStorageProxy.sol
  line: 252
  has: function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {
  says: the proxy owner can change the code behind the proxy
  for:
  - upgradeable
- id: erc20
  call: '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  fn: erc20token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the bridge's token is WBTC
  for:
  - what
- id: wbtc-balance
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  is: 0
  says: the bridge holds no WBTC at the block
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98'
  is: 0
  says: the bridge holds no ETH at the block
  for:
  - what
- id: exec-body
  source: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  file: ForeignBridgeErcToErcV2.sol
  lines:
  - 712
  - 724
  has: function executeSignatures(uint8[] vs, bytes32[] rs, bytes32[] ss, bytes message) external {
  says: anyone may call executeSignatures; it checks the signatures, refuses an already-relayed message and pays
    the recipient
  for:
  - evidence-1
  - what
- id: required-read
  source: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  file: ForeignBridgeErcToErcV2.sol
  line: 147
  has: uint256 requiredSignatures = _validatorContract.requiredSignatures();
  says: the number of signatures needed is read from the validator contract
  for:
  - what
- id: signatures-read
  source: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  file: ForeignBridgeErcToErcV2.sol
  line: 152
  has: for (uint256 i = 0; i < requiredSignatures; i++) {
  says: only the first requiredSignatures signatures are read
  for:
  - action
- id: recover
  source: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  file: ForeignBridgeErcToErcV2.sol
  line: 153
  has: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isvalidator
  source: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  file: ForeignBridgeErcToErcV2.sol
  line: 154
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: each recovered address must be a validator held by the validator contract
  for:
  - evidence-1
  - justification
  - what
- id: relayed-once
  source: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  file: ForeignBridgeErcToErcV2.sol
  line: 720
  has: require(!relayedMessages(txHash));
  says: a message is refused once relayed, so nothing is re-checked later
  for:
  - notes
- id: required
  call: '0x69a186151c49b72778411ee40b11720e03dfbc29'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two signatures are required at the block
  for:
  - action
  - what
- id: vcount
  call: '0x69a186151c49b72778411ee40b11720e03dfbc29'
  fn: validatorCount()(uint256)
  is: 3
  says: the validator set holds three validators at the block
  for:
  - action
  - evidence-2
  - what
- id: vlist
  call: '0x69a186151c49b72778411ee40b11720e03dfbc29'
  fn: validatorsList()(address[])
  is:
  - '0x300006e3819a9baf8698f206901bbfa1ee30cfd9'
  - '0x30011c0c029b534ca5b3f2f32355a313940b2693'
  - '0x30022477a85395d34031f049a798396630236851'
  says: the three validator addresses at the block
  for:
  - evidence-2
- id: vimpl
  call: '0x69a186151c49b72778411ee40b11720e03dfbc29'
  fn: implementation()(address)
  is: '0x388113c7104042f79f21ada033f5f69cdb6aeaff'
  says: the validator contract is a proxy over the BridgeValidators code read here
  for:
  - evidence-2
- id: vowner
  call: '0x69a186151c49b72778411ee40b11720e03dfbc29'
  fn: owner()(address)
  is: '0x2096b96e51c839182df8ca0a5c88033390de1fb9'
  says: the validator set's owner, who alone can add or remove validators, is set at the block
  for:
  - action
  - justification
  - what
- id: v1-code
  code: '0x300006e3819a9baf8698f206901bbfa1ee30cfd9'
  is: empty
  says: the first validator's account holds no code at the block
  for:
  - evidence-2
- id: v2-code
  code: '0x30011c0c029b534ca5b3f2f32355a313940b2693'
  is: empty
  says: the second validator's account holds no code at the block
  for:
  - evidence-2
- id: v3-code
  code: '0x30022477a85395d34031f049a798396630236851'
  is: empty
  says: the third validator's account holds no code at the block
  for:
  - evidence-2
- id: add-validator
  source: '0x388113c7104042f79f21ada033f5f69cdb6aeaff'
  file: BridgeValidators.sol
  line: 175
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator set's owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-validator
  source: '0x388113c7104042f79f21ada033f5f69cdb6aeaff'
  file: BridgeValidators.sol
  line: 185
  has: function removeValidator(address _validator) external onlyOwner {
  says: the validator set's owner can remove a validator
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  has: 1626ba7e
  absent: true
  says: the bridge code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7fc8b3a967a23700c0e58d509825561ce0be19f0'
  has: 20c13b0b
  absent: true
  says: the bridge code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1bdfbf2d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EternalStorageProxy over ForeignBridgeErcToErcV2 (implementation 0x7fc8b3a9, byte-identical to
    the removed 0x17cbe2c7): executeSignatures recovers each signature with ecrecover and requires it to be one
    of the BridgeValidators set, of which only the first requiredSignatures (2) of 3 validators count, so a validator
    whose account takes real code stops counting and relaying stops once two of the three have taken code. PQ-17,
    INFORMATIONAL: a migration notice; the validator set owner 0x2096b96e can add or remove validators before that,
    and the bridge holds no WBTC and no ETH at the block. Corrections: none from the refuter, which re-read the
    validator contract tie itself (validatorContract() returns 0x69a18615, a proxy over the cited 0x388113c7 code).
    The author activity question stays open on the candidate card; a reader log read found no RelayedMessage event
    on this proxy in the 90 days to the block, which the next reader can weigh.'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: executeSignatures (the override that runs, line 712) reads requiredSignatures from the validator contract, recovers each signature with plain ecrecover and requires a stored validator; at the block the set is three codeless validators with 2 signatures required and a live owner able to add or remove them, and the bridge holds no WBTC and no ETH. The pattern is right by the decision order (a stored signer set a function can replace, no direct same-act path: PQ-17) and a key holder loses only by moving its own account to real code, so the migration-notice INFORMATIONAL rating fits. Nothing voids it: no other card covers this contract, the proxy_of and upgradeable facts are backed by checks, and the one open question (90-day activity) is a lead that keeps the card a candidate."
  claims: "e6c0cbbe4a909b54fc9e87082e34eacbb31b4f804a0ab5c7cec388c8d641f248"
related: []
---

## What happens

The bridge moves WBTC: it pays out deposits only when two of its three validators sign. Signatures are recovered with ecrecover and must be a validator's. A validator whose account takes real code stops counting; the validator set's owner can replace it before that. It holds no WBTC and no ETH.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x7fc8b3a967a23700c0e58d509825561ce0be19f0#code) recovers each signature with ecrecover and requires every signer to be a validator.
- The [validator set](https://etherscan.io/address/0x388113c7104042f79f21ada033f5f69cdb6aeaff#code) has three members whose accounts hold no code today, and its owner can add or remove them.

## Reviewer notes

### Mechanism

executeSignatures (the override that runs, line 712) is open to anyone: it asks the validator contract how many signatures it needs (hasEnoughValidSignatures reads the count at line 147 and the loop reads only that many, line 152), recovers each signature with ecrecover (line 153) and requires the recovered address to be one the validator contract holds (isValidator, line 154), then refuses an already-relayed message (line 720) and pays the recipient (onExecuteMessage, lines 708-709 and 722). The validator contract 0x69a186151c49b72778411ee40b11720e03dfbc29 is an EternalStorageProxy over BridgeValidators (0x388113c7104042f79f21ada033f5f69cdb6aeaff): at the block it lists three validators (0x300006e3819a9baf8698f206901bbfa1ee30cfd9, 0x30011c0c029b534ca5b3f2f32355a313940b2693, 0x30022477a85395d34031f049a798396630236851), all three accounts empty of code, validatorCount 3, requiredSignatures 2. addValidator and removeValidator (lines 175 and 185) are onlyOwner, and the owner at the block is 0x2096b96e51c839182df8ca0a5c88033390de1fb9, which is also the bridge proxy's upgradeability owner. Under the change, ecrecover returns nothing when the recovered account holds real code (an EIP-7702 delegation still recovers), so a validator that moves to real code stops counting; with two of three required, relaying stops once two validators' accounts take real code. The recovery is a plain Solidity ecrecover call, so it forwards all remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the recovery is a plain Solidity ecrecover call (line 153), which forwards all remaining gas; the code holds no constant gas for the precompile.
- Ruled out: An ERC-1271 path for a validator whose account has code: the code that runs holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A signature another party holds and the contract checks later: the message is spent in the call that checks it, and relayedMessages refuses a second relay (line 720).
- Ruled out: A closed path: the proxy is initialized, its implementation and validator contract are set, and the validator contract requires two signatures, so the signed path is live.
- Ruled out: Not affected because nothing is held: the WBTC and ETH balances are zero, but the signed path is live and the notice is about signatures counting, not about held funds.
- Ruled out: The same code elsewhere: the sibling proxy 0x695d84e2 runs byte-identical code over a different validator contract (0x15cea626); this card covers only this proxy, its validator set and the balances read at it.

### Questions

- Which transactions called this bridge in the 90 days before the block? No check here can read logs, so the card's activity is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
