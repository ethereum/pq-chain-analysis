---
id: depositsecuritymodule-39bb5d49-deposit-guardians
format: 2
title: "Four forged guardian keys send Lido's new stake to an attacker's validator"
status: confirmed
severity: MEDIUM
justification: "The new ETH of Lido's users is taken; three guardians' owners, or the module's owner, can put in post-quantum signers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26737860
contract:
  address: "0x39bb5d491e98a44d1bfe8047a737a81e296a63e0"
  name: "DepositSecurityModule"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x39bb5d491e98a44d1bfe8047a737a81e296a63e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 392098
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask at least three guardians' owners to nominate a delegate contract that checks a post-quantum signature."
evidence_level: executed
checks:
- id: root
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 470
  has: 'if (depositRoot != onchainDepositRoot) revert DepositRootChanged();'
  says: "the call must name the deposit contract's root of the moment; forged signatures can name it too"
  for: [what, notes]
- id: quorum-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 477
  has: 'sortedGuardianSignatures.length < _quorum'
  says: "as many guardian signatures as the quorum are needed"
  for: [what, evidence-1]
- id: sig
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 530
  has: 'SignatureChecker.isValidSignatureNow(guardian, msgHash, signature)'
  says: "each signature is checked for a listed guardian, by ERC-1271 when it is a contract"
  for: [what, evidence-1, notes]
- id: quorum
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: getGuardianQuorum()(uint256)
  is: 4
  says: "four signatures are needed"
  for: [what, evidence-1]
- id: guardians
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: getGuardians()(address[])
  is:
  - '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  - '0xe387ba1d5c9f6306ece9ac949c7fb6233dd5411e'
  - '0x35506190ca6df385aa6bc4a970646dd4f49426c1'
  - '0xdc1579636686c082fc3b00b9eb25259a110d0c44'
  - '0x031e597bcf680f1f2293b119b4b2b14096b15497'
  - '0x6a22d74a816662078f2371a7138e7614874cd61d'
  says: "the six guardians"
  for: [evidence-1, notes]
- id: delegate-src
  source: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  file: src/DelegationContract.sol
  line: 143
  has: 'SignatureChecker.isValidSignatureNow(delegate, hash, signature)'
  says: "a guardian contract accepts the signature of its delegate"
  for: [what, evidence-1, notes]
- id: delegate-1
  call: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  fn: getDelegate()(address)
  is: '0x5ecf14e7a3831d44e2f7d4542ba98c6c96e47420'
  says: "the delegate of guardian 1"
  for: [what, notes]
- id: delegate-1-key
  code: '0x5ecf14e7a3831d44e2f7d4542ba98c6c96e47420'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-2
  call: '0xe387ba1d5c9f6306ece9ac949c7fb6233dd5411e'
  fn: getDelegate()(address)
  is: '0x20ab528ba6c3323b5a54f0f146f9873aea7f0e96'
  says: "the delegate of guardian 2"
  for: [what, notes]
- id: delegate-2-key
  code: '0x20ab528ba6c3323b5a54f0f146f9873aea7f0e96'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-3
  call: '0x35506190ca6df385aa6bc4a970646dd4f49426c1'
  fn: getDelegate()(address)
  is: '0x06d6c4f26354aa1426c0abd79a5f18a5d5ff684f'
  says: "the delegate of guardian 3"
  for: [what, notes]
- id: delegate-3-key
  code: '0x06d6c4f26354aa1426c0abd79a5f18a5d5ff684f'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-4
  call: '0xdc1579636686c082fc3b00b9eb25259a110d0c44'
  fn: getDelegate()(address)
  is: '0x6af45f506fd171994d26d014fc079137532db219'
  says: "the delegate of guardian 4"
  for: [what, notes]
- id: delegate-4-key
  code: '0x6af45f506fd171994d26d014fc079137532db219'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-5
  call: '0x031e597bcf680f1f2293b119b4b2b14096b15497'
  fn: getDelegate()(address)
  is: '0xa4512893c5b8bcd8e7ae1caa56b8402951720d14'
  says: "the delegate of guardian 5"
  for: [what, notes]
