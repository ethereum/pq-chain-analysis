---
id: brewlabshomeamb-19030831-entry-by-own-signature-only
format: 2
title: Bridge validators whose accounts take real code cannot submit signatures
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; it sends the call itself and can warm
  or vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  name: BrewlabsHomeAMB
  code: verified
  code_url: https://etherscan.io/address/0x4c659037d4ad659cc6d169dbaba483cd0de9f63a#code
  proxy_of: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x78abe4eb5e17a66aed9c6a1db029862850deef5f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addValidator and remove the old one if it moves its account to real code.
evidence_level: source
checks:
- id: submit
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/arbitrary_message/BasicHomeAMB.sol
  lines:
  - 77
  - 79
  has: require(msg.sender == Message.recoverAddressFromSignedMessage(_signature, _message, true));
  says: submitSignature recovers the signer of a message and requires it to equal the caller
  for:
  - evidence-1
  - justification
  - what
- id: validator-only
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/Validatable.sol
  lines:
  - 13
  - 17
  has: require(validatorContract().isValidator(msg.sender));
  says: onlyValidator requires the caller to be a validator in the validator contract
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/libraries/Message.sol
  line: 70
  has: return ecrecover(hashMessage(message, isAMBMessage), uint8(v), r, s);
  says: recoverAddressFromSignedMessage recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: collected
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/arbitrary_message/BasicHomeAMB.sol
  lines:
  - 103
  - 107
  has: emit CollectedSignatures(msg.sender, hashMsg, reqSigs);
  says: at requiredSignatures() the message is marked processed and CollectedSignatures is emitted
  for:
  - notes
