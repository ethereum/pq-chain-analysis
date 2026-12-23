---
id: rocketmegapoolproxy-b8dff64d-stored-bls-key
format: 2
title: Rocket Pool megapool cannot stake or settle its validators after the fork
status: confirmed
severity: LOW
justification: "No proof matches a stored BLS key after the fork; Rocket Pool can deploy a new delegate, manager and verifier."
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
action: "At least 120 days before the fork, deploy a megapool delegate, manager and state verifier that record and accept validators' XMSS keys."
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
- id: manager-verifier
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 104
  has: 'BeaconStateVerifierInterface beaconStateVerifier = BeaconStateVerifierInterface(getContractAddress("beaconStateVerifier"));'
  says: "the manager reads the network's state verifier, which the network can replace"
  for: [justification, action, notes]
- id: manager-proof
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 105
  has: 'require(beaconStateVerifier.verifyValidator(_slotTimestamp, _slotProof.slot, _validatorProof), "Invalid validator proof");'
  says: "the stake step needs a proof of the beacon chain validator"
  for: [what, evidence-2]
- id: exit-match
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 173
  has: 'require(keccak256(_validatorProof.validator.pubkey) == keccak256(pubkey), "Pubkey does not match");'
  says: "recording an exit needs a proof with the stored key"
  for: [what, evidence-2]
- id: final-match
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 248
  has: 'require(keccak256(_validatorProof.validator.pubkey) == keccak256(pubkey), "Pubkey does not match");'
  says: "recording a final balance needs a proof with the stored key"
  for: [what, evidence-2]
- id: dissolve-wait
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 405
  has: 'require(block.timestamp > validator.lastAssignmentTime + timeBeforeDissolve, "Not enough time has passed");'
  says: "without a proof, a prestaked validator is dissolved only after a waiting time"
  for: [notes]
- id: dissolve-time
  call: "0x40628faac22383327b9f7bbc86cd1857050a2dce"
  fn: "getTimeBeforeDissolve()(uint256)"
  is: 31536000
  says: "the waiting time is 365 days"
  for: [notes]
- id: factory-nonce
  nonce: "0xd5bffeaa9f373b9c367132772faa0b88e3f0e38b"
  is: 393
  says: "the factory has made 392 contracts, one per nonce after the first"
  for: [notes]
- id: factory-nonce-start
  nonce: "0xd5bffeaa9f373b9c367132772faa0b88e3f0e38b"
  at: 24416524
  is: 1
  says: "the factory's nonce was 1 when it was deployed"
  for: [notes]
- id: factory-clone
  source: "0xd5bffeaa9f373b9c367132772faa0b88e3f0e38b"
  file: contracts/contract/megapool/RocketMegapoolFactory.sol
  line: 103
  has: 'address proxy = rocketMegapoolProxy.cloneDeterministic(salt);'
  says: "the factory makes one clone per megapool"
  for: [notes]
- id: validator0
  call: "0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d"
  fn: "getValidatorInfo(uint32)(uint32,uint32,uint32,uint32,uint64,bool,bool,bool,bool,bool,bool,bool,bool)"
  args: [0]
  is: [1792656215, 32000, 4000, 1000, 0, false, false, true, false, false, false, false, false]
  says: "validator 0 is not staked: it was assigned its funds on 2026-10-22"
  for: [notes]
- id: lock-gate
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 208
  has: 'function challengeExit(ExitChallenge[] calldata _challenges) override external onlyTrustedNode(msg.sender) {'
  says: "a trusted node can challenge a validator, with no proof"
  for: [notes]
- id: lock-send
  source: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 218
  has: '_challenges[i].megapool.challengeExit(_challenges[i].validatorIds[j]);'
  says: "the manager passes each challenge to the megapool"
  for: [notes]
- id: lock-set
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  lines: [584, 586]
  has: 'numLockedValidators += 1;'
  says: "a challenge locks the megapool"
  for: [notes]