- id: delegate-5-key
  code: '0xa4512893c5b8bcd8e7ae1caa56b8402951720d14'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-6
  call: '0x6a22d74a816662078f2371a7138e7614874cd61d'
  fn: getDelegate()(address)
  is: '0xc04c1979e37e53fd21e40bd089d311eeffdb4e00'
  says: "the delegate of guardian 6"
  for: [what, notes]
- id: delegate-6-key
  code: '0xc04c1979e37e53fd21e40bd089d311eeffdb4e00'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: nominate
  source: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  file: src/DelegationContract.sol
  line: 71
  has: 'function nominateDelegate(address delegate) external onlyOwner notTerminated {'
  says: "the guardian's owner names another delegate, which can be a contract"
  for: [action, justification, notes]
- id: cooldown
  call: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate counts after two days"
  for: [notes]
- id: owner
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: getOwner()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: "the module belongs to Lido's Agent"
  for: [admin, justification, notes]
- id: free
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: getDepositableEther()(uint256)
  is: 256000000000000000000
  says: "256 ETH of Lido's users was free for validators at the block"
  for: [whose, evidence-2, notes]
- id: module-in-use
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: depositSecurityModule()(address)
  is: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  says: "Lido's locator names this contract as its deposit security module"
  for: [notes]
- id: team
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 1
  has: '2026 Lido'
  says: "the verified source names Lido"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-lido-output.txt'
  says: "on a fork, four guardian signatures make Lido stake 32 ETH on an attacker's key; three are refused"
  for: [what, evidence-2, justification, notes]
- id: run-pools
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/pools.md'
  says: "the run record reads free ETH on nine blocks from 25,300,000 to 26,737,860 as 0 to 256 ETH; an operator listing his own key wasn't run"
  for: [notes]
- id: deposits-paused
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: isDepositsPaused()(bool)
  is: false
  says: "deposits are not paused at the block"
  for: [what, notes]
- id: nonce-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 474
  has: 'if (nonce != onchainNonce) revert ModuleNonceChanged();'
  says: "the call must name the module's current nonce"
  for: [notes]
- id: distance-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 478
  has: 'if (!_isMinDepositDistancePassed(stakingModuleId)) revert DepositTooFrequent();'
  says: "a deposit must wait out the module's block distance"
  for: [notes]
- id: blockhash-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 479
  has: 'if (blockHash == bytes32(0) || blockhash(blockNumber) != blockHash) revert DepositUnexpectedBlockHash();'
  says: "the call must name a recent block's hash"
  for: [notes]
- id: paused-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 480
  has: 'if (isDepositsPaused) revert DepositsArePaused();'
  says: "paused deposits stop the call"
  for: [notes]
- id: pause-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 371
  has: 'function pauseDeposits(uint256 blockNumber, GuardianSignature calldata sig) external {'
  says: "a guardian pauses deposits"
  for: [notes]
- id: pause-guardian
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 379
  has: 'if (!_isGuardian(msg.sender)) {'
  says: "a guardian's own call pauses without a signature"
  for: [notes]
- id: add-guardians
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 306
  has: 'function addGuardians(address[] memory addresses, uint256 newQuorum) external onlyOwner {'
  says: "the module's owner adds guardians"
  for: [justification, notes]
- id: remove-guardian
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 335
  has: 'function removeGuardian(address addr, uint256 newQuorum) external onlyOwner {'
  says: "the module's owner removes a guardian"
  for: [justification, notes]
- id: mod1-max
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMaxDepositsPerBlock(uint256)(uint256)
  args:
  - 1
  is: 150
  says: "module 1 takes at most 150 keys a call"
  for: [notes]
- id: mod2-max
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMaxDepositsPerBlock(uint256)(uint256)
  args:
  - 2
  is: 150
  says: "module 2 takes at most 150 keys a call"
  for: [notes]
- id: mod3-max
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMaxDepositsPerBlock(uint256)(uint256)
  args:
  - 3
  is: 30
  says: "module 3, the run's module, takes at most 30 keys a call"
  for: [notes]
