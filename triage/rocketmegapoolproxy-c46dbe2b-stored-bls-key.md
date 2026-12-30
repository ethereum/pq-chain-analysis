---
id: rocketmegapoolproxy-c46dbe2b-stored-bls-key
format: 2
title: Rocket Pool megapool cannot stake or settle its validators after the fork
status: candidate
severity: LOW
justification: No proof matches a stored BLS key after the fork; Rocket Pool can deploy a new delegate, manager
  and verifier.
category: breaks-at-activation
pattern: PQ-25
study: null
as_of: 2026-12-20
block: 26670009
contract:
  address: '0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
  name: RocketMegapoolProxy
  project: rocketpool
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744#code
  proxy_of: '0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51'
  copies: 393
  family: '0x4c388b7e04702bca81a6a486988451e1412cfbbb48a471c17efaefb17b8605a4'
  upgradeable: 'yes'
  admin: null
value:
  usd: 2708
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: At least 120 days before the fork, deploy a megapool delegate, manager and state verifier that record and
  accept validators' XMSS keys.
evidence_level: source
checks:
- id: impl-name
  source: '0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51'
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  line: 39
  has: contract RocketMegapoolProxy is RocketMegapoolProxyInterface, RocketMegapoolStorageLayout {
  says: the clone's target is the RocketMegapoolProxy contract
  for:
  - name
- id: clone-target
  bytecode: '0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
  has: '0x363d3d373d3d3d363d731b389d76a04d01026c5f5b0a125d4ccf26f9cd51'
  says: the megapool's code is an EIP-1167 clone that delegates to 0x1b389d76
  for:
  - proxy_of
- id: upgrade-path
  source: '0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51'
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  line: 115
  has: function delegateUpgrade() public override notSelf {
  says: the megapool can switch to a new delegate contract
  for:
  - upgradeable
  - justification
  - action
- id: upgrade-new
  source: '0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51'
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  lines:
  - 129
  - 132
  has: address newDelegate = getContractAddress("rocketMegapoolDelegate"); require(oldDelegate != newDelegate, "Already
    using latest"); // Set new delegate rocketMegapoolDelegate = newDelegate;
  says: the upgrade switches to the network's current megapool delegate
  for:
  - upgradeable
  - justification
  - action
- id: delegate
  call: '0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
  fn: getDelegate()(address)
  says: the megapool's stored delegate is 0xca3dd4be
  for:
  - upgradeable
  is: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
- id: effective-delegate
  call: '0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
  fn: getEffectiveDelegate()(address)
  says: the megapool's effective delegate is 0xca3dd4be
  for:
  - upgradeable
  is: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
- id: prestake-value
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 49
  has: uint256 constant internal prestakeValue = 1 ether;
  says: the prestake sends 1 ETH
  for:
  - what
  - evidence-1
- id: new-validator
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 225
  has: function newValidator(uint256 _bondAmount, bool _useExpressTicket, bytes calldata _validatorPubkey, bytes
    calldata _validatorSignature, bytes32 _depositDataRoot) external onlyRocketNodeDeposit {
  says: the delegate records a new validator's key and signature
  for:
  - what
- id: store-key
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 245
  has: pubkeys[validatorId] = _validatorPubkey;
  says: the validator's key is stored in the megapool
  for:
  - what
  - evidence-1
- id: assign-funds
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 328
  has: function assignFunds(uint32 _validatorId) external payable onlyLatestContract("rocketDepositPool", msg.sender)
    {
  says: the prestake step assigns funds to the validator
  for:
  - what
  - evidence-1
- id: prestake-key
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 341
  has: bytes memory pubkey = pubkeys[_validatorId];
  says: the prestake reads the stored validator key
  for:
  - what
  - evidence-1
- id: prestake-deposit
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 343
  has: 'casperDeposit.deposit{value: prestakeValue}(pubkey, abi.encodePacked(getWithdrawalCredentials()), signature,
    depositDataRoot);'
  says: the prestake deposits the stored key to the deposit contract
  for:
  - what
  - evidence-1
- id: stake
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 363
  has: function stake(uint32 _validatorId) external onlyRocketMegapoolManager {
  says: the stake step completes the deposit for the validator
  for:
  - what
  - evidence-1
- id: stake-key
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 386
  has: bytes memory pubkey = pubkeys[_validatorId];
  says: the stake step reads the stored validator key
  for:
  - what
  - evidence-1
- id: stake-deposit
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 388
  has: 'casperDeposit.deposit{value: assignedUsed}(pubkey, abi.encodePacked(getWithdrawalCredentials()), signature,
    depositDataRoot);'
  says: the stake step deposits the rest using the stored key
  for:
  - what
  - evidence-1
- id: manager-stake
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 100
  has: function stake(RocketMegapoolInterface _megapool, uint32 _validatorId, uint64 _slotTimestamp, ValidatorProof
    calldata _validatorProof, SlotProof calldata _slotProof) override external onlyRegisteredMegapool(address(_megapool))
    {
  says: the manager verifies the validator before the stake step
  for:
  - what
  - evidence-2
- id: manager-match
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 118
  has: require(keccak256(_validatorProof.validator.pubkey) == keccak256(pubkey), "Pubkey does not match");
  says: the beacon chain validator's key must equal the stored key
  for:
  - what
  - evidence-2
- id: manager-call
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 120
  has: _megapool.stake(_validatorId);
  says: the manager calls the megapool's stake step
  for:
  - what
  - evidence-2
- id: manager-verifier
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 104
  has: BeaconStateVerifierInterface beaconStateVerifier = BeaconStateVerifierInterface(getContractAddress("beaconStateVerifier"));
  says: the manager reads the network's state verifier, which the network can replace
  for:
  - justification
  - action
- id: manager-proof
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 105
  has: require(beaconStateVerifier.verifyValidator(_slotTimestamp, _slotProof.slot, _validatorProof), "Invalid validator
    proof");
  says: the stake step needs a proof of the beacon chain validator
  for:
  - what
  - evidence-2
- id: exit-match
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 173
  has: require(keccak256(_validatorProof.validator.pubkey) == keccak256(pubkey), "Pubkey does not match");
  says: recording an exit needs a proof with the stored key
  for:
  - what
  - evidence-2
- id: final-match
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 248
  has: require(keccak256(_validatorProof.validator.pubkey) == keccak256(pubkey), "Pubkey does not match");
  says: recording a final balance needs a proof with the stored key
  for:
  - what
  - evidence-2
- id: pubkey0
  call: '0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
  fn: getValidatorPubkey(uint32)(bytes)
  args:
  - 0
  says: validator 0's stored key is 48 bytes
  for:
  - what
  - evidence-1
  is: '0xb3f1fc3a72f1ee6038112071de74547710e183744217527250a183d1bf9bbb1f7cc39e2edcca6b9e4f548e0a9b2ca093'
- id: withdrawal-credentials
  call: '0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
  fn: getWithdrawalCredentials()(bytes32)
  says: withdrawals go to the megapool
  for:
  - what
  is: '0x010000000000000000000000c46dbe2bab2fa15ad4fd24f69c04ff407ec5d744'
- id: spec-fork
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md
  says: at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte
    field) or exits
  for:
  - what
  - evidence-3
- id: spec-deposit
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit
  says: a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once
  for:
  - what
  - evidence-3
- id: project
  source: '0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd'
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 18
  has: Rocket Pool is a first-of-its-kind Ethereum staking pool protocol
  says: the verified source names Rocket Pool as its author
  for:
  - project
- id: storage-guard
  source: '0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46'
  file: contracts/contract/RocketStorage.sol
  line: 215
  has: function setAddress(bytes32 _key, address _value) onlyLatestRocketNetworkContract override external {
  says: only a current Rocket Pool network contract can set a contract address, the delegate's included
  for:
  - justification
  - action
- id: expiry-forces
  source: '0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51'
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  lines:
  - 99
  - 100
  has: if (getDelegateExpired()) { _delegateUpgrade();
  says: once the delegate has expired, any call to the megapool switches it to the network's current delegate
  for:
  - action
sources:
- who: skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related:
- rocketmegapoolproxy-b8dff64d-stored-bls-key
---

## What happens

This Rocket Pool megapool stores each validator's BLS key, and the network's manager compares it with the beacon chain's. At EIP-8530's fork validators take an XMSS key or exit, so no proof matches: the 31 ETH stake step fails, and exits and final balances cannot be recorded.

## Evidence

- The [megapool](https://etherscan.io/address/0xc46dbe2bab2fa15ad4fd24f69c04ff407ec5d744#code) stores each validator's 48-byte key, deposits it with 1 ETH at prestake, and keeps the other 31 ETH for the stake step.
- The [megapool manager](https://etherscan.io/address/0xf2ccd522ba5ffeda28fe0389963845d61f342034#code) needs a proof with the stored key to stake a validator, record its exit or record its final balance.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

The same code family as 0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d (code hash 0xe42a5c99f89c3f579c137c3306f441d71587786d723742ba9a096c76fc193a10), whose reviewed card (rocketmegapoolproxy-b8dff64d-stored-bls-key) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,670,009 and gave the card's result: those on the card's address of this address, the values it read from its contract (delegate, effective-delegate) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Given to the script for this address and asked through the card's checks that name them: its first stored key, read with getValidatorPubkey(0) at the block.
- Left out here: check use-latest and what rests on it (notes), because it gives FAIL: True.
- Left out here: check validator0 and what rests on it (notes), because it gives FAIL: 0, 0, 0, 32000, 1, False, False, False, False, False, False, False, False.
- Left out here: check validator-count and what rests on it (notes), because it gives FAIL: 27.
- Left out here: check assigned-value and what rests on it (notes, whose), because it gives FAIL: 0.
- Left out here: check node-bond and what rests on it (whose), because it gives FAIL: 108000000000000000000.
- Left out here: check user-capital and what rests on it (whose), because it gives FAIL: 756000000000000000000.
- Left out with those parts: check dissolve-wait.
- Left out with those parts: check dissolve-time.
- Left out with those parts: check factory-nonce.
- Left out with those parts: check factory-nonce-start.
- Left out with those parts: check factory-clone.
- Left out with those parts: check lock-gate.
- Left out with those parts: check lock-send.
- Left out with those parts: check lock-set.
- Left out with those parts: check lock-holds.
- Left out with those parts: check rpip72.
- Left out with those parts: check manager-count.
- Left out with those parts: check storage-guard-rule.
- Left out with those parts: check expiry-buffer.
- Left out with those parts: check expiry-set.
- Left out with those parts: check delegate-latest.
- Left out with those parts: check delegate-expiry.

### History

- 2026-12-30: Written by script from the reviewed card of the same code (rocketmegapoolproxy-b8dff64d-stored-bls-key), by tools/copies.py; no reader has read this address.
