---
id: stakemanagerproxy-e887512a-signer-quorum
format: 2
title: "Copy of Polygon's stake manager trusts validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pass a false checkpoint; its 3-of-5 Safe owner can upgrade the proxy."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b"
  name: "StakeManagerProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b#code
  proxy_of: "0xdb28719f7f938507dbfe4f0eae55668903d34a15"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4fb08a8288f39d4fece57e881ab0740202d26b9b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the staking contract behind the proxy to check post-quantum validator signatures."
evidence_level: source
checks:
- id: submit
  source: '0xbacb0a2bc96ba44c23dcc91a39d2f8fd61ca5620'
  file: contracts/root/RootChain.sol
  lines:
  - 36
  - 64
  has: stakeManager.checkSignatures(
  says: the root chain passes each checkpoint and its signatures to checkSignatures
  for:
  - what
  - evidence-2
  - notes
- id: chainid
  source: '0xbacb0a2bc96ba44c23dcc91a39d2f8fd61ca5620'
  file: contracts/root/RootChain.sol
  line: 40
  has: require(CHAINID == _parameterData._borChainID, "Invalid bor chain id");
  says: a checkpoint must name this deployment's chain id 199
  for:
  - notes
- id: recover
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 623
  has: address signer = ECVerify.ecrecovery(voteHash, sigs[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
- id: sum
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 643
  has: signedStakePower = signedStakePower.add(validators[validatorId].delegatedAmount).add(amount);
  says: the stake of each signer is added
  for:
  - what
  - evidence-1
- id: active
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 640
  has: if (_isValidator(status, amount, unstakeCtx.deactivationEpoch, _currentEpoch)) {
  says: only an active validator with stake counts
  for:
  - what
  - notes
- id: majority
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 1002
  has: require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");
  says: two thirds of the total stake plus one is needed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: caller
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 606
  has: ) external onlyRootChain returns (uint256) {
  says: only the root chain contract can call it
  for:
  - evidence-2
  - notes
- id: root
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: rootChain()(address)
  is: '0x98dfb360cbc65045a8415fa2514f549cd3000f02'
  says: the root chain contract it obeys
  for:
  - what
  - evidence-2
- id: impl
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: implementation()(address)
  is: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  says: the code the proxy runs
  for:
  - proxy_of
  - notes
- id: owner
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: owner()(address)
  is: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  says: the proxy owner, a contract
  for:
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: safe-threshold
  call: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs three signatures
  for:
  - justification
  - action
  - evidence-3
  - admin
  - upgradeable
  - notes
- id: safe-owners
  call: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  fn: getOwners()(address[])
  is:
  - '0x065989e2e03c05e79e4960404175d6952b77fecd'
  - '0x1a10886d6bad99b641e7cacc74eee10e761c7527'
  - '0xc48ef9422c8d0307116ad5bb76210a830024cb40'
  - '0xbae770e0499c4f285f079bccd348b8658345d733'
  - '0x223f5c609662e1e9b87d16696662c356ebcac9b0'
  says: the Safe has five owners
  for:
  - justification
  - action
  - notes
- id: upgrade-src
  source: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  file: contracts/common/misc/UpgradableProxy.sol
  line: 67
  has: function updateImplementation(address _newProxyTo) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: upd-ok
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x025b22bc000000000000000000000000db28719f7f938507dbfe4f0eae55668903d34a15'
  from: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  is: 0x
  says: the Safe can replace the implementation
  for:
  - upgradeable
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: upd-no
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x025b22bc000000000000000000000000db28719f7f938507dbfe4f0eae55668903d34a15'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: NOT_OWNER
  says: another sender cannot replace the implementation
  for:
  - upgradeable
  - notes
- id: isowner-src
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  lines:
  - 110
  - 117
  has: bytes32 position = keccak256("matic.network.proxy.owner");
  says: isOwner reads the proxy owner slot, so onlyOwner functions follow the proxy owner
  for:
  - notes
- id: ins-ok
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x2cf44a4300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  is: 0x
  says: the Safe can replace the signers list
  for:
  - justification
  - action
  - notes
- id: ins-no
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x2cf44a4300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: another sender cannot replace the signers list
  for:
  - notes
- id: chg-ok
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0xe8afa8e8000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  is: 0x
  says: the Safe can change the root chain pointer
  for:
  - notes
- id: chg-no
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0xe8afa8e8000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: another sender cannot change the root chain pointer
  for:
  - notes
- id: updsigner
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  lines:
  - 581
  - 597
  has: //        validators[validatorId].signer = signer;
  says: updateSigner's body is commented out, so a staker cannot change its signer
  for:
  - notes
- id: signerupdate
  source: '0xdb28719f7f938507dbfe4f0eae55668903d34a15'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 862
  has: require(_verifyConsensus(keccak256(abi.encodePacked(bytes(hex"01"), data)), siglist), "2/3+1 Power required");
  says: signerUpdate needs the current signers' two thirds plus one
  for:
  - notes
- id: state
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: validatorState()(uint256,uint256)
  is:
  - 12000000000000000000
  - 12
  says: twelve validators stake 12 tokens in total at the block
  for:
  - what
  - notes
- id: epoch
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: epoch()(uint256)
  is: 90806
  says: the epoch at the block
  for:
  - notes
- id: token
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: token()(address)
  is: '0xcbb9edf6775e39748ea6483a7fa6a385cd7e9a4e'
  says: the staking token
  for:
  - notes
- id: tokenbal
  call: '0xcbb9edf6775e39748ea6483a7fa6a385cd7e9a4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  is: 0
  says: the staking contract holds no tokens at the block
  for:
  - what
  - notes
- id: wm
  call: '0x4c99846fcafd7bede2827788f05796ed4bc11da4'
  fn: getWithdrawManagerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no withdraw manager is set in the registry at the block
  for:
  - notes
- id: header
  call: '0x98dfb360cbc65045a8415fa2514f549cd3000f02'
  fn: headerBlocks(uint256)(bytes32,uint256,uint256,uint256,address)
  args:
  - 451810000
  is:
  - '0x82408012302217e6232e51b7b204f9723d0f0d91adb30ef6b3839626f75bb9b9'
  - 77011712
  - 77018879
  - 1798108235
  - '0xe30b915cb8cb40d8773289fc49e352975967dc87'
  says: the last checkpoint was recorded at timestamp 1798108235
  for:
  - notes
- id: gov
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  fn: governance()(address)
  is: '0x9a15f3a682d086c515be4037bda3b0676203a8ef'
  says: the governance contract it obeys
  for:
  - notes
- id: drain
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0xb184be81000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a15f3a682d086c515be4037bda3b0676203a8ef'
  is: 0x
  says: the governance contract can call the staking contract's governance-only functions
  for:
  - notes
- id: test-check
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x0f9fdb37000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000162b7c399daebfefd2fce35167b56d70334a3130606076fa3a2b2e361d5af7fcda1840f3cebfb921b627cf9ed15b427073065a2922297f58c53c3dceb6c8266c439ca00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000093eaefad62785906744ef92e6b291e92a8c2d698bebec877a1c0e6b4629a6819930e280fb711dfe827a8a87934b73d8238245f97d2ab437b873762b52273fee5e000000000000000000000000000000000000000000000000000000000000001bc492ba87c0e68818d27d6cc3b5375901138c450451c751833c9847c2d1ae228c67bb4b619c3aa6f40af98c3691e0ab5e16f62fa7c5f3ac9aeb64c829cea1af56000000000000000000000000000000000000000000000000000000000000001c858c533b5cb6d9817b8be0a23d4e6dd8c15cf458de7002b384568c81d335f074397e1eb4c9a7c9352a5d86d334268292acf740d318d2842428f4a47d186d8944000000000000000000000000000000000000000000000000000000000000001be3b64681f7ccacb6de5e96dee6375ddcb4512aa2171c37c88b8472f26e56a22e18da25d457fa1ff66462ccc284a9fca10b1021c9836802f50ecc9061ddfdaf65000000000000000000000000000000000000000000000000000000000000001b2e61ef3620e7225ab78a0930a8f137fbce3303ab641ffcd8e0c708867a975ff71a545783351fde12142ef5e6d5d75ca7ea48d69b51f75a24e970bda1ff3fd0a5000000000000000000000000000000000000000000000000000000000000001b102d929f18b1bad2eb565be2d502268e1cb188a34548edb6358a0f9f355340a128452f83038a0832c0124660a79d8faf8a434139797cdd35125731c3c31c9caf000000000000000000000000000000000000000000000000000000000000001b52c023b3a1fcad71b7106d954aa3a6636f6da09cbc40fcc1d3a6a1b0838f0a3044ef59739b5c10df3a47612472264626615ce67fc05920085a8abd99102d3f03000000000000000000000000000000000000000000000000000000000000001c81289c4f5a6a6cb2f38b1f344f641411d398e9d1cdedb64b8060bc8afab1e33415ef496fec48b016f836a132dd43c85b990d9ada7e19a86d77948bfb3c79a41f000000000000000000000000000000000000000000000000000000000000001c4fae1b3634e948846bdaa92fc5c596830da0a7f50e870a9b7453a7fea5b8804201ec920a93bf457323edf4d1d1959c1a06980a460cd07fff16f2b31fe0d36caa000000000000000000000000000000000000000000000000000000000000001c'
  from: '0x98dfb360cbc65045a8415fa2514f549cd3000f02'
  override: &id001
    '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b':
      stateDiff:
        '0xb81d6273e4dbe92091e4cfdd4b0f7c361ad392c7db255f530d8c8d55f18e9752': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xfa646a71521fd95884eb2ca92c3907d3161f3da8d9fd0b6bba05a164c1abffd2': '0x0000000000000000000000000000000000000000000000000000000000000002'
        '0x539f7350a6b3afb684262e989cbbd0c3e8f06bea0f8b779430eddcc7ddcf3bfd': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0xd3d59b74a448a13519db651153940b49b0815328da1e654e088ec01a244cb146': '0x0000000000000000000000000000000000000000000000000000000000000004'
        '0x7739f032d2ec2266bb7ebe81d652c887038e8485ba9f8fffaa229b70b6a75981': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x7427c4d96f1bb949118f237308e953daede18cbb123420a699743b0279411ad9': '0x0000000000000000000000000000000000000000000000000000000000000006'
        '0x0b93f3664b3b9d43dc9c0d99ee7a8e91dd31f2e2d93559c12f5d6a5c19274bef': '0x0000000000000000000000000000000000000000000000000000000000000007'
        '0x99326970fa994ac88dd8c603f4d72ebddaafdbe4c0f71e594b4d9d09937e5541': '0x0000000000000000000000000000000000000000000000000000000000000009'
        '0x6b6b49821a1b5e780a27ecde4e4b85388585015715e7f25e8d794dd6cc7fcbb8': '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000000000000000000000000000290a2de3fa297900'
  says: with nine test keys in the signer slots (stateDiff), checkSignatures passes and returns the reward
  for:
  - what
  - evidence-1
  - notes
- id: test-check-none
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x0f9fdb37000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000162b7c399daebfefd2fce35167b56d70334a3130606076fa3a2b2e361d5af7fcda1840f3cebfb921b627cf9ed15b427073065a2922297f58c53c3dceb6c8266c439ca00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000093eaefad62785906744ef92e6b291e92a8c2d698bebec877a1c0e6b4629a6819930e280fb711dfe827a8a87934b73d8238245f97d2ab437b873762b52273fee5e000000000000000000000000000000000000000000000000000000000000001bc492ba87c0e68818d27d6cc3b5375901138c450451c751833c9847c2d1ae228c67bb4b619c3aa6f40af98c3691e0ab5e16f62fa7c5f3ac9aeb64c829cea1af56000000000000000000000000000000000000000000000000000000000000001c858c533b5cb6d9817b8be0a23d4e6dd8c15cf458de7002b384568c81d335f074397e1eb4c9a7c9352a5d86d334268292acf740d318d2842428f4a47d186d8944000000000000000000000000000000000000000000000000000000000000001be3b64681f7ccacb6de5e96dee6375ddcb4512aa2171c37c88b8472f26e56a22e18da25d457fa1ff66462ccc284a9fca10b1021c9836802f50ecc9061ddfdaf65000000000000000000000000000000000000000000000000000000000000001b2e61ef3620e7225ab78a0930a8f137fbce3303ab641ffcd8e0c708867a975ff71a545783351fde12142ef5e6d5d75ca7ea48d69b51f75a24e970bda1ff3fd0a5000000000000000000000000000000000000000000000000000000000000001b102d929f18b1bad2eb565be2d502268e1cb188a34548edb6358a0f9f355340a128452f83038a0832c0124660a79d8faf8a434139797cdd35125731c3c31c9caf000000000000000000000000000000000000000000000000000000000000001b52c023b3a1fcad71b7106d954aa3a6636f6da09cbc40fcc1d3a6a1b0838f0a3044ef59739b5c10df3a47612472264626615ce67fc05920085a8abd99102d3f03000000000000000000000000000000000000000000000000000000000000001c81289c4f5a6a6cb2f38b1f344f641411d398e9d1cdedb64b8060bc8afab1e33415ef496fec48b016f836a132dd43c85b990d9ada7e19a86d77948bfb3c79a41f000000000000000000000000000000000000000000000000000000000000001c4fae1b3634e948846bdaa92fc5c596830da0a7f50e870a9b7453a7fea5b8804201ec920a93bf457323edf4d1d1959c1a06980a460cd07fff16f2b31fe0d36caa000000000000000000000000000000000000000000000000000000000000001c'
  from: '0x98dfb360cbc65045a8415fa2514f549cd3000f02'
  reverts_with: 2/3+1 non-majority!
  says: without the test keys the signatures count for no stake
  for:
  - what
  - evidence-1
  - notes
- id: test-check-eight
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x0f9fdb37000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000162b7c399daebfefd2fce35167b56d70334a3130606076fa3a2b2e361d5af7fcda1840f3cebfb921b627cf9ed15b427073065a2922297f58c53c3dceb6c8266c439ca00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000083eaefad62785906744ef92e6b291e92a8c2d698bebec877a1c0e6b4629a6819930e280fb711dfe827a8a87934b73d8238245f97d2ab437b873762b52273fee5e000000000000000000000000000000000000000000000000000000000000001bc492ba87c0e68818d27d6cc3b5375901138c450451c751833c9847c2d1ae228c67bb4b619c3aa6f40af98c3691e0ab5e16f62fa7c5f3ac9aeb64c829cea1af56000000000000000000000000000000000000000000000000000000000000001c858c533b5cb6d9817b8be0a23d4e6dd8c15cf458de7002b384568c81d335f074397e1eb4c9a7c9352a5d86d334268292acf740d318d2842428f4a47d186d8944000000000000000000000000000000000000000000000000000000000000001be3b64681f7ccacb6de5e96dee6375ddcb4512aa2171c37c88b8472f26e56a22e18da25d457fa1ff66462ccc284a9fca10b1021c9836802f50ecc9061ddfdaf65000000000000000000000000000000000000000000000000000000000000001b2e61ef3620e7225ab78a0930a8f137fbce3303ab641ffcd8e0c708867a975ff71a545783351fde12142ef5e6d5d75ca7ea48d69b51f75a24e970bda1ff3fd0a5000000000000000000000000000000000000000000000000000000000000001b102d929f18b1bad2eb565be2d502268e1cb188a34548edb6358a0f9f355340a128452f83038a0832c0124660a79d8faf8a434139797cdd35125731c3c31c9caf000000000000000000000000000000000000000000000000000000000000001b52c023b3a1fcad71b7106d954aa3a6636f6da09cbc40fcc1d3a6a1b0838f0a3044ef59739b5c10df3a47612472264626615ce67fc05920085a8abd99102d3f03000000000000000000000000000000000000000000000000000000000000001c81289c4f5a6a6cb2f38b1f344f641411d398e9d1cdedb64b8060bc8afab1e33415ef496fec48b016f836a132dd43c85b990d9ada7e19a86d77948bfb3c79a41f000000000000000000000000000000000000000000000000000000000000001c'
  from: '0x98dfb360cbc65045a8415fa2514f549cd3000f02'
  override: *id001
  reverts_with: 2/3+1 non-majority!
  says: eight of twelve validators are short of two thirds plus one
  for:
  - what
  - justification
  - notes
- id: test-check-other
  call: '0xe887512ab8bc60bcc9224e1c3b5be68e26048b8b'
  data: '0x0f9fdb37000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000162b7c399daebfefd2fce35167b56d70334a3130606076fa3a2b2e361d5af7fcda1840f3cebfb921b627cf9ed15b427073065a2922297f58c53c3dceb6c8266c439ca00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000093eaefad62785906744ef92e6b291e92a8c2d698bebec877a1c0e6b4629a6819930e280fb711dfe827a8a87934b73d8238245f97d2ab437b873762b52273fee5e000000000000000000000000000000000000000000000000000000000000001bc492ba87c0e68818d27d6cc3b5375901138c450451c751833c9847c2d1ae228c67bb4b619c3aa6f40af98c3691e0ab5e16f62fa7c5f3ac9aeb64c829cea1af56000000000000000000000000000000000000000000000000000000000000001c858c533b5cb6d9817b8be0a23d4e6dd8c15cf458de7002b384568c81d335f074397e1eb4c9a7c9352a5d86d334268292acf740d318d2842428f4a47d186d8944000000000000000000000000000000000000000000000000000000000000001be3b64681f7ccacb6de5e96dee6375ddcb4512aa2171c37c88b8472f26e56a22e18da25d457fa1ff66462ccc284a9fca10b1021c9836802f50ecc9061ddfdaf65000000000000000000000000000000000000000000000000000000000000001b2e61ef3620e7225ab78a0930a8f137fbce3303ab641ffcd8e0c708867a975ff71a545783351fde12142ef5e6d5d75ca7ea48d69b51f75a24e970bda1ff3fd0a5000000000000000000000000000000000000000000000000000000000000001b102d929f18b1bad2eb565be2d502268e1cb188a34548edb6358a0f9f355340a128452f83038a0832c0124660a79d8faf8a434139797cdd35125731c3c31c9caf000000000000000000000000000000000000000000000000000000000000001b52c023b3a1fcad71b7106d954aa3a6636f6da09cbc40fcc1d3a6a1b0838f0a3044ef59739b5c10df3a47612472264626615ce67fc05920085a8abd99102d3f03000000000000000000000000000000000000000000000000000000000000001c81289c4f5a6a6cb2f38b1f344f641411d398e9d1cdedb64b8060bc8afab1e33415ef496fec48b016f836a132dd43c85b990d9ada7e19a86d77948bfb3c79a41f000000000000000000000000000000000000000000000000000000000000001c4fae1b3634e948846bdaa92fc5c596830da0a7f50e870a9b7453a7fea5b8804201ec920a93bf457323edf4d1d1959c1a06980a460cd07fff16f2b31fe0d36caa000000000000000000000000000000000000000000000000000000000000001c'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: *id001
  reverts: true
  says: a sender other than the root chain is refused
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tools/verify_card.py, another model, from --prepare: all checks pass; Safe 3-of-5 owns the proxy and can upgrade; 9 test keys in signer slots pass checkSignatures; MEDIUM kept"
  claims: "0b5d8089432878c3329c138944d7e12cf0c787d4d97e9898ba753815d7daa830"
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tools/verify_card.py, another model, from --prepare: all checks pass; Safe 3-of-5 owns the proxy and can upgrade; 9 test keys in signer slots pass checkSignatures; MEDIUM kept"
  claims: "ea262f46cc95e2090d2792e769efe44e2bbdf83e2d814d4cb0f64aa54ff5d04c"
related: []
---

## What happens

This is a copy of Polygon's staking contract, set up for another network. It checks the validators' ECDSA signatures on each checkpoint of that network. A quantum attacker who derives keys with two thirds of the stake can pass a false checkpoint.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xdb28719f7f938507dbfe4f0eae55668903d34a15#code) recovers each signature with ECDSA and adds up the stake of the validators that signed.
- The [root chain contract](https://etherscan.io/address/0x98dfb360cbc65045a8415fa2514f549cd3000f02) that takes checkpoints is the only caller.
- Its [owner](https://etherscan.io/address/0x4fb08a8288f39d4fece57e881ab0740202d26b9b), a 3-of-5 Safe, can replace the proxy's code.

## Reviewer notes

### Mechanism

RootChain.submitCheckpoint (RootChain.sol, lines 36 to 64) builds a header block and calls checkSignatures (StakeManager.sol, lines 599 to 665) with the vote hash keccak256(0x01 || data), the epoch, state root, proposer and signatures. checkSignatures (onlyRootChain, line 606) recovers each signer with ECDSA (line 623), maps it through signerToValidator, requires an active validator with stake whose deactivation epoch has not passed (line 640), counts each signer once in ascending address order, and requires signedStakePower >= 2/3 of validatorState.amount + 1 (line 1002). It records accountStateRoot, distributes rewards and advances the epoch. At the block: 12 active validators of 1e18 tokens each, total stake 12e18, so 9 signatures pass. The 3-of-5 Safe 0x4fb08a82… owns the proxy and can call updateImplementation (UpgradableProxy.sol, line 67) and, through the isOwner override (line 110), insertSigners, changeRootChain and migrateValidatorsData; a call from the Safe passes and from another sender fails. updateSigner, a staker's own setter, has its body commented out (lines 581 to 597); signerUpdate needs 2/3+1 of the current signers (line 862). The governance contract 0x9a15f3a6…, owned by the same Safe, calls the governance-only functions. The staking contract holds no ETH or tokens at the block and the registry has no withdraw manager set. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the proxy owner, a 3-of-5 Safe.

### Checks

- eth_getCode at block 26,700,000: 1,914 bytes; implementation() 0xdb28719f7f938507dbfe4f0eae55668903d34a15
- owner() 0x4fb08a8288f39d4fece57e881ab0740202d26b9b, a Safe with 5 owners and threshold 3
- Sourcify: proxy verified as StakeManagerProxy; implementation as StakeManager
- value $0; staking token balance 0; validatorState 12 tokens staked by 12 validators; epoch 90806
- last checkpoint 451,810,000 covers child blocks 77,011,712 to 77,018,879, recorded at timestamp 1,798,108,235, about an hour before the block
- signed path: with nine test keys in the signer slots (stateDiff), checkSignatures called by the root chain returns the reward; with no test keys or eight signatures it reverts "2/3+1 non-majority!"; from another sender it reverts
- owner paths: updateImplementation, insertSigners and changeRootChain from the Safe pass; from another sender they revert (NOT_OWNER for updateImplementation)
- Ruled out: a staker's updateSigner (commented out); signerUpdate needs 2/3+1 of current signers; governance only reaches governance-only functions; no withdraw manager is set
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; added the proxy implementation, the Safe owner and its upgrade path, the guard reads, the checkpoint and holdings reads, and test-key signature checks.
