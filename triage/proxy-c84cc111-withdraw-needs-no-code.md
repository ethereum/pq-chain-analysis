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
  says: 0x9686d3e6 has 84 Dogewood NFTs staked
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
  says: 0xa4fc8233 has 8 Dogewood NFTs staked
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This game holds the Dogewood NFTs that users stake and releases them when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the game's owner lets it. 27 stakers already have code.

## Evidence

- [doAction](https://etherscan.io/address/0x05ab700deae9367f09b93530c6b00528194422be#code), which unstakes a token, refuses a caller that has code. claim, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0xa4fc82338d3753065d3a81652d5d73600855b2bf) with 8 Dogewood NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x05ab700d. doAction with the action UNSTAKED returns a token to its recorded staker. It carries noCheaters, which reads the caller's code size. The game's owner can let an account through with setAuth, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 236 accounts have 869 Dogewood NFTs staked; 27 of them have code, all of it EIP-7702 delegations, with 59 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x9686d3e6, which has no code, can leave, and is refused once it has one byte of code. 0xa4fc8233 is refused as it is.
- Every token was listed, and its recorded staker and that staker's code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
