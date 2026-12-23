---
id: proxy-c84cc111-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their Dogewood NFTs'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 27 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc84cc1111adace071e2a57a61c42450d4e133f16"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc84cc1111adace071e2a57a61c42450d4e133f16#code
  proxy_of: '0x05ab700deae9367f09b93530c6b00528194422be'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8c8bbdb5c8d9c35ffb4493490172d2787648cad8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000005ab700deae9367f09b93530c6b00528194422be'
  says: the proxy runs the code at 0x05ab700d
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: upgrade
  source: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  file: contracts/Proxy.sol
  line: 26
  has: function setImplementation(address newImpl) public
  says: the proxy's admin can replace that code
  for:
  - upgradeable
  - notes
- id: gate
  source: '0x05ab700deae9367f09b93530c6b00528194422be'
  file: Dogewood.sol
  line: 764
  has: auth[msg.sender] || (msg.sender == tx.origin && size == 0),
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x05ab700deae9367f09b93530c6b00528194422be'
  file: Dogewood.sol
  line: 760
  has: size := extcodesize(acc)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-doaction
  source: '0x05ab700deae9367f09b93530c6b00528194422be'
  file: Dogewood.sol
  lines:
  - 990
  - 993
  has: noCheaters
  says: doAction carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x05ab700deae9367f09b93530c6b00528194422be'
  file: Dogewood.sol
  line: 1023
  has: if (action_ == Actions.UNSTAKED) _transfer(address(this), dogeOwner, id);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  data: '0x0d1657e8000000000000000000000000000000000000000000000000000000000000002b'
  is: '0x0000000000000000000000009686d3e68585eb3cce7c6cd36acbc737835c3d900000000000000000000000000000000000000000000000000000000062be65c50000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9686d3e6 has Dogewood NFT 43 staked
  for:
  - notes
- id: plain
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  data: '0x76f0d51a000000000000000000000000000000000000000000000000000000000000002b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9686d3e68585eb3cce7c6cd36acbc737835c3d90'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  data: '0x76f0d51a000000000000000000000000000000000000000000000000000000000000002b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9686d3e68585eb3cce7c6cd36acbc737835c3d90'
  override:
    '0x9686d3e68585eb3cce7c6cd36acbc737835c3d90':
      code: '0x00'
  reverts_with: you're trying to cheat!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: game-admin
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'admin()(address)'
  is: '0x8c8bbdb5c8d9c35ffb4493490172d2787648cad8'
  says: the game's admin is 0x8c8bbdb5
  for:
  - notes
- id: admin-live
  nonce: '0x8c8bbdb5c8d9c35ffb4493490172d2787648cad8'
  min: 1
  says: that admin is an account that has sent transactions
  for:
  - notes
- id: admin-plain
  code: '0x8c8bbdb5c8d9c35ffb4493490172d2787648cad8'
  is: empty
  says: that admin has no code
  for:
  - notes
- id: setauth
  source: '0x05ab700deae9367f09b93530c6b00528194422be'
  file: Dogewood.sol
  lines:
  - 795
  - 796
  has: require(msg.sender == admin);
  says: only the admin can let an account through
  for:
  - notes
- id: castle
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'castle()(address)'
  is: '0x96c63f93b658213ff4ce366766dc915f1c1ecccd'
  says: the game's castle is 0x96c63f93
  for:
  - notes
- id: castle-auth
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'auth(address)(bool)'
  args:
  - '0x96c63f93b658213ff4ce366766dc915f1c1ecccd'
  is: true
  says: the castle is let through the code check
  for:
  - notes
- id: pull
  source: '0x05ab700deae9367f09b93530c6b00528194422be'
  file: Dogewood.sol
  lines:
  - 1067
  - 1071
  has: require (msg.sender == castle, "not castle");
  says: pull, which only the castle may call, unstakes a token and moves it to the castle
  for:
  - notes
- id: travel
  source: '0xe3581bf5edc1c399f97f47c5fc1b604fd605d766'
  file: Castle.sol
  lines:
  - 111
  - 120
  has: _pullIds(dogewood, dogeIds);
  says: the castle's travel pulls the caller's doges to send them to Polygon, with no check of the caller's code
  for:
  - notes
- id: travel-coded
  call: '0x96c63f93b658213ff4ce366766dc915f1c1ecccd'
  data: '0x04f40cbb0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000062'
  from: '0xa4fc82338d3753065d3a81652d5d73600855b2bf'
  is: 0x
  says: the staker with code can send its staked doge 98 through the castle today
  for:
  - notes