- id: lock-holds
  source: "0xca3dd4bee7c174903dbf66c3897c27e9adaaebdd"
  file: contracts/contract/megapool/RocketMegapoolDelegate.sol
  line: 478
  has: 'require(numLockedValidators == 0, "Megapool locked");'
  says: "a locked megapool cannot share out its balance as rewards"
  for: [notes]
- id: rpip72
  ref: "https://github.com/rocket-pool/RPIPs/blob/a7a533334b4faeffc42814174bb0aea36e3e942c/RPIPs/RPIP-72.md"
  says: "Rocket Pool's design: a challenge holds distribution up without a proof, so a failure of proofs causes a delay but no loss of funds"
  for: [notes]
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake, exit and final-balance proofs must name the stored BLS key, which no validator has after the fork; a trusted node's lock holds distribution without a proof, so liveness."
  claims: "3fb281be3d424a6491cf73eb851bd613bd858f30bd07bb4f05b1b1d08ff347e8"
related: [beaconstateverifier-e9a114c5-bls-validator-format]
---

## What happens

This Rocket Pool megapool stores each validator's BLS key, and the network's manager compares it with the beacon chain's. At EIP-8530's fork validators take an XMSS key or exit, so no proof matches: the 31 ETH stake step fails, and exits and final balances cannot be recorded.

## Evidence

- The [megapool](https://etherscan.io/address/0xb8dff64ddccfd6cb8032f4d8ca930a36bdc3c47d#code) stores each validator's 48-byte key, deposits it with 1 ETH at prestake, and keeps the other 31 ETH for the stake step.
- The [megapool manager](https://etherscan.io/address/0xf2ccd522ba5ffeda28fe0389963845d61f342034#code) needs a proof with the stored key to stake a validator, record its exit or record its final balance.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

newValidator stores the key (RocketMegapoolDelegate.sol 245). assignFunds deposits it with 1 ETH (341-343): the only step that can still fund a stored key after the fork. The 31 ETH step (386-388) runs only from RocketMegapoolManager.stake, which needs a proof from the state verifier (105) with the stored key (118). notifyExit (173) and notifyFinalBalance (248) need the same match. The verifier is a finding of its own (related).

This megapool's 279 ETH is nine validators' 31 ETH, in prestake since 22 October 2026. If they are not staked before the fork, the ETH waits until anyone dissolves them, 365 days after assignment (delegate 405).

The network's registered contracts set the delegate, manager and verifier (RocketStorage.sol 215, 70). A deprecated delegate expires after 120 days, and any call then moves the megapool to the current one (RocketMegapoolProxy.sol 99-100); before that its operator can switch (115-132).

### Checks

- Impact: liveness, on the lead's ruling of 2026-12-22 (#4544). Rocket Pool lists as a known issue (https://rocketpool.net/protocol/security) that an exit nobody reports or challenges has its principal shared out as rewards, and after the fork nobody can report one. But a trusted node can still challenge without a proof (manager 208-223, delegate 577-586), which stops the megapool's distribution (478). RPIP-72 chose this so that a failure of proofs causes a delay and no loss (`rpip72`, `lock-gate`, `lock-holds`).
- Copies: the factory's nonce is 393 at the block and was 1 at its deployment, so it made 392 contracts, one clone each. The manager's 5,755 validators belong to 392 megapools, the same set.
- Of the 392, a scan at the block found 277 with a live validator, 214 holding ETH, and 21 validators in prestake in 5 megapools; 375 do not follow new delegates by themselves.
- Read at block 26,670,009: EIP-1167 clone of 0x1b389d76, current delegate 0xca3dd4be (not deprecated), 9 validators, 279 ETH held, node bond 36 ETH, user capital 252 ETH.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009; judgment written for issue #3917.
- 2026-12-20: #3983: who sets the delegate answered; the copies question stays.
- 2026-12-22: #4544: copies answered by the factory's nonce. Corrected: the 31 ETH step cannot fund an exited validator, it fails; exits and final balances added; the fix needs a new manager and verifier too.
- 2026-12-22: #4544: the lead ruled the impact liveness; the checks on a trusted node's lock and on RPIP-72 added, and confirmed by an agent other than its finder.