- id: mod4-max
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMaxDepositsPerBlock(uint256)(uint256)
  args:
  - 4
  is: 100
  says: "module 4 takes at most 100 keys a call"
  for: [notes]
- id: mod5-max
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMaxDepositsPerBlock(uint256)(uint256)
  args:
  - 5
  is: 30
  says: "module 5 takes at most 30 keys a call"
  for: [notes]
- id: mod1-dist
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMinDepositBlockDistance(uint256)(uint256)
  args:
  - 1
  is: 25
  says: "module 1 waits 25 blocks after a deposit"
  for: [notes]
- id: mod2-dist
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMinDepositBlockDistance(uint256)(uint256)
  args:
  - 2
  is: 25
  says: "module 2 waits 25 blocks after a deposit"
  for: [notes]
- id: mod3-dist
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMinDepositBlockDistance(uint256)(uint256)
  args:
  - 3
  is: 25
  says: "module 3 waits 25 blocks after a deposit"
  for: [notes]
- id: mod4-dist
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMinDepositBlockDistance(uint256)(uint256)
  args:
  - 4
  is: 75
  says: "module 4 waits 75 blocks after a deposit"
  for: [notes]
- id: mod5-dist
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleMinDepositBlockDistance(uint256)(uint256)
  args:
  - 5
  is: 25
  says: "module 5 waits 25 blocks after a deposit"
  for: [notes]
- id: mod3-active
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleIsActive(uint256)(bool)
  args:
  - 3
  is: true
  says: "module 3 is active at the block"
  for: [notes]
- id: mod3-last
  call: '0xfddf38947afb03c621c71b06c9c70bce73f12999'
  fn: getStakingModuleLastDepositBlock(uint256)(uint256)
  args:
  - 3
  is: 26736964
  says: "module 3's last deposit was at block 26,736,964"
  for: [notes]
- id: owner-1
  call: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  fn: owner()(address)
  is: '0x2e6e175f57d7a18b3ca5490844034600fc18ef83'
  says: "guardian 1's owner is a Safe"
  for: [justification, notes]
- id: threshold-1
  call: '0x2e6e175f57d7a18b3ca5490844034600fc18ef83'
  fn: getThreshold()(uint256)
  is: 3
  says: "guardian 1's owner acts on three signatures"
  for: [justification, notes]
- id: owners-1
  call: '0x2e6e175f57d7a18b3ca5490844034600fc18ef83'
  fn: getOwners()(address[])
  is:
  - '0x53b5fdefa6f1c91ebddec7eaa86250a3c27de2de'
  - '0x98255c8d4bd6d964e58e7ba91457ff2947306345'
  - '0x0465e73013b8cbc6a32de822e54085adc75f229b'
  - '0x3528a7b761a1eac8bb95c371cc05260e465f2347'
  - '0x772cafee40370f35a7edd0c4a983d86368bbf26f'
  says: "the five owners of guardian 1's owner Safe; three of them make it act"
  for: [justification, notes]
- id: owner-2
  call: '0xe387ba1d5c9f6306ece9ac949c7fb6233dd5411e'
  fn: owner()(address)
  is: '0x1e8518cd5835b6775f902e1451a3dd7b02eb3e8a'
  says: "guardian 2's owner is a Safe"
  for: [justification, notes]
- id: threshold-2
  call: '0x1e8518cd5835b6775f902e1451a3dd7b02eb3e8a'
  fn: getThreshold()(uint256)
  is: 2
  says: "guardian 2's owner acts on two signatures"
  for: [justification, notes]
- id: owners-2
  call: '0x1e8518cd5835b6775f902e1451a3dd7b02eb3e8a'
  fn: getOwners()(address[])
  is:
  - '0xa151030d708290627323d210c8b75f80bd1a0294'
  - '0x8a955ed24fcb3cf71d8a5bc828b7dcfdb2c17101'
  - '0xf37fef00fe67956e9870114815c42f0cc18373ce'
  says: "the three owners of guardian 2's owner Safe; two of them make it act"
  for: [justification, notes]