- id: their-code
  code: '0xa4fc82338d3753065d3a81652d5d73600855b2bf'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  data: '0x0d1657e80000000000000000000000000000000000000000000000000000000000000062'
  is: '0x000000000000000000000000a4fc82338d3753065d3a81652d5d73600855b2bf0000000000000000000000000000000000000000000000000000000062716b740000000000000000000000000000000000000000000000000000000000000001'
  says: 0xa4fc8233 has Dogewood NFT 98 staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000000620000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa4fc82338d3753065d3a81652d5d73600855b2bf'
  reverts_with: you're trying to cheat!
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000000620000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa4fc82338d3753065d3a81652d5d73600855b2bf'
  override:
    '0xa4fc82338d3753065d3a81652d5d73600855b2bf':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: code-2
  code: '0x030dacaadebb91adebe1321e63d06b430ebdd0d6'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 474
  is: '0x030dacaadebb91adebe1321e63d06b430ebdd0d6'
  says: 'that staker has Dogewood NFT 474 staked'
  for:
  - notes
- id: code-3
  code: '0x15dd5a8760cf1a0d2c64addfa18647482c5e43ad'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 4080
  is: '0x15dd5a8760cf1a0d2c64addfa18647482c5e43ad'
  says: 'that staker has Dogewood NFT 4080 staked'
  for:
  - notes
- id: code-4
  code: '0x335a230fd16db205b5879c477f2702c75713d445'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 4590
  is: '0x335a230fd16db205b5879c477f2702c75713d445'
  says: 'that staker has Dogewood NFT 4590 staked'
  for:
  - notes
- id: code-5
  code: '0x3a416d2e73c784d85e4deaa1e3f447e3d8d85d1c'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-5
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 157
  is: '0x3a416d2e73c784d85e4deaa1e3f447e3d8d85d1c'
  says: 'that staker has Dogewood NFT 157 staked'
  for:
  - notes
- id: code-6
  code: '0x3c77b8f2c4ad43813a84af20f9166f839e1ef9c4'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-6
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1275
  is: '0x3c77b8f2c4ad43813a84af20f9166f839e1ef9c4'
  says: 'that staker has Dogewood NFT 1275 staked'
  for:
  - notes
- id: code-7
  code: '0x420860d2f660cf743279ac3caa8d4d6f0b1cd79f'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-7
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 847
  is: '0x420860d2f660cf743279ac3caa8d4d6f0b1cd79f'
  says: 'that staker has Dogewood NFT 847 staked'
  for:
  - notes
- id: code-8
  code: '0x6439d2e08bef8637672ac08bb53a6f028bb59326'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-8
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 709
  is: '0x6439d2e08bef8637672ac08bb53a6f028bb59326'
  says: 'that staker has Dogewood NFT 709 staked'
  for:
  - notes
- id: code-9
  code: '0x6444ff67a60e4d612f47236d7421e46bc2cdc69c'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-9
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1470
  is: '0x6444ff67a60e4d612f47236d7421e46bc2cdc69c'
  says: 'that staker has Dogewood NFT 1470 staked'
  for:
  - notes
- id: code-10
  code: '0x69d35a760ee88242a3a9e97fd85c8bb272d0e7e2'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-10
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 409
  is: '0x69d35a760ee88242a3a9e97fd85c8bb272d0e7e2'
  says: 'that staker has Dogewood NFT 409 staked'
  for:
  - notes
- id: code-11
  code: '0x6bae6c87636799f4c28efd0e426f4b0fa1cb436d'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-11
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 795
  is: '0x6bae6c87636799f4c28efd0e426f4b0fa1cb436d'
  says: 'that staker has Dogewood NFT 795 staked'
  for:
  - notes
- id: code-12
  code: '0x72bffe52ab034798d53efced1a5a958d128dd6c4'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-12
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1321
  is: '0x72bffe52ab034798d53efced1a5a958d128dd6c4'
  says: 'that staker has Dogewood NFT 1321 staked'
  for:
  - notes
- id: code-13
  code: '0x732739de18df630b354ec365a927a4f4f2bf28e5'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-13
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1573
  is: '0x732739de18df630b354ec365a927a4f4f2bf28e5'
  says: 'that staker has Dogewood NFT 1573 staked'
  for:
  - notes
- id: code-14
  code: '0x9e315e9701908501f6dc68a2af6e28a20c75d970'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-14
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 32
  is: '0x9e315e9701908501f6dc68a2af6e28a20c75d970'
  says: 'that staker has Dogewood NFT 32 staked'
  for:
  - notes
- id: code-15
  code: '0xa54c8622d10c9ab06c229e3a2f154add2a1aac53'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-15
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1672
  is: '0xa54c8622d10c9ab06c229e3a2f154add2a1aac53'
  says: 'that staker has Dogewood NFT 1672 staked'
  for:
  - notes
- id: code-16
  code: '0xb32b4350c25141e779d392c1dbe857b62b60b4c9'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-16
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 2835
  is: '0xb32b4350c25141e779d392c1dbe857b62b60b4c9'
  says: 'that staker has Dogewood NFT 2835 staked'
  for:
  - notes
- id: code-17
  code: '0xb4197c81605734064789a721afcfcf45827c6706'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-17
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1733
  is: '0xb4197c81605734064789a721afcfcf45827c6706'
  says: 'that staker has Dogewood NFT 1733 staked'
  for:
  - notes
