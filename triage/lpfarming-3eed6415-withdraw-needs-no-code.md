---
id: lpfarming-3eed6415-withdraw-needs-no-code
format: 2
title: 'Farm stakers whose account has code cannot get their JPEG back'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code unless the owner lists it; 11 accounts with a stake already have code.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3eed641562ac83526d7941e4326559e7b607556b"
  name: "LPFarming"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3eed641562ac83526d7941e4326559e7b607556b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x51c2cef9efa48e08557a361b52db34061c025a1b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Put stakers whose account has code on the whitelist (setContractWhitelisted); a delegated staker can clear its delegation.'
evidence_level: onchain
checks:
- id: gate
  source: '0x3eed641562ac83526d7941e4326559e7b607556b'
  file: contracts/farming/LPFarming.sol
  line: 85
  has: '!_account.isContract() || whitelistedContracts[_account],'
  says: the check refuses a caller that has code and isn't on the whitelist
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x3eed641562ac83526d7941e4326559e7b607556b'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: size := extcodesize(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit
  source: '0x3eed641562ac83526d7941e4326559e7b607556b'
  file: contracts/farming/LPFarming.sol
  line: 233
  has: function withdraw(uint256 _pid, uint256 _amount)
  says: withdraw is the exit
  for:
  - what
  - evidence-1
- id: pay
  source: '0x3eed641562ac83526d7941e4326559e7b607556b'
  file: contracts/farming/LPFarming.sol
  line: 247
  has: pool.lpToken.safeTransfer(address(msg.sender), _amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: list
  source: '0x3eed641562ac83526d7941e4326559e7b607556b'
  file: contracts/farming/LPFarming.sol
  line: 94
  has: function setContractWhitelisted(address _contract, bool _isWhitelisted)
  says: the owner can put an account on the whitelist
  for:
  - what
  - justification
  - action
  - notes
- id: owner
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  fn: owner()(address)
  args: []
  is: '0x51c2cef9efa48e08557a361b52db34061c025a1b'
  says: the farm's owner is 0x51c2cef9
  for:
  - what
  - notes
- id: safe
  call: '0x51c2cef9efa48e08557a361b52db34061c025a1b'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: that owner is a Safe that needs two signatures
  for:
  - notes
- id: plain
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000bbbda9c02834eb2327eef'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  is: 0x
  says: an account without code can withdraw 14,185,299.18 JPEG
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000bbbda9c02834eb2327eef'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  override:
    '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd':
      code: '0x00'
  reverts_with: Contracts aren't allowed to farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xe36a124caa7ee0b75a96a934499ce68dac6d9562'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  data: '0x93f1a40b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e36a124caa7ee0b75a96a934499ce68dac6d9562'
  is: '0x0000000000000000000000000000000000000000000344fbc7b0d79b4abbcffb000000000000000000000000000000000002c7082d8283aa31688804de92fec5'
  says: 0xe36a124c has 3,952,542.9 JPEG staked
  for:
  - evidence-2
  - notes
- id: not-listed
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  fn: whitelistedContracts(address)(bool)
  args:
  - '0xe36a124caa7ee0b75a96a934499ce68dac6d9562'
  is: false
  says: that account isn't on the whitelist
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000344fbc7b0d79b4abbcffb'
  from: '0xe36a124caa7ee0b75a96a934499ce68dac6d9562'
  reverts_with: Contracts aren't allowed to farm
  says: that account's own withdrawal is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000344fbc7b0d79b4abbcffb'
  from: '0xe36a124caa7ee0b75a96a934499ce68dac6d9562'
  override:
    '0xe36a124caa7ee0b75a96a934499ce68dac6d9562':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: listed
  call: '0x3eed641562ac83526d7941e4326559e7b607556b'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000344fbc7b0d79b4abbcffb'
  from: '0xe36a124caa7ee0b75a96a934499ce68dac6d9562'
  override:
    '0x3eed641562ac83526d7941e4326559e7b607556b':
      stateDiff:
        '0xfcd45b50e5843cd681ff1d380f38659021b97063a6b6901c35a471d3c19be111': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same call goes through once the account is on the whitelist
  for:
  - what
  - justification
  - action
  - notes
- id: held
  call: '0xe80c0cd204d654cebe8dd64a4857cab6be8345a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3eed641562ac83526d7941e4326559e7b607556b'
  is: 182914520760811937858386810
  says: the farm holds 182,914,520.76 JPEG
  for:
  - whose
  - notes
- id: held-lp
  call: '0xdb06a76733528761eda47d356647297bc35a98bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3eed641562ac83526d7941e4326559e7b607556b'
  is: 9051045775828396027385
  says: the farm holds 9,051.05 SushiSwap LP tokens
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This farm keeps the JPEG and LP tokens users stake and pays them back only to the staker. The call refuses an account that has code, unless the owner, a 2-of-5 Safe, has whitelisted it. A staker whose account moves to code can't leave until then. 11 stakers already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x3eed641562ac83526d7941e4326559e7b607556b#code) refuses a caller that has code and isn't on the whitelist. No other function returns a stake.
- [A staker](https://etherscan.io/address/0xe36a124caa7ee0b75a96a934499ce68dac6d9562) with 3,952,542.9 JPEG in the farm already has code, a delegation, and isn't on the whitelist. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw, claim and claimAll carry noContract, which lets a caller through when it has no code or when whitelistedContracts names it. withdraw pays only the caller. The way out is setContractWhitelisted(address,bool): only the farm's owner can call it, and it takes effect at once. The owner is a Safe, 0x51c2cef9, that needs two signatures of its five owners. The owner has no function that moves a stake.

At the block, 207 accounts have 158,594,404.63 JPEG staked; 11 of them have code, all of it EIP-7702 delegations, with 9,198,802.85 JPEG. 22 accounts have 9,051.05 SushiSwap JPEG/ETH LP tokens staked, and none of them has code. The farm holds 182,914,520.76 JPEG. A delegated account can also clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay, so such an account needs the whitelist.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x5a014506, which has no code, can withdraw, and is refused once it has one byte of code. 0xe36a124c is refused as it is, and gets through with its delegation cleared or with its whitelist entry set.
- Every account that ever sent the farm a transaction or moved a token with it was listed, and its stakes and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