- id: owner-3
  call: '0x35506190ca6df385aa6bc4a970646dd4f49426c1'
  fn: owner()(address)
  is: '0x3d49967d09637b83e465cc32b1c5d968e3d34ea8'
  says: "guardian 3's owner is a Safe"
  for: [justification, notes]
- id: threshold-3
  call: '0x3d49967d09637b83e465cc32b1c5d968e3d34ea8'
  fn: getThreshold()(uint256)
  is: 4
  says: "guardian 3's owner acts on four signatures"
  for: [justification, notes]
- id: owners-3
  call: '0x3d49967d09637b83e465cc32b1c5d968e3d34ea8'
  fn: getOwners()(address[])
  is:
  - '0x002aefb86de2b5e6dcb550427b34477c123caf5f'
  - '0xcd30a82df4af62cba169ffec9d3db5548498f863'
  - '0x71d7b8cd02933dac753bdc731cd37d8f3729a464'
  - '0x79513be47aad6219a84a1721ccc16c83c6f6c68d'
  - '0xd5d4fd7125ecf7ea65dc9518920f4a766375f206'
  - '0x252a04efaf8ed4e21d5aa97f2e1a6ff0e44d847a'
  - '0x67a7c8f347327c3d33f47e8cf2772431ffc798ed'
  says: "the seven owners of guardian 3's owner Safe; four of them make it act"
  for: [justification, notes]
- id: owner-4
  call: '0xdc1579636686c082fc3b00b9eb25259a110d0c44'
  fn: owner()(address)
  is: '0xfcbc1bb96b3f521fe7bfd1e2e309ec032f078fde'
  says: "guardian 4's owner is a Safe"
  for: [justification, notes]
- id: threshold-4
  call: '0xfcbc1bb96b3f521fe7bfd1e2e309ec032f078fde'
  fn: getThreshold()(uint256)
  is: 3
  says: "guardian 4's owner acts on three signatures"
  for: [justification, notes]
- id: owners-4
  call: '0xfcbc1bb96b3f521fe7bfd1e2e309ec032f078fde'
  fn: getOwners()(address[])
  is:
  - '0x3432e9a06429bf1d91b25dc266a5f708cc0e001f'
  - '0xd927559a227cf3f05d574f94a1604af5e3317d81'
  - '0xa20793e9d2497ab69fe3a52ff91dd12169027ca1'
  - '0x438ce5730acdbb58b3c712834142ed1ec8d0ff5a'
  - '0x2ad278a25d2448847c1625686652168d5226c32d'
  - '0xbe8b485d4029253375b11deaaf506eea781bb192'
  - '0x986a5b8fafee18aa5ca87bfff54c681e3864965f'
  says: "the seven owners of guardian 4's owner Safe; three of them make it act"
  for: [justification, notes]
- id: owner-5
  call: '0x031e597bcf680f1f2293b119b4b2b14096b15497'
  fn: owner()(address)
  is: '0xab61339cb8a5bbed2deac4d2c6e71b912919abdb'
  says: "guardian 5's owner is a Safe"
  for: [justification, notes]
- id: threshold-5
  call: '0xab61339cb8a5bbed2deac4d2c6e71b912919abdb'
  fn: getThreshold()(uint256)
  is: 2
  says: "guardian 5's owner acts on two signatures"
  for: [justification, notes]
- id: owners-5
  call: '0xab61339cb8a5bbed2deac4d2c6e71b912919abdb'
  fn: getOwners()(address[])
  is:
  - '0x049ccc3b56003924b95f7712047c7a22f5631d4e'
  - '0x42ffd5eaf927b1a8359fe40ea3d5177571b8289d'
  - '0x1325557a4bc98a202dc5adf16259a6889622fca6'
  says: "the three owners of guardian 5's owner Safe; two of them make it act"
  for: [justification, notes]
- id: owner-6
  call: '0x6a22d74a816662078f2371a7138e7614874cd61d'
  fn: owner()(address)
  is: '0xce0f8f5019856d79840f9463b5d05c44c7d9b791'
  says: "guardian 6's owner is a Safe"
  for: [justification, notes]