- id: code-18
  code: '0xb78b6cd7786d7976ae2aa0b1b81e19c218366948'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-18
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 84
  is: '0xb78b6cd7786d7976ae2aa0b1b81e19c218366948'
  says: 'that staker has Dogewood NFT 84 staked'
  for:
  - notes
- id: code-19
  code: '0xbf2c089f3e9d23aa7d124c4b4e8371a54300fd5e'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-19
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 2048
  is: '0xbf2c089f3e9d23aa7d124c4b4e8371a54300fd5e'
  says: 'that staker has Dogewood NFT 2048 staked'
  for:
  - notes
- id: code-20
  code: '0xc7b438bf83ad6f69bd8409be5faf5c2dbde624e3'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-20
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1968
  is: '0xc7b438bf83ad6f69bd8409be5faf5c2dbde624e3'
  says: 'that staker has Dogewood NFT 1968 staked'
  for:
  - notes
- id: code-21
  code: '0xcf95fbe72cab6e0606d9bd2ce44968e46441e9db'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-21
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 255
  is: '0xcf95fbe72cab6e0606d9bd2ce44968e46441e9db'
  says: 'that staker has Dogewood NFT 255 staked'
  for:
  - notes
- id: code-22
  code: '0xd532962fd7976880fdff92db9cbe48a7369b1fc0'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-22
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 1843
  is: '0xd532962fd7976880fdff92db9cbe48a7369b1fc0'
  says: 'that staker has Dogewood NFT 1843 staked'
  for:
  - notes
- id: code-23
  code: '0xd89863049aabcd4626590fdebd00af11d8233173'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-23
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 3
  is: '0xd89863049aabcd4626590fdebd00af11d8233173'
  says: 'that staker has Dogewood NFT 3 staked'
  for:
  - notes
- id: code-24
  code: '0xdb11b192249b414aa6cc1e7f1d7414ecf59c36af'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-24
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 3988
  is: '0xdb11b192249b414aa6cc1e7f1d7414ecf59c36af'
  says: 'that staker has Dogewood NFT 3988 staked'
  for:
  - notes
- id: code-25
  code: '0xe0e12ae1c27965a7fc8de8489d959a167ed5c8f2'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-25
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 3888
  is: '0xe0e12ae1c27965a7fc8de8489d959a167ed5c8f2'
  says: 'that staker has Dogewood NFT 3888 staked'
  for:
  - notes
- id: code-26
  code: '0xeefbc827847d018d79095216674112eda4be2ec2'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-26
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 479
  is: '0xeefbc827847d018d79095216674112eda4be2ec2'
  says: 'that staker has Dogewood NFT 479 staked'
  for:
  - notes
- id: code-27
  code: '0xf47813a4595c86595311f3dc5bda053ff5b2e6da'
  is: delegation
  says: 'one of the 27 stakers with code has a delegation'
  for:
  - notes
- id: stake-27
  call: '0xc84cc1111adace071e2a57a61c42450d4e133f16'
  fn: 'activities(uint256)(address)'
  args:
  - 3774
  is: '0xf47813a4595c86595311f3dc5bda053ff5b2e6da'
  says: 'that staker has Dogewood NFT 3774 staked'
  for:
  - notes
- id: head-code
  code: '0xa4fc82338d3753065d3a81652d5d73600855b2bf'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "becd1f29adbfbcd14eb6b984e20108e7b0ad141f60faae2dbecfbf2ae91421f3"
related: []
---

## What happens

This game holds the Dogewood NFTs that users stake and releases them when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the game's owner lets it. 27 stakers already have code.

## Evidence

- [doAction](https://etherscan.io/address/0x05ab700deae9367f09b93530c6b00528194422be#code), which unstakes a token, refuses a caller that has code. claim, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0xa4fc82338d3753065d3a81652d5d73600855b2bf) with 8 Dogewood NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x05ab700d. doAction with the action UNSTAKED returns a token to its recorded staker. It carries noCheaters, which reads the caller's code size. doActionWithManyDoges has no such check, but unstaking a token through it claims first, and the claim carries noCheaters. The game's admin, 0x8c8bbdb5 (no code, has sent transactions), can let an account through with setAuth, and can replace the code; nothing obliges it to.

The game's castle, which the game lets through, has travel: it pulls the caller's doges, staked ones included, and sends them to Polygon, and it does not check the caller's code. A staker with code can call it today.

At the block, 236 accounts have 869 Dogewood NFTs staked; 27 of them have code, all of it EIP-7702 delegations, with 59 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 27 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x9686d3e6, which has no code, can leave, and is refused once it has one byte of code. 0xa4fc8233 is refused as it is.
- Every token id from 0 to 5,000 was read with activities at the block: 869 are staked by 236 accounts. Each staker's code was read at the block; each staker with code has a check.
- The castle's travel, run from the staker with code at the block, succeeds. The Polygon side was not read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: checked; every token read again (counts unchanged). Kept a candidate: the castle's travel moves a staked doge for a staker with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.

### Questions

- Does the castle's bridge to Polygon still deliver, and can a doge come back? Coming back, the castle hands the doge to its owner with no code check. If both work, a staker with code has a way out, and the card overstates.
