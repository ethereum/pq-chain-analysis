---
id: rocketmegapoolproxy-b8dff64d-stored-bls-key
format: 2
title: Rocket Pool megapool deposits stored BLS keys that exit after the fork
status: candidate
severity: LOW
justification: "Deposits use the stored BLS key; a new delegate and the node operator's upgrade path can change that."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  name: "RocketMegapoolProxy"
  project: rocketpool
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d#code
  proxy_of: "0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51"
  copies: 392
  family: "0x4c388b7e04702bca81a6a486988451e1412cfbbb48a471c17efaefb17b8605a4"
  upgradeable: "yes"
  admin: 
value:
  usd: 430514
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before the fork, deploy a megapool delegate that records each validator's new key, and have node operators switch their megapools to it."
evidence_level: source
checks:
- id: impl-name
  source: "0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51"
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  line: 39
  has: "contract RocketMegapoolProxy is RocketMegapoolProxyInterface, RocketMegapoolStorageLayout {"
  says: "the clone's target is the RocketMegapoolProxy contract"
  for: [name]
- id: clone-target
  bytecode: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  has: "0x363d3d373d3d3d363d731b389d76a04d01026c5f5b0a125d4ccf26f9cd51"
  says: "the megapool's code is an EIP-1167 clone that delegates to 0x1b389d76"
  for: [proxy_of]
- id: upgrade-path
  source: "0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51"
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  line: 115
  has: "function delegateUpgrade() public override notSelf {"
  says: "the megapool can switch to a new delegate contract"
  for: [upgradeable, justification, action]
- id: upgrade-new
  source: "0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51"
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  lines: [129, 132]
  has: "address newDelegate = getContractAddress(\"rocketMegapoolDelegate\"); require(oldDelegate != newDelegate, \"Already using latest\"); // Set new delegate rocketMegapoolDelegate = newDelegate;"
  says: "the upgrade switches to the network's current megapool delegate"
  for: [upgradeable, justification, action]
- id: delegate
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getDelegate()(address)"
  says: "the megapool's stored delegate is 0xca3dd4be"
  for: [upgradeable, notes]
  is: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
- id: effective-delegate
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getEffectiveDelegate()(address)"
  says: "the megapool's effective delegate is 0xca3dd4be"
  for: [upgradeable, notes]
  is: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
- id: use-latest
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getUseLatestDelegate()(bool)"
  says: "the megapool does not automatically follow the latest delegate"
  for: [notes]
  is: false
- id: prestake-value
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 49
  has: "uint256 constant internal prestakeValue = 1 ether;"
  says: "the prestake sends 1 ETH"
  for: [what, evidence-1, notes]
- id: new-validator
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 225
  has: "function newValidator(uint256 _bondAmount, bool _useExpressTicket, bytes calldata _validatorPubkey, bytes calldata _validatorSignature, bytes32 _depositDataRoot) external onlyRocketNodeDeposit {"
  says: "the delegate records a new validator's key and signature"
  for: [what]
- id: store-key
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 245
  has: "pubkeys[validatorId] = _validatorPubkey;"
  says: "the validator's key is stored in the megapool"
  for: [what, evidence-1]
- id: assign-funds
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 328
  has: "function assignFunds(uint32 _validatorId) external payable onlyLatestContract(\"rocketDepositPool\", msg.sender) {"
  says: "the prestake step assigns funds to the validator"
  for: [what, evidence-1]
- id: prestake-key
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 341
  has: "bytes memory pubkey = pubkeys[_validatorId];"
  says: "the prestake reads the stored validator key"
  for: [what, evidence-1]
- id: prestake-deposit
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 343
  has: "casperDeposit.deposit{value: prestakeValue}(pubkey, abi.encodePacked(getWithdrawalCredentials()), signature, depositDataRoot);"
  says: "the prestake deposits the stored key to the deposit contract"
  for: [what, evidence-1]
- id: stake
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 363
  has: "function stake(uint32 _validatorId) external onlyRocketMegapoolManager {"
  says: "the stake step completes the deposit for the validator"
  for: [what, evidence-1]
