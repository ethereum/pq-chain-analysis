---
id: reward-e8e7d0ae-rotate-signer-before-migrating
format: 2
title: SomniLife reward claims stop if their signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the live owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  name: Reward
  code: verified
  code_url: https://etherscan.io/address/0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e#code
  copies: 2
  family: 198008d2f6b1a51c6c7cad67ff338c92
  upgradeable: 'no'
  admin: '0x74e9450649b31f51e4b9cee29e6c9ec6293baed8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an activity's signer with setRewardSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  file: contracts/Reward.sol
  line: 46
  has: ECDSA.recover(digest, v, r, s) == rewardSigner[activityID]
  says: claim recovers the signature with ECDSA and compares it with the activity's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  file: contracts/Reward.sol
  line: 50
  has: IERC20(tokenAddress).safeTransferFrom(rewardProvider[activityID], _msgSender(), amount);
  says: a valid claim pulls tokens from the activity's provider to the caller
  for:
  - what
- id: rotate
  source: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  file: contracts/Reward.sol
  lines:
  - 64
  - 68
  has: function setRewardSigner(uint8 activityID, address signer) public onlyOwner {
  says: the owner replaces an activity's signer with setRewardSigner
  for:
  - action
  - evidence-2
  - justification
- id: setup
  source: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  file: contracts/Reward.sol
  lines:
  - 70
  - 78
  has: _setRewardSigner(activityID, signer);
  says: the owner configures a new activity's provider and signer with setReward
  for:
  - what
- id: owner
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: owner()(address)
  is: '0x74e9450649b31f51e4b9cee29e6c9ec6293baed8'
  says: the owner who can set and replace signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x74e9450649b31f51e4b9cee29e6c9ec6293baed8'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x74e9450649b31f51e4b9cee29e6c9ec6293baed8'
  min: 4
  says: the owner has sent transactions, so its key is in use
  for:
  - justification
  - what
- id: token
  storage: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  slot: '0x2'
  is: '0x00000000000000000000000063eb04108c83b967fabc9dab9852f5836db95cf5'
  says: the reward token address kept in storage
  for:
  - what
- id: tokname
  call: '0x63eb04108c83b967fabc9dab9852f5836db95cf5'
  fn: name()(string)
  is: SomniLife
  says: the reward token is named SomniLife
  for:
  - what
- id: tokbal
  call: '0x63eb04108c83b967fabc9dab9852f5836db95cf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  is: 0
  says: the contract holds none of the reward token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: signer0
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: activity 0 has no signer set
  for:
  - what
- id: signer1
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: activity 1 has no signer set
  for:
  - what
- id: signer2
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: activity 2 has no signer set
  for:
  - what
- id: signer3
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: activity 3 has no signer set
  for:
  - what
- id: signer4
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: activity 4 has no signer set
  for:
  - what
- id: signer5
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 5
  is: '0x0000000000000000000000000000000000000000'
  says: activity 5 has no signer set
  for:
  - what
- id: signer6
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: activity 6 has no signer set
  for:
  - what
- id: signer7
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: activity 7 has no signer set
  for:
  - what
- id: signer8
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 8
  is: '0x0000000000000000000000000000000000000000'
  says: activity 8 has no signer set
  for:
  - what
- id: signer9
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 9
  is: '0x0000000000000000000000000000000000000000'
  says: activity 9 has no signer set
  for:
  - what
- id: signer10
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 10
  is: '0x0000000000000000000000000000000000000000'
  says: activity 10 has no signer set
  for:
  - what
- id: signer11
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 11
  is: '0x0000000000000000000000000000000000000000'
  says: activity 11 has no signer set
  for:
  - what
- id: signer12
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 12
  is: '0x0000000000000000000000000000000000000000'
  says: activity 12 has no signer set
  for:
  - what
- id: signer13
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 13
  is: '0x0000000000000000000000000000000000000000'
  says: activity 13 has no signer set
  for:
  - what
- id: signer14
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 14
  is: '0x0000000000000000000000000000000000000000'
  says: activity 14 has no signer set
  for:
  - what
- id: signer15
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 15
  is: '0x0000000000000000000000000000000000000000'
  says: activity 15 has no signer set
  for:
  - what
- id: signer16
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 16
  is: '0x0000000000000000000000000000000000000000'
  says: activity 16 has no signer set
  for:
  - what
- id: signer17
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 17
  is: '0x0000000000000000000000000000000000000000'
  says: activity 17 has no signer set
  for:
  - what
- id: signer18
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 18
  is: '0x0000000000000000000000000000000000000000'
  says: activity 18 has no signer set
  for:
  - what
- id: signer19
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 19
  is: '0x0000000000000000000000000000000000000000'
  says: activity 19 has no signer set
  for:
  - what
- id: signer20
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 20
  is: '0x0000000000000000000000000000000000000000'
  says: activity 20 has no signer set
  for:
  - what
- id: signer21
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 21
  is: '0x0000000000000000000000000000000000000000'
  says: activity 21 has no signer set
  for:
  - what
- id: signer22
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 22
  is: '0x0000000000000000000000000000000000000000'
  says: activity 22 has no signer set
  for:
  - what
- id: signer23
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 23
  is: '0x0000000000000000000000000000000000000000'
  says: activity 23 has no signer set
  for:
  - what
- id: signer24
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 24
  is: '0x0000000000000000000000000000000000000000'
  says: activity 24 has no signer set
  for:
  - what
- id: signer25
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 25
  is: '0x0000000000000000000000000000000000000000'
  says: activity 25 has no signer set
  for:
  - what
- id: signer26
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 26
  is: '0x0000000000000000000000000000000000000000'
  says: activity 26 has no signer set
  for:
  - what
- id: signer27
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 27
  is: '0x0000000000000000000000000000000000000000'
  says: activity 27 has no signer set
  for:
  - what
- id: signer28
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 28
  is: '0x0000000000000000000000000000000000000000'
  says: activity 28 has no signer set
  for:
  - what
- id: signer29
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 29
  is: '0x0000000000000000000000000000000000000000'
  says: activity 29 has no signer set
  for:
  - what
- id: signer30
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 30
  is: '0x0000000000000000000000000000000000000000'
  says: activity 30 has no signer set
  for:
  - what
- id: signer31
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 31
  is: '0x0000000000000000000000000000000000000000'
  says: activity 31 has no signer set
  for:
  - what
- id: signer32
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 32
  is: '0x0000000000000000000000000000000000000000'
  says: activity 32 has no signer set
  for:
  - what
- id: signer33
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 33
  is: '0x0000000000000000000000000000000000000000'
  says: activity 33 has no signer set
  for:
  - what
- id: signer34
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 34
  is: '0x0000000000000000000000000000000000000000'
  says: activity 34 has no signer set
  for:
  - what
- id: signer35
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 35
  is: '0x0000000000000000000000000000000000000000'
  says: activity 35 has no signer set
  for:
  - what
- id: signer36
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 36
  is: '0x0000000000000000000000000000000000000000'
  says: activity 36 has no signer set
  for:
  - what
- id: signer37
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 37
  is: '0x0000000000000000000000000000000000000000'
  says: activity 37 has no signer set
  for:
  - what
- id: signer38
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 38
  is: '0x0000000000000000000000000000000000000000'
  says: activity 38 has no signer set
  for:
  - what
- id: signer39
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 39
  is: '0x0000000000000000000000000000000000000000'
  says: activity 39 has no signer set
  for:
  - what
- id: signer40
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 40
  is: '0x0000000000000000000000000000000000000000'
  says: activity 40 has no signer set
  for:
  - what
- id: signer41
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 41
  is: '0x0000000000000000000000000000000000000000'
  says: activity 41 has no signer set
  for:
  - what
- id: signer42
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 42
  is: '0x0000000000000000000000000000000000000000'
  says: activity 42 has no signer set
  for:
  - what
- id: signer43
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 43
  is: '0x0000000000000000000000000000000000000000'
  says: activity 43 has no signer set
  for:
  - what
- id: signer44
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 44
  is: '0x0000000000000000000000000000000000000000'
  says: activity 44 has no signer set
  for:
  - what
- id: signer45
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 45
  is: '0x0000000000000000000000000000000000000000'
  says: activity 45 has no signer set
  for:
  - what
- id: signer46
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 46
  is: '0x0000000000000000000000000000000000000000'
  says: activity 46 has no signer set
  for:
  - what
- id: signer47
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 47
  is: '0x0000000000000000000000000000000000000000'
  says: activity 47 has no signer set
  for:
  - what
- id: signer48
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 48
  is: '0x0000000000000000000000000000000000000000'
  says: activity 48 has no signer set
  for:
  - what
- id: signer49
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 49
  is: '0x0000000000000000000000000000000000000000'
  says: activity 49 has no signer set
  for:
  - what
- id: signer50
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 50
  is: '0x0000000000000000000000000000000000000000'
  says: activity 50 has no signer set
  for:
  - what
- id: signer51
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 51
  is: '0x0000000000000000000000000000000000000000'
  says: activity 51 has no signer set
  for:
  - what
- id: signer52
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 52
  is: '0x0000000000000000000000000000000000000000'
  says: activity 52 has no signer set
  for:
  - what
- id: signer53
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 53
  is: '0x0000000000000000000000000000000000000000'
  says: activity 53 has no signer set
  for:
  - what
- id: signer54
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 54
  is: '0x0000000000000000000000000000000000000000'
  says: activity 54 has no signer set
  for:
  - what
- id: signer55
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 55
  is: '0x0000000000000000000000000000000000000000'
  says: activity 55 has no signer set
  for:
  - what
- id: signer56
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 56
  is: '0x0000000000000000000000000000000000000000'
  says: activity 56 has no signer set
  for:
  - what
- id: signer57
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 57
  is: '0x0000000000000000000000000000000000000000'
  says: activity 57 has no signer set
  for:
  - what
- id: signer58
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 58
  is: '0x0000000000000000000000000000000000000000'
  says: activity 58 has no signer set
  for:
  - what
- id: signer59
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 59
  is: '0x0000000000000000000000000000000000000000'
  says: activity 59 has no signer set
  for:
  - what
- id: signer60
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 60
  is: '0x0000000000000000000000000000000000000000'
  says: activity 60 has no signer set
  for:
  - what
- id: signer61
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 61
  is: '0x0000000000000000000000000000000000000000'
  says: activity 61 has no signer set
  for:
  - what
- id: signer62
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 62
  is: '0x0000000000000000000000000000000000000000'
  says: activity 62 has no signer set
  for:
  - what
- id: signer63
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 63
  is: '0x0000000000000000000000000000000000000000'
  says: activity 63 has no signer set
  for:
  - what
- id: signer64
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 64
  is: '0x0000000000000000000000000000000000000000'
  says: activity 64 has no signer set
  for:
  - what
- id: signer65
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 65
  is: '0x0000000000000000000000000000000000000000'
  says: activity 65 has no signer set
  for:
  - what
- id: signer66
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 66
  is: '0x0000000000000000000000000000000000000000'
  says: activity 66 has no signer set
  for:
  - what
- id: signer67
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 67
  is: '0x0000000000000000000000000000000000000000'
  says: activity 67 has no signer set
  for:
  - what
- id: signer68
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 68
  is: '0x0000000000000000000000000000000000000000'
  says: activity 68 has no signer set
  for:
  - what
- id: signer69
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 69
  is: '0x0000000000000000000000000000000000000000'
  says: activity 69 has no signer set
  for:
  - what
- id: signer70
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 70
  is: '0x0000000000000000000000000000000000000000'
  says: activity 70 has no signer set
  for:
  - what
- id: signer71
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 71
  is: '0x0000000000000000000000000000000000000000'
  says: activity 71 has no signer set
  for:
  - what
- id: signer72
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 72
  is: '0x0000000000000000000000000000000000000000'
  says: activity 72 has no signer set
  for:
  - what
- id: signer73
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 73
  is: '0x0000000000000000000000000000000000000000'
  says: activity 73 has no signer set
  for:
  - what
- id: signer74
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 74
  is: '0x0000000000000000000000000000000000000000'
  says: activity 74 has no signer set
  for:
  - what
- id: signer75
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 75
  is: '0x0000000000000000000000000000000000000000'
  says: activity 75 has no signer set
  for:
  - what
- id: signer76
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 76
  is: '0x0000000000000000000000000000000000000000'
  says: activity 76 has no signer set
  for:
  - what
- id: signer77
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 77
  is: '0x0000000000000000000000000000000000000000'
  says: activity 77 has no signer set
  for:
  - what
- id: signer78
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 78
  is: '0x0000000000000000000000000000000000000000'
  says: activity 78 has no signer set
  for:
  - what
- id: signer79
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 79
  is: '0x0000000000000000000000000000000000000000'
  says: activity 79 has no signer set
  for:
  - what
- id: signer80
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 80
  is: '0x0000000000000000000000000000000000000000'
  says: activity 80 has no signer set
  for:
  - what
- id: signer81
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 81
  is: '0x0000000000000000000000000000000000000000'
  says: activity 81 has no signer set
  for:
  - what
- id: signer82
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 82
  is: '0x0000000000000000000000000000000000000000'
  says: activity 82 has no signer set
  for:
  - what
- id: signer83
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 83
  is: '0x0000000000000000000000000000000000000000'
  says: activity 83 has no signer set
  for:
  - what
- id: signer84
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 84
  is: '0x0000000000000000000000000000000000000000'
  says: activity 84 has no signer set
  for:
  - what
- id: signer85
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 85
  is: '0x0000000000000000000000000000000000000000'
  says: activity 85 has no signer set
  for:
  - what
- id: signer86
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 86
  is: '0x0000000000000000000000000000000000000000'
  says: activity 86 has no signer set
  for:
  - what
- id: signer87
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 87
  is: '0x0000000000000000000000000000000000000000'
  says: activity 87 has no signer set
  for:
  - what
- id: signer88
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 88
  is: '0x0000000000000000000000000000000000000000'
  says: activity 88 has no signer set
  for:
  - what
- id: signer89
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 89
  is: '0x0000000000000000000000000000000000000000'
  says: activity 89 has no signer set
  for:
  - what
- id: signer90
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 90
  is: '0x0000000000000000000000000000000000000000'
  says: activity 90 has no signer set
  for:
  - what
- id: signer91
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 91
  is: '0x0000000000000000000000000000000000000000'
  says: activity 91 has no signer set
  for:
  - what
- id: signer92
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 92
  is: '0x0000000000000000000000000000000000000000'
  says: activity 92 has no signer set
  for:
  - what
- id: signer93
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 93
  is: '0x0000000000000000000000000000000000000000'
  says: activity 93 has no signer set
  for:
  - what
- id: signer94
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 94
  is: '0x0000000000000000000000000000000000000000'
  says: activity 94 has no signer set
  for:
  - what
- id: signer95
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 95
  is: '0x0000000000000000000000000000000000000000'
  says: activity 95 has no signer set
  for:
  - what
- id: signer96
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 96
  is: '0x0000000000000000000000000000000000000000'
  says: activity 96 has no signer set
  for:
  - what
- id: signer97
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 97
  is: '0x0000000000000000000000000000000000000000'
  says: activity 97 has no signer set
  for:
  - what
- id: signer98
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 98
  is: '0x0000000000000000000000000000000000000000'
  says: activity 98 has no signer set
  for:
  - what
- id: signer99
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 99
  is: '0x0000000000000000000000000000000000000000'
  says: activity 99 has no signer set
  for:
  - what
- id: signer100
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 100
  is: '0x0000000000000000000000000000000000000000'
  says: activity 100 has no signer set
  for:
  - what
- id: signer101
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 101
  is: '0x0000000000000000000000000000000000000000'
  says: activity 101 has no signer set
  for:
  - what
- id: signer102
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 102
  is: '0x0000000000000000000000000000000000000000'
  says: activity 102 has no signer set
  for:
  - what
- id: signer103
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 103
  is: '0x0000000000000000000000000000000000000000'
  says: activity 103 has no signer set
  for:
  - what
- id: signer104
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 104
  is: '0x0000000000000000000000000000000000000000'
  says: activity 104 has no signer set
  for:
  - what
- id: signer105
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 105
  is: '0x0000000000000000000000000000000000000000'
  says: activity 105 has no signer set
  for:
  - what
- id: signer106
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 106
  is: '0x0000000000000000000000000000000000000000'
  says: activity 106 has no signer set
  for:
  - what
- id: signer107
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 107
  is: '0x0000000000000000000000000000000000000000'
  says: activity 107 has no signer set
  for:
  - what
- id: signer108
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 108
  is: '0x0000000000000000000000000000000000000000'
  says: activity 108 has no signer set
  for:
  - what
- id: signer109
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 109
  is: '0x0000000000000000000000000000000000000000'
  says: activity 109 has no signer set
  for:
  - what
- id: signer110
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 110
  is: '0x0000000000000000000000000000000000000000'
  says: activity 110 has no signer set
  for:
  - what
- id: signer111
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 111
  is: '0x0000000000000000000000000000000000000000'
  says: activity 111 has no signer set
  for:
  - what
- id: signer112
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 112
  is: '0x0000000000000000000000000000000000000000'
  says: activity 112 has no signer set
  for:
  - what
- id: signer113
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 113
  is: '0x0000000000000000000000000000000000000000'
  says: activity 113 has no signer set
  for:
  - what
- id: signer114
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 114
  is: '0x0000000000000000000000000000000000000000'
  says: activity 114 has no signer set
  for:
  - what
- id: signer115
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 115
  is: '0x0000000000000000000000000000000000000000'
  says: activity 115 has no signer set
  for:
  - what
- id: signer116
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 116
  is: '0x0000000000000000000000000000000000000000'
  says: activity 116 has no signer set
  for:
  - what
- id: signer117
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 117
  is: '0x0000000000000000000000000000000000000000'
  says: activity 117 has no signer set
  for:
  - what
- id: signer118
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 118
  is: '0x0000000000000000000000000000000000000000'
  says: activity 118 has no signer set
  for:
  - what
- id: signer119
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 119
  is: '0x0000000000000000000000000000000000000000'
  says: activity 119 has no signer set
  for:
  - what
- id: signer120
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 120
  is: '0x0000000000000000000000000000000000000000'
  says: activity 120 has no signer set
  for:
  - what
- id: signer121
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 121
  is: '0x0000000000000000000000000000000000000000'
  says: activity 121 has no signer set
  for:
  - what
- id: signer122
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 122
  is: '0x0000000000000000000000000000000000000000'
  says: activity 122 has no signer set
  for:
  - what
- id: signer123
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 123
  is: '0x0000000000000000000000000000000000000000'
  says: activity 123 has no signer set
  for:
  - what
- id: signer124
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 124
  is: '0x0000000000000000000000000000000000000000'
  says: activity 124 has no signer set
  for:
  - what
- id: signer125
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 125
  is: '0x0000000000000000000000000000000000000000'
  says: activity 125 has no signer set
  for:
  - what
- id: signer126
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 126
  is: '0x0000000000000000000000000000000000000000'
  says: activity 126 has no signer set
  for:
  - what
- id: signer127
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 127
  is: '0x0000000000000000000000000000000000000000'
  says: activity 127 has no signer set
  for:
  - what
- id: signer128
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 128
  is: '0x0000000000000000000000000000000000000000'
  says: activity 128 has no signer set
  for:
  - what
- id: signer129
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 129
  is: '0x0000000000000000000000000000000000000000'
  says: activity 129 has no signer set
  for:
  - what
- id: signer130
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 130
  is: '0x0000000000000000000000000000000000000000'
  says: activity 130 has no signer set
  for:
  - what
- id: signer131
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 131
  is: '0x0000000000000000000000000000000000000000'
  says: activity 131 has no signer set
  for:
  - what
- id: signer132
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 132
  is: '0x0000000000000000000000000000000000000000'
  says: activity 132 has no signer set
  for:
  - what
- id: signer133
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 133
  is: '0x0000000000000000000000000000000000000000'
  says: activity 133 has no signer set
  for:
  - what
- id: signer134
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 134
  is: '0x0000000000000000000000000000000000000000'
  says: activity 134 has no signer set
  for:
  - what
- id: signer135
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 135
  is: '0x0000000000000000000000000000000000000000'
  says: activity 135 has no signer set
  for:
  - what
- id: signer136
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 136
  is: '0x0000000000000000000000000000000000000000'
  says: activity 136 has no signer set
  for:
  - what
- id: signer137
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 137
  is: '0x0000000000000000000000000000000000000000'
  says: activity 137 has no signer set
  for:
  - what
- id: signer138
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 138
  is: '0x0000000000000000000000000000000000000000'
  says: activity 138 has no signer set
  for:
  - what
- id: signer139
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 139
  is: '0x0000000000000000000000000000000000000000'
  says: activity 139 has no signer set
  for:
  - what
- id: signer140
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 140
  is: '0x0000000000000000000000000000000000000000'
  says: activity 140 has no signer set
  for:
  - what
- id: signer141
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 141
  is: '0x0000000000000000000000000000000000000000'
  says: activity 141 has no signer set
  for:
  - what
- id: signer142
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 142
  is: '0x0000000000000000000000000000000000000000'
  says: activity 142 has no signer set
  for:
  - what
- id: signer143
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 143
  is: '0x0000000000000000000000000000000000000000'
  says: activity 143 has no signer set
  for:
  - what
- id: signer144
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 144
  is: '0x0000000000000000000000000000000000000000'
  says: activity 144 has no signer set
  for:
  - what
- id: signer145
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 145
  is: '0x0000000000000000000000000000000000000000'
  says: activity 145 has no signer set
  for:
  - what
- id: signer146
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 146
  is: '0x0000000000000000000000000000000000000000'
  says: activity 146 has no signer set
  for:
  - what
- id: signer147
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 147
  is: '0x0000000000000000000000000000000000000000'
  says: activity 147 has no signer set
  for:
  - what
- id: signer148
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 148
  is: '0x0000000000000000000000000000000000000000'
  says: activity 148 has no signer set
  for:
  - what
- id: signer149
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 149
  is: '0x0000000000000000000000000000000000000000'
  says: activity 149 has no signer set
  for:
  - what
- id: signer150
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 150
  is: '0x0000000000000000000000000000000000000000'
  says: activity 150 has no signer set
  for:
  - what
- id: signer151
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 151
  is: '0x0000000000000000000000000000000000000000'
  says: activity 151 has no signer set
  for:
  - what
- id: signer152
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 152
  is: '0x0000000000000000000000000000000000000000'
  says: activity 152 has no signer set
  for:
  - what
- id: signer153
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 153
  is: '0x0000000000000000000000000000000000000000'
  says: activity 153 has no signer set
  for:
  - what
- id: signer154
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 154
  is: '0x0000000000000000000000000000000000000000'
  says: activity 154 has no signer set
  for:
  - what
- id: signer155
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 155
  is: '0x0000000000000000000000000000000000000000'
  says: activity 155 has no signer set
  for:
  - what
- id: signer156
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 156
  is: '0x0000000000000000000000000000000000000000'
  says: activity 156 has no signer set
  for:
  - what
- id: signer157
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 157
  is: '0x0000000000000000000000000000000000000000'
  says: activity 157 has no signer set
  for:
  - what
- id: signer158
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 158
  is: '0x0000000000000000000000000000000000000000'
  says: activity 158 has no signer set
  for:
  - what
- id: signer159
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 159
  is: '0x0000000000000000000000000000000000000000'
  says: activity 159 has no signer set
  for:
  - what
- id: signer160
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 160
  is: '0x0000000000000000000000000000000000000000'
  says: activity 160 has no signer set
  for:
  - what
- id: signer161
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 161
  is: '0x0000000000000000000000000000000000000000'
  says: activity 161 has no signer set
  for:
  - what
- id: signer162
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 162
  is: '0x0000000000000000000000000000000000000000'
  says: activity 162 has no signer set
  for:
  - what
- id: signer163
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 163
  is: '0x0000000000000000000000000000000000000000'
  says: activity 163 has no signer set
  for:
  - what
- id: signer164
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 164
  is: '0x0000000000000000000000000000000000000000'
  says: activity 164 has no signer set
  for:
  - what
- id: signer165
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 165
  is: '0x0000000000000000000000000000000000000000'
  says: activity 165 has no signer set
  for:
  - what
- id: signer166
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 166
  is: '0x0000000000000000000000000000000000000000'
  says: activity 166 has no signer set
  for:
  - what
- id: signer167
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 167
  is: '0x0000000000000000000000000000000000000000'
  says: activity 167 has no signer set
  for:
  - what
- id: signer168
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 168
  is: '0x0000000000000000000000000000000000000000'
  says: activity 168 has no signer set
  for:
  - what
- id: signer169
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 169
  is: '0x0000000000000000000000000000000000000000'
  says: activity 169 has no signer set
  for:
  - what
- id: signer170
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 170
  is: '0x0000000000000000000000000000000000000000'
  says: activity 170 has no signer set
  for:
  - what
- id: signer171
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 171
  is: '0x0000000000000000000000000000000000000000'
  says: activity 171 has no signer set
  for:
  - what
- id: signer172
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 172
  is: '0x0000000000000000000000000000000000000000'
  says: activity 172 has no signer set
  for:
  - what
- id: signer173
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 173
  is: '0x0000000000000000000000000000000000000000'
  says: activity 173 has no signer set
  for:
  - what
- id: signer174
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 174
  is: '0x0000000000000000000000000000000000000000'
  says: activity 174 has no signer set
  for:
  - what
- id: signer175
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 175
  is: '0x0000000000000000000000000000000000000000'
  says: activity 175 has no signer set
  for:
  - what
- id: signer176
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 176
  is: '0x0000000000000000000000000000000000000000'
  says: activity 176 has no signer set
  for:
  - what
- id: signer177
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 177
  is: '0x0000000000000000000000000000000000000000'
  says: activity 177 has no signer set
  for:
  - what
- id: signer178
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 178
  is: '0x0000000000000000000000000000000000000000'
  says: activity 178 has no signer set
  for:
  - what
- id: signer179
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 179
  is: '0x0000000000000000000000000000000000000000'
  says: activity 179 has no signer set
  for:
  - what
- id: signer180
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 180
  is: '0x0000000000000000000000000000000000000000'
  says: activity 180 has no signer set
  for:
  - what
- id: signer181
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 181
  is: '0x0000000000000000000000000000000000000000'
  says: activity 181 has no signer set
  for:
  - what
- id: signer182
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 182
  is: '0x0000000000000000000000000000000000000000'
  says: activity 182 has no signer set
  for:
  - what
- id: signer183
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 183
  is: '0x0000000000000000000000000000000000000000'
  says: activity 183 has no signer set
  for:
  - what
- id: signer184
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 184
  is: '0x0000000000000000000000000000000000000000'
  says: activity 184 has no signer set
  for:
  - what
- id: signer185
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 185
  is: '0x0000000000000000000000000000000000000000'
  says: activity 185 has no signer set
  for:
  - what
- id: signer186
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 186
  is: '0x0000000000000000000000000000000000000000'
  says: activity 186 has no signer set
  for:
  - what
- id: signer187
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 187
  is: '0x0000000000000000000000000000000000000000'
  says: activity 187 has no signer set
  for:
  - what
- id: signer188
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 188
  is: '0x0000000000000000000000000000000000000000'
  says: activity 188 has no signer set
  for:
  - what
- id: signer189
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 189
  is: '0x0000000000000000000000000000000000000000'
  says: activity 189 has no signer set
  for:
  - what
- id: signer190
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 190
  is: '0x0000000000000000000000000000000000000000'
  says: activity 190 has no signer set
  for:
  - what
- id: signer191
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 191
  is: '0x0000000000000000000000000000000000000000'
  says: activity 191 has no signer set
  for:
  - what
- id: signer192
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 192
  is: '0x0000000000000000000000000000000000000000'
  says: activity 192 has no signer set
  for:
  - what
- id: signer193
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 193
  is: '0x0000000000000000000000000000000000000000'
  says: activity 193 has no signer set
  for:
  - what
- id: signer194
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 194
  is: '0x0000000000000000000000000000000000000000'
  says: activity 194 has no signer set
  for:
  - what
- id: signer195
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 195
  is: '0x0000000000000000000000000000000000000000'
  says: activity 195 has no signer set
  for:
  - what
- id: signer196
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 196
  is: '0x0000000000000000000000000000000000000000'
  says: activity 196 has no signer set
  for:
  - what
- id: signer197
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 197
  is: '0x0000000000000000000000000000000000000000'
  says: activity 197 has no signer set
  for:
  - what
- id: signer198
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 198
  is: '0x0000000000000000000000000000000000000000'
  says: activity 198 has no signer set
  for:
  - what
- id: signer199
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 199
  is: '0x0000000000000000000000000000000000000000'
  says: activity 199 has no signer set
  for:
  - what
- id: signer200
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 200
  is: '0x0000000000000000000000000000000000000000'
  says: activity 200 has no signer set
  for:
  - what
- id: signer201
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 201
  is: '0x0000000000000000000000000000000000000000'
  says: activity 201 has no signer set
  for:
  - what
- id: signer202
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 202
  is: '0x0000000000000000000000000000000000000000'
  says: activity 202 has no signer set
  for:
  - what
- id: signer203
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 203
  is: '0x0000000000000000000000000000000000000000'
  says: activity 203 has no signer set
  for:
  - what
- id: signer204
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 204
  is: '0x0000000000000000000000000000000000000000'
  says: activity 204 has no signer set
  for:
  - what
- id: signer205
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 205
  is: '0x0000000000000000000000000000000000000000'
  says: activity 205 has no signer set
  for:
  - what
- id: signer206
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 206
  is: '0x0000000000000000000000000000000000000000'
  says: activity 206 has no signer set
  for:
  - what
- id: signer207
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 207
  is: '0x0000000000000000000000000000000000000000'
  says: activity 207 has no signer set
  for:
  - what
- id: signer208
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 208
  is: '0x0000000000000000000000000000000000000000'
  says: activity 208 has no signer set
  for:
  - what
- id: signer209
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 209
  is: '0x0000000000000000000000000000000000000000'
  says: activity 209 has no signer set
  for:
  - what
- id: signer210
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 210
  is: '0x0000000000000000000000000000000000000000'
  says: activity 210 has no signer set
  for:
  - what
- id: signer211
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 211
  is: '0x0000000000000000000000000000000000000000'
  says: activity 211 has no signer set
  for:
  - what
- id: signer212
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 212
  is: '0x0000000000000000000000000000000000000000'
  says: activity 212 has no signer set
  for:
  - what
- id: signer213
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 213
  is: '0x0000000000000000000000000000000000000000'
  says: activity 213 has no signer set
  for:
  - what
- id: signer214
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 214
  is: '0x0000000000000000000000000000000000000000'
  says: activity 214 has no signer set
  for:
  - what
- id: signer215
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 215
  is: '0x0000000000000000000000000000000000000000'
  says: activity 215 has no signer set
  for:
  - what
- id: signer216
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 216
  is: '0x0000000000000000000000000000000000000000'
  says: activity 216 has no signer set
  for:
  - what
- id: signer217
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 217
  is: '0x0000000000000000000000000000000000000000'
  says: activity 217 has no signer set
  for:
  - what
- id: signer218
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 218
  is: '0x0000000000000000000000000000000000000000'
  says: activity 218 has no signer set
  for:
  - what
- id: signer219
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 219
  is: '0x0000000000000000000000000000000000000000'
  says: activity 219 has no signer set
  for:
  - what
- id: signer220
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 220
  is: '0x0000000000000000000000000000000000000000'
  says: activity 220 has no signer set
  for:
  - what
- id: signer221
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 221
  is: '0x0000000000000000000000000000000000000000'
  says: activity 221 has no signer set
  for:
  - what
- id: signer222
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 222
  is: '0x0000000000000000000000000000000000000000'
  says: activity 222 has no signer set
  for:
  - what
- id: signer223
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 223
  is: '0x0000000000000000000000000000000000000000'
  says: activity 223 has no signer set
  for:
  - what
- id: signer224
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 224
  is: '0x0000000000000000000000000000000000000000'
  says: activity 224 has no signer set
  for:
  - what
- id: signer225
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 225
  is: '0x0000000000000000000000000000000000000000'
  says: activity 225 has no signer set
  for:
  - what
- id: signer226
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 226
  is: '0x0000000000000000000000000000000000000000'
  says: activity 226 has no signer set
  for:
  - what
- id: signer227
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 227
  is: '0x0000000000000000000000000000000000000000'
  says: activity 227 has no signer set
  for:
  - what
- id: signer228
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 228
  is: '0x0000000000000000000000000000000000000000'
  says: activity 228 has no signer set
  for:
  - what
- id: signer229
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 229
  is: '0x0000000000000000000000000000000000000000'
  says: activity 229 has no signer set
  for:
  - what
- id: signer230
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 230
  is: '0x0000000000000000000000000000000000000000'
  says: activity 230 has no signer set
  for:
  - what
- id: signer231
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 231
  is: '0x0000000000000000000000000000000000000000'
  says: activity 231 has no signer set
  for:
  - what
- id: signer232
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 232
  is: '0x0000000000000000000000000000000000000000'
  says: activity 232 has no signer set
  for:
  - what
- id: signer233
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 233
  is: '0x0000000000000000000000000000000000000000'
  says: activity 233 has no signer set
  for:
  - what
- id: signer234
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 234
  is: '0x0000000000000000000000000000000000000000'
  says: activity 234 has no signer set
  for:
  - what
- id: signer235
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 235
  is: '0x0000000000000000000000000000000000000000'
  says: activity 235 has no signer set
  for:
  - what
- id: signer236
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 236
  is: '0x0000000000000000000000000000000000000000'
  says: activity 236 has no signer set
  for:
  - what
- id: signer237
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 237
  is: '0x0000000000000000000000000000000000000000'
  says: activity 237 has no signer set
  for:
  - what
- id: signer238
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 238
  is: '0x0000000000000000000000000000000000000000'
  says: activity 238 has no signer set
  for:
  - what
- id: signer239
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 239
  is: '0x0000000000000000000000000000000000000000'
  says: activity 239 has no signer set
  for:
  - what
- id: signer240
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 240
  is: '0x0000000000000000000000000000000000000000'
  says: activity 240 has no signer set
  for:
  - what
- id: signer241
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 241
  is: '0x0000000000000000000000000000000000000000'
  says: activity 241 has no signer set
  for:
  - what
- id: signer242
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 242
  is: '0x0000000000000000000000000000000000000000'
  says: activity 242 has no signer set
  for:
  - what
- id: signer243
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 243
  is: '0x0000000000000000000000000000000000000000'
  says: activity 243 has no signer set
  for:
  - what
- id: signer244
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 244
  is: '0x0000000000000000000000000000000000000000'
  says: activity 244 has no signer set
  for:
  - what
- id: signer245
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 245
  is: '0x0000000000000000000000000000000000000000'
  says: activity 245 has no signer set
  for:
  - what
- id: signer246
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 246
  is: '0x0000000000000000000000000000000000000000'
  says: activity 246 has no signer set
  for:
  - what
- id: signer247
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 247
  is: '0x0000000000000000000000000000000000000000'
  says: activity 247 has no signer set
  for:
  - what
- id: signer248
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 248
  is: '0x0000000000000000000000000000000000000000'
  says: activity 248 has no signer set
  for:
  - what
- id: signer249
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 249
  is: '0x0000000000000000000000000000000000000000'
  says: activity 249 has no signer set
  for:
  - what
- id: signer250
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 250
  is: '0x0000000000000000000000000000000000000000'
  says: activity 250 has no signer set
  for:
  - what
- id: signer251
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 251
  is: '0x0000000000000000000000000000000000000000'
  says: activity 251 has no signer set
  for:
  - what
- id: signer252
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 252
  is: '0x0000000000000000000000000000000000000000'
  says: activity 252 has no signer set
  for:
  - what
- id: signer253
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 253
  is: '0x0000000000000000000000000000000000000000'
  says: activity 253 has no signer set
  for:
  - what
- id: signer254
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 254
  is: '0x0000000000000000000000000000000000000000'
  says: activity 254 has no signer set
  for:
  - what
- id: signer255
  call: '0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e'
  fn: rewardSigner(uint8)(address)
  args:
  - 255
  is: '0x0000000000000000000000000000000000000000'
  says: activity 255 has no signer set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e8e7d0ae, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: SomniLife Reward claims need the activity''s stored signer; the live owner can
    setRewardSigner; no activity set up (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "077d083588f506a5aba1eaed7d64a68ef02b898f9e1ce98dd7fa46b39e55872b"
related: []
---

## What happens

This contract pays SomniLife tokens from a provider to users whose claim is signed with ECDSA by the activity's stored signer. It is dormant: no activity has a signer yet, and its live owner can set one. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e#code) recovers the signature with ECDSA and requires it to match the activity's stored signer.
- [setRewardSigner](https://etherscan.io/address/0xe8e7d0ae3d5f04160ac3e3d8aa6b512772a4372e#code) lets the owner, an account without code, replace an activity's signer.

## Reviewer notes

### Mechanism

claim (Reward.sol lines 32-56) is nonReentrant, refuses a caller already marked for the activity, builds an EIP-712 digest over the caller, amount, inviter and inviter reward, and requires the activity's signer to be set and ECDSA.recover to return it (line 46). It then requires a provider and pulls the reward token from the provider by transferFrom (lines 49-52), so the provider's allowance is a further guard. setReward (lines 70-78, owner only) configures a new activity's provider and signer; setRewardSigner (lines 64-68, owner only) replaces the signer of a configured activity. At the block all 256 activity ids have no signer, so every claim reverts with Invalid signer; the owner is an account without code that has sent transactions and can configure one. The contract holds no tokens or ETH by design: rewards come from the provider's allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claim calls only ECDSA.recover (line 46).
- Ruled out: a direct path without a signature: claim is the only function that pays, and it always checks the signature (lines 45-48).
- Ruled out: a fixed gas amount: the recovery goes through the OpenZeppelin ECDSA library, which forwards all gas to the precompile.
- Ruled out: closed for good: no activity has a signer at the block, but the owner is a live account without code and can set one with setReward.
- Ruled out: other copies of this code: the dossier names none; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