- id: signature-view
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/arbitrary_message/BasicHomeAMB.sol
  lines:
  - 118
  - 121
  has: function signature(bytes32 _hash, uint256 _index) public view returns (bytes memory) {
  says: the stored signatures are only read through this view function
  for:
  - notes
- id: affirmation
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/arbitrary_message/BasicHomeAMB.sol
  line: 21
  has: function executeAffirmation(bytes memory _message) external onlyValidator {
  says: executeAffirmation is a validator call that checks no signature
  for:
  - notes
- id: confirm-info
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/arbitrary_message/AsyncInformationProcessor.sol
  lines:
  - 74
  - 78
  has: external onlyValidator {
  says: confirmInformation is a validator call that checks no signature
  for:
  - notes
- id: impl
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: implementation()(address)
  is: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  says: the proxy delegates to the BrewlabsHomeAMB implementation 0x4c65…
  for:
  - evidence-2
  - proxy_of
- id: name
  source: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  file: contracts/upgradeable_contracts/arbitrary_message/BrewlabsHomeAMB.sol
  line: 6
  has: contract BrewlabsHomeAMB is AsyncInformationProcessor {
  says: the verified implementation names the contract BrewlabsHomeAMB
  for:
  - name
- id: initialized
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: isInitialized()(bool)
  is: true
  says: the bridge is initialized at the block
  for:
  - notes
- id: reqsigs
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: requiredSignatures()(uint256)
  is: 1
  says: the bridge needs one validator signature to complete a message
  for:
  - what
- id: validator-contract
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: validatorContract()(address)
  is: '0x430c1cd12ddc16e2fa4be207219f68aa32571167'
  says: the bridge reads its validator set from 0x430c…1167
  for:
  - evidence-2
- id: validators
  call: '0x430c1cd12ddc16e2fa4be207219f68aa32571167'
  fn: validatorList()(address[])
  is:
  - '0x9b6be24fbca7912813685eab416f056cf95e2736'
  says: the validator contract lists one validator, 0x9b6b…2736
  for:
  - evidence-2
  - what
- id: validator-count
  call: '0x430c1cd12ddc16e2fa4be207219f68aa32571167'
  fn: validatorCount()(uint256)
  is: 1
  says: the validator contract holds one validator
  for:
  - evidence-2
  - what
- id: validator-required
  call: '0x430c1cd12ddc16e2fa4be207219f68aa32571167'
  fn: requiredSignatures()(uint256)
  is: 1
  says: the validator contract requires one signature
  for:
  - evidence-2
- id: is-validator
  call: '0x430c1cd12ddc16e2fa4be207219f68aa32571167'
  fn: isValidator(address)(bool)
  args:
  - '0x9b6be24fbca7912813685eab416f056cf95e2736'
  is: true
  says: 0x9b6b…2736 is a validator at the block
  for:
  - notes
- id: chains-src
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: sourceChainId()(uint256)
  is: 1
  says: the bridge's source chain id is 1, Ethereum
  for:
  - what
- id: chains-dst
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: destinationChainId()(uint256)
  is: 56
  says: the bridge's destination chain id is 56, BNB Chain
  for:
  - what
- id: upgradeable
  source: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  file: contracts/upgradeability/OwnedUpgradeabilityProxy.sol
  line: 49
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the proxy's implementation can be upgraded by its upgradeability owner
  for:
  - evidence-3
  - upgradeable
- id: only-upgrade-owner
  source: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  file: contracts/upgradeability/OwnedUpgradeabilityProxy.sol
  lines:
  - 29
  - 32
  has: require(msg.sender == upgradeabilityOwner());
  says: onlyUpgradeabilityOwner requires the caller to be the upgradeability owner
  for:
  - evidence-3
  - upgradeable
- id: only-owner
  source: '0xf66d68e710c17851d17d71980ffaa898612ddb3e'
  file: contracts/upgradeable_contracts/Ownable.sol
  line: 33
  has: require(msg.sender == owner());
  says: onlyOwner requires the caller to equal owner()
  for:
  - action
  - evidence-3
- id: upgrade-owner
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: upgradeabilityOwner()(address)
  is: '0x78abe4eb5e17a66aed9c6a1db029862850deef5f'
  says: the upgradeability owner is 0x78ab…ef5f at the block
  for:
  - evidence-3
  - upgradeable
- id: owner
  call: '0x1903083125299b9b6024989b5e8936be70dc7c72'
  fn: owner()(address)
  is: '0x78abe4eb5e17a66aed9c6a1db029862850deef5f'
  says: the bridge owner is 0x78ab…ef5f at the block
  for:
  - evidence-3
- id: validator-owner
  call: '0x430c1cd12ddc16e2fa4be207219f68aa32571167'
  fn: owner()(address)
  is: '0x78abe4eb5e17a66aed9c6a1db029862850deef5f'
  says: the same account owns the validator contract
  for:
  - action
  - evidence-3
- id: add-validator
  source: '0xf66d68e710c17851d17d71980ffaa898612ddb3e'
  file: contracts/upgradeable_contracts/BridgeValidators.sol
  lines:
  - 45
  - 48
  has: function addValidator(address _validator) external onlyOwner {
  says: the validator contract's owner can add a validator
  for:
  - action
  - evidence-3
- id: remove-validator
  source: '0xf66d68e710c17851d17d71980ffaa898612ddb3e'
  file: contracts/upgradeable_contracts/BridgeValidators.sol
  lines:
  - 50
  - 53
  has: function removeValidator(address _validator) external onlyOwner {
  says: the validator contract's owner can remove a validator
  for:
  - action
  - evidence-3
- id: remove-needs-two
  source: '0xf66d68e710c17851d17d71980ffaa898612ddb3e'
  file: contracts/upgradeable_contracts/BaseBridgeValidators.sol
  line: 60
  has: require(validatorCount() > requiredSignatures());
  says: removal needs more validators than required signatures, so a new one is added first
  for:
  - action
- id: owner-code
  code: '0x78abe4eb5e17a66aed9c6a1db029862850deef5f'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x78abe4eb5e17a66aed9c6a1db029862850deef5f'
  is: 414
  says: the owner account has sent 414 transactions
  for:
  - action
- id: validator-code
  code: '0x9b6be24fbca7912813685eab416f056cf95e2736'
  is: empty
  says: the validator account has no code at the block
  for:
  - notes
- id: validator-nonce
  nonce: '0x9b6be24fbca7912813685eab416f056cf95e2736'
  is: 310
  says: the validator account has sent 310 transactions
  for:
  - notes
- id: no-1271
  selector: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x4c659037d4ad659cc6d169dbaba483cd0de9f63a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19030831, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, covered by the amended EIP-8151 (no unfixed): BrewlabsHomeAMB
    behind an EternalStorageProxy (impl 0x4c659037) checks submitSignature as onlyValidator and requires msg.sender
    == the recovered signer; the validator sends the call itself and its own account code can vouch or warm it in
    that transaction. Live at the block (isInitialized true, one validator 0x9b6be24f with requiredSignatures 1);
    the owner 0x78abe4eb can add and remove validators and upgrade the proxy. Author and refuter agree; no reader
    correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: submitSignature requires the recovered signer to equal the caller and a validator, so the signer sends its own call and can vouch; proxy_of, upgradeable and name are backed by checks; no other card covers this contract."
  claims: "dc348788ad7ef85f9f7d9eb4bc9683bd0008c3bbc63802fa4935014acd5c196c"
related: []
---

## What happens

A message bridge between Ethereum and BNB Chain with one validator and one required signature. submitSignature recovers a message's ECDSA signer and requires it to be the caller and a validator. A validator whose account takes real code can no longer submit; an EIP-7702 delegation still works.

## Evidence

- [submitSignature](https://etherscan.io/address/0x4c659037d4ad659cc6d169dbaba483cd0de9f63a#code) is restricted to validators, recovers the signer with ecrecover, and requires it to equal the caller.
- [The validator contract](https://etherscan.io/address/0x430c1cd12ddc16e2fa4be207219f68aa32571167#code) lists one validator and requires one signature; the proxy runs the bridge code at 0x4c65….
- [The proxy](https://etherscan.io/address/0x1903083125299b9b6024989b5e8936be70dc7c72#code) is upgradeable, and the same account owns the validator contract, where it can add or remove validators.

## Reviewer notes

### Mechanism

The proxy at 0x1903… delegates every call to BrewlabsHomeAMB at 0x4c65… (implementation()). submitSignature (BasicHomeAMB lines 77-79) is onlyValidator: Validatable.sol line 14 requires validatorContract().isValidator(msg.sender); the function requires msg.sender to equal Message.recoverAddressFromSignedMessage(_signature, _message, true). The helper checks a 65-byte EIP-191 signature and returns ecrecover(...) (Message.sol lines 52-71, line 70). The recovered address is compared with the caller. On a match the signature is stored and the signer marked (lines 94-101); at requiredSignatures() (1) the message is marked processed and CollectedSignatures is emitted (lines 103-107). No other function recovers a signature. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so a validator whose account takes real code reverts at line 79; an EIP-7702 delegation still recovers. The recovered address must equal msg.sender, so the validator sends this call itself: it is the sender, can warm its account, and its own code can vouch. The validator contract 0x430c… (implementation 0xf66d…) holds one validator, 0x9b6b…2736, with requiredSignatures 1; its owner 0x78ab…ef5f can add and remove validators. The same account owns and can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: ecrecover is called through Solidity with all remaining gas (Message.sol line 70); no gas is fixed.
- Ruled out: A signature rechecked later: it is checked in the call that stores it (lines 77-107); stored signatures are only read by the view signature(hash, index) (lines 118-121).
- Ruled out: A direct call for the same act: no function records a validator's signature without recovering it; executeAffirmation (line 21) and confirmInformation (AsyncInformationProcessor line 74) are onlyValidator calls that submit no signature.
- Ruled out: The Message library also holds hasEnoughValidSignatures, which recovers signers, but no function of this contract calls it; submitSignature calls only recoverAddressFromSignedMessage.
- Ruled out: A stored-key comparison: the recovered address is compared with msg.sender (BasicHomeAMB line 79), not with the validator list; onlyValidator checks msg.sender separately (Validatable line 14).
- Ruled out: An ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: A user-submitted voucher: the caller must be the recovered signer itself (BasicHomeAMB line 79), so no other party sends this check on a validator's signature.
- Ruled out: A closed or dormant path: isInitialized() is true, validatorList() holds one validator 0x9b6b…2736 with no code at the block, and requiredSignatures() is 1.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