- id: stake-key
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 386
  has: "bytes memory pubkey = pubkeys[_validatorId];"
  says: "the stake step reads the stored validator key"
  for: [what, evidence-1]
- id: stake-deposit
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 388
  has: "casperDeposit.deposit{value: assignedUsed}(pubkey, abi.encodePacked(getWithdrawalCredentials()), signature, depositDataRoot);"
  says: "the stake step deposits the rest using the stored key"
  for: [what, evidence-1]
- id: manager-stake
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 100
  has: "function stake(RocketMegapoolInterface _megapool, uint32 _validatorId, uint64 _slotTimestamp, ValidatorProof calldata _validatorProof, SlotProof calldata _slotProof) override external onlyRegisteredMegapool(address(_megapool)) {"
  says: "the manager verifies the validator before the stake step"
  for: [what, evidence-2]
- id: manager-match
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 118
  has: "require(keccak256(_validatorProof.validator.pubkey) == keccak256(pubkey), \"Pubkey does not match\");"
  says: "the beacon chain validator's key must equal the stored key"
  for: [what, evidence-2]
- id: manager-call
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 120
  has: "_megapool.stake(_validatorId);"
  says: "the manager calls the megapool's stake step"
  for: [what, evidence-2]
- id: validator-count
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getValidatorCount()(uint32)"
  says: "the megapool has 9 validators at the block"
  for: [notes]
  is: 9
- id: assigned-value
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getAssignedValue()(uint256)"
  says: "279 ETH is assigned to the megapool's validators at the block"
  for: [notes, whose]
  is: 279000000000000000000
- id: node-bond
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getNodeBond()(uint256)"
  says: "the node operator's bond is 36 ETH at the block"
  for: [whose]
  is: 36000000000000000000
- id: user-capital
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getUserCapital()(uint256)"
  says: "user capital is 252 ETH at the block"
  for: [whose]
  is: 252000000000000000000
- id: pubkey0
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getValidatorPubkey(uint32)(bytes)"
  args:
  - 0
  says: "validator 0's stored key is 48 bytes"
  for: [what, evidence-1]
  is: "0x8a88fa4d937ffe2a4657a4a6419ae89d7c120d424632ad404879adc2088ec1bb26809f00d6637325b0182ec724529684"
- id: withdrawal-credentials
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getWithdrawalCredentials()(bytes32)"
  says: "withdrawals go to the megapool"
  for: [what, notes]
  is: "0x010000000000000000000000b8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
- id: manager-count
  call: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  fn: "getValidatorCount()(uint256)"
  says: "the megapool manager reports 5,755 validators at the block"
  for: [notes]
  is: 5755
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: project
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 18
  has: "Rocket Pool is a first-of-its-kind Ethereum staking pool protocol"
  says: "the verified source names Rocket Pool as its author"
  for: [project]
- id: storage-guard
  source: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  file: contracts/contract/RocketStorage.sol
  line: 215
  has: "function setAddress(bytes32 _key, address _value) onlyLatestRocketNetworkContract override external {"
  says: "only a current Rocket Pool network contract can set a contract address, the delegate's included"
  for: [justification, action, notes]
- id: storage-guard-rule
  source: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  file: contracts/contract/RocketStorage.sol
  line: 70
  has: "require(booleanStorage[keccak256(abi.encodePacked(\"contract.exists\", msg.sender))], \"Invalid or outdated network contract\");"
  says: "after initialisation the caller must be a registered network contract"
  for: [notes]
- id: expiry-buffer
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegateBase.sol
  line: 41
  has: "uint256 constant internal upgradeBuffer = 120 days;"
  says: "a deprecated delegate expires 120 days later"
  for: [notes]
- id: expiry-set
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegateBase.sol
  lines: [55, 58]
  has: "expirationTime = block.timestamp + upgradeBuffer;"
  says: "a network contract's upgrade deprecates the delegate, starting the countdown"
  for: [notes]
- id: expiry-forces
  source: "0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51"
  file: contracts/contract/megapool/RocketMegapoolProxy.sol
  lines: [99, 100]
  has: "if (getDelegateExpired()) { _delegateUpgrade();"
  says: "once the delegate has expired, any call to the megapool switches it to the network's current delegate"
  for: [action, notes]
