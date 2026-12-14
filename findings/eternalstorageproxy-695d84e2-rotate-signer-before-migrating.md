---
id: eternalstorageproxy-695d84e2-rotate-signer-before-migrating
format: 2
title: 'ForeignBridge: replace a validator before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: A bridge message needs validator signatures; the validator set can be changed before a validator
  migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2#code
  copies: 1
  admin: '0x2096b96e51c839182df8ca0a5c88033390de1fb9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace each validator before its account takes real code; two migrated validators stop relaying. The owner
  can add or remove validators.
evidence_level: source
checks:
- id: code-here
  code: '0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2'
  is: contract
  bytes: 1137
  says: the address runs an EternalStorageProxy
  for:
  - notes
- id: impl-ptr
  call: '0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2'
  fn: implementation()(address)
  is: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  says: the proxy's implementation() returns the bridge code read here
  for:
  - notes
- id: exec-body
  source: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  file: ForeignBridgeErcToErcV2.sol
  line: 712
  has: function executeSignatures(uint8[] vs, bytes32[] rs, bytes32[] ss, bytes message) external {
  says: executeSignatures is defined here
  for:
  - what
- id: enough
  source: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  file: ForeignBridgeErcToErcV2.sol
  lines:
  - 140
  - 149
  has: uint256 requiredSignatures = _validatorContract.requiredSignatures();
  says: the message needs the required number of signatures
  for:
  - evidence-2
  - what
- id: recover
  source: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  file: ForeignBridgeErcToErcV2.sol
  line: 153
  has: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isvalidator
  source: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  file: ForeignBridgeErcToErcV2.sol
  line: 154
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: each recovered address must be a validator
  for:
  - evidence-1
  - justification
  - what
- id: validators
  call: '0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2'
  fn: validatorContract()(address)
  is: '0x15cea6265db6b59db31ca0d591bf710721df9e5d'
  says: the validator contract is set at this block
  for:
  - action
- id: required
  call: '0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2'
  fn: requiredSignatures()(uint256)
  is: '2'
  says: two signatures are required at this block
  for:
  - action
- id: no-1271
  bytecode: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: signatures-read
  source: '0x17cbe2c71859125a61df4daf0bc9c161e91c398d'
  file: ForeignBridgeErcToErcV2.sol
  line: 152
  has: for (uint256 i = 0; i < requiredSignatures; i++) {
  says: only the first requiredSignatures signatures are read
  for:
  - action
- id: validator-setters
  source: '0xdc44790263f1dca659cb52f6464b6d99252879e5'
  file: BridgeValidators.sol
  line: 175
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator owner can add a validator, and removeValidator sits at line 185
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-695d84e2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''or messages it signs stop relaying'' is false - requiredSignatures is 2 and the set
    has 3 validators, and only the first two signatures are read (line 152), so a message the migrated validator
    signed still relays on the other two; say its signature stops counting, that relaying stops once two of the
    three have code, and name addValidator/removeValidator on 0x15cea626; evidence-1: the author''s exec-body check
    cites the base executeSignatures at line 468; the override that runs is at line  (the card was edited after
    this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EternalStorageProxy over a ForeignBridgeErcToErcV2 bridge: executeSignatures recovers each signature
    with ecrecover and requires it to be a validator''s, and only the first requiredSignatures (2) of 3 validators
    are read. PQ-17, INFORMATIONAL: a validator whose account takes real code stops counting; relaying stops only
    when two of the three have, and the owner can add or remove validators. Corrections from the refuter: the action
    now says a migrated validator''s signature stops counting and names the two-of-three threshold and the validator
    contract''s owner-gated add/remove; the executeSignatures check cites the override that runs (line 712) and
    a new check cites the loop that reads only requiredSignatures signatures.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy 0x695d84e2 delegates to ForeignBridgeErcToErcV2 0x17cbe2c7 at block 26,438,999; executeSignatures at line 712 calls hasEnoughValidSignatures, which recovers each signature with ecrecover, requires isValidator, and reads only requiredSignatures (2) of the 3 validators. A validator with real code stops counting; the validator owner can add or remove validators (BridgeValidators lines 175/185). PQ-17 INFORMATIONAL, nothing breaks with nobody acting."
  claims: "42248b3068c4c07bc7699229ec1ca66e44b0d01cf774beadff4a2196b6c24a2f"
related: []
---

## What happens

The bridge releases a relayed deposit only with enough validator signatures. Each signature is recovered with ecrecover and must be a validator's. A validator whose account takes real code stops counting; the validator set can be changed.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x17cbe2c71859125a61df4daf0bc9c161e91c398d#code) recovers each signature with ecrecover and requires every signer to be a validator.
- [hasEnoughValidSignatures](https://etherscan.io/address/0x17cbe2c71859125a61df4daf0bc9c161e91c398d#code) counts the recovered validators against requiredSignatures.

## Reviewer notes

### Mechanism

executeSignatures (ForeignBridgeErcToErcV2.sol line 468) calls Message.hasEnoughValidSignatures (lines 140-160), which requires at least requiredSignatures signatures, recovers each with ecrecover (line 153) and requires isValidator(recoveredAddress) (line 154) with no duplicates. The validator contract is read through validatorContract(), which is set at this proxy and requires two signatures at this block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is with the validator contract's isValidator.
- Ruled out: A signature another party holds and the contract checks later: the message is spent in the same call, and relayedMessages refuses a second relay.
- Ruled out: An ERC-1271 path: the implementation holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A closed path: the proxy is initialized (owner and validator contract set) and requires two signatures at this block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