- id: threshold-6
  call: '0xce0f8f5019856d79840f9463b5d05c44c7d9b791'
  fn: getThreshold()(uint256)
  is: 2
  says: "guardian 6's owner acts on two signatures"
  for: [justification, notes]
- id: owners-6
  call: '0xce0f8f5019856d79840f9463b5d05c44c7d9b791'
  fn: getOwners()(address[])
  is:
  - '0xe1fd412dd847584966414b1e7049804f591d2011'
  - '0x16c8c02296360840d8fa7cff8af41b3caf53eb9b'
  - '0x59240a189fb2ca864ec1342c9772d7c97f0d6fd2'
  - '0x4ed000df0cf3376dcdb4c822d5062ee93af44568'
  says: "the four owners of guardian 6's owner Safe; two of them make it act"
  for: [justification, notes]
- id: cooldown-2
  call: '0xe387ba1d5c9f6306ece9ac949c7fb6233dd5411e'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate of guardian 2 counts after two days"
  for: [notes]
- id: cooldown-3
  call: '0x35506190ca6df385aa6bc4a970646dd4f49426c1'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate of guardian 3 counts after two days"
  for: [notes]
- id: cooldown-4
  call: '0xdc1579636686c082fc3b00b9eb25259a110d0c44'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate of guardian 4 counts after two days"
  for: [notes]
- id: cooldown-5
  call: '0x031e597bcf680f1f2293b119b4b2b14096b15497'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate of guardian 5 counts after two days"
  for: [notes]
- id: cooldown-6
  call: '0x6a22d74a816662078f2371a7138e7614874cd61d'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate of guardian 6 counts after two days"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,737,860: four of six guardian signatures, 256 ETH free, every guard read, and the fix rests on three guardian owners or the module owner."
  claims: "99cf6b36032896d7eb81c43a60f52db34813b54d2b0528cc7efbfbae0953425a"
related: []
---

## What happens

This contract lets Lido stake its users' ETH once four of six guardians sign that no validator key was registered by somebody else first. An attacker who forges four signs it falsely. He registers a listed key with his own address, and Lido's 32 ETH for it go to him.

## Evidence

- [The module](https://etherscan.io/address/0x39bb5d491e98a44d1bfe8047a737a81e296a63e0#code) takes four guardians' signatures. Each guardian is a contract that accepts its delegate's ECDSA signature.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-lido-output.txt), a stranger's one call with four such signatures staked 32 of Lido's 256 free ETH on the attacker's key.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

depositBufferedEther (line 460) compares the deposit root (line 470), counts the signatures (line 477) and checks each (line 530), then has the staking router deposit for the next keys in line. The attacker needs a second secret, the BLS key of a validator key in line; a quantum computer gets it from the public key, which operators list on chain. He deposits 1 ETH on that key with his own withdrawal address and calls the module in the same block, so honest guardians can't step in between.

Rating: MEDIUM. Two fixes need no new contract here. Each guardian's owner, a Safe, can nominate a contract with a post-quantum check as its delegate (two days' wait); three owners leave too few forgeable keys. Or the module's owner, Lido's Agent, can add and remove guardians.

### Checks

- What one attack can take is bounded: the run's module 3 takes at most 30 keys a call (the others 30 to 150), then a wait of 25 blocks or more in every module (75 in module 4), in which any one guardian can pause deposits. On nine blocks from 25,300,000 to the card's block, 0 to 256 ETH was free.
- At the block deposits are not paused, module 3 is active and its last deposit was at block 26,736,964. The call must name the current deposit root, the module's current nonce and a recent block's hash, and pass the module's block distance.
- `value.usd` is the ETH free at the block. All of Lido's new stake passes this check.
- In the run, four delegates and the next key in line of module 3 are swapped for test keys. The beacon chain's part ran with the consensus spec's code. A key the attacker lists himself as an operator wasn't run.
- eth_getCode at block 26,737,860: 8,343 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,737,860: no answer
- Sourcify for 0x39bb5d491e98a44d1bfe8047a737a81e296a63e0: verified, name DepositSecurityModule
- value at block 26,737,860: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26737860.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
- 2027-01-01: #7098: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