- id: delegate-latest
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getAddress(bytes32)(address)"
  args:
  - "0x545ae0a88400bfdb684d4c4645ecafa0a1d9b7d552c288cde0014b9570fb26a3"
  is: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  says: "the network's current megapool delegate is the one this megapool uses"
  for: [notes]
- id: delegate-expiry
  call: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  fn: "getExpirationTime()(uint256)"
  is: 0
  says: "the current delegate has not been deprecated at the block"
  for: [notes]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Rocket Pool megapool stores each validator's 48-byte key and signature, deposits 1 ETH at prestake and the rest at stake, and checks the beacon chain validator's key against it. At EIP-8530's fork validators take a new XMSS key or exit, so a deposit of a stored key funds an exited validator.

## Evidence

- The [megapool](https://etherscan.io/address/0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d#code) stores each validator's 48-byte key and deposits the stored key in its prestake and stake steps.
- The [megapool manager](https://etherscan.io/address/0xf2ccd522ba5ffeda28fe0389963845d61f342034#code) requires the beacon chain validator's key to equal the stored key before the stake step.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

newValidator (RocketMegapoolDelegate.sol 225) stores the validator's key in pubkeys (245). assignFunds (328) reads pubkeys[_validatorId] (341) and deposits 1 ETH from it (343); stake (363) reads the same stored key (386) and deposits the rest (388). RocketMegapoolManager.stake (RocketMegapoolManager.sol 100) requires the beacon chain validator's pubkey to equal the stored key (118) before calling _megapool.stake(_validatorId) (120). Under the pq fork a deposit naming a BLS key resolves to compute_legacy_xmss_pubkey(key), an unregistered validator exited at the fork or a new validator exited at once. A new delegate can be set for the network in rocketStorage, and the megapool's delegateUpgrade (RocketMegapoolProxy.sol 115) switches to it when called by the node operator or its withdrawal address (129-132); getDelegate and getEffectiveDelegate both return 0xca3dd4be at the block, with useLatestDelegate false. The megapool has 9 validators and 279 ETH assigned (getAssignedValue), with a 36 ETH node bond and 252 ETH of user capital recorded; the manager reports 5,755 validators.

Only a registered Rocket Pool network contract sets rocketMegapoolDelegate (RocketStorage.sol 215, 70). Deprecating a delegate starts a 120-day countdown (RocketMegapoolDelegateBase.sol 41, 55-58), after which any call moves the megapool to the current delegate (RocketMegapoolProxy.sol 99-100), without its operator. At the block this megapool uses the current delegate, not deprecated.

### Checks

- eth_getCode at block 26,670,009: 45 bytes
- EIP-1167 clone of 0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51 (fixed in the code)
- owner() and admin() at block 26,670,009: no answer
- Sourcify/Blockscout/Routescan for 0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d: verified, name RocketMegapoolProxy
- Sourcify/Blockscout/Routescan for 0x1b389d76a04d01026c5f5b0a125d4ccf26f9cd51: verified, name RocketMegapoolProxy
- value at block 26,670,009: 279.00 ETH + 0 priced tokens = $430,514
- getValidatorCount() 9; getAssignedValue() 279 ETH; getNodeBond() 36 ETH; getUserCapital() 252 ETH at block 26,670,009
- getDelegate() and getEffectiveDelegate() 0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd; getUseLatestDelegate() false
- getWithdrawalCredentials() 0x010000000000000000000000b8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d; getValidatorPubkey(0) 0x8a88fa4d...29684 (48 bytes)
- RocketMegapoolManager 0xf2ccd522ba5ffeda28fe0389963845d61f342034: getValidatorCount() 5,755; a scan of its validators at block 26,670,009 found 392 distinct megapools, 21 with a validator in prestake

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: #3983: who sets the delegate answered; the copies question stays.

### Questions

- copies is 392: a scan of the manager's 5,755 validators at the block found 392 distinct megapools; whether other megapools exist outside that set is not established.
