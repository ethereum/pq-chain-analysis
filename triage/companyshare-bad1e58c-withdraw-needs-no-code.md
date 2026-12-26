---
id: companyshare-bad1e58c-withdraw-needs-no-code
format: 2
title: Team members who move their account to code cannot withdraw earnings
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a team member moves its account to code; then withdraw, the only payout, refuses
  it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-19
block: 26663900
contract:
  address: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  name: CompanyShare
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xbad1e58c2a609694169f053ad377f0d33af5817c#code
  proxy_of: null
  copies: 2
  family: '0x87dd3df41228e8165e1365cfc50ed52d0dc9cc39743a4051fef45a043eb7a56b'
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell team members to withdraw their earnings before they move their accounts to code.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- companyshare-9d9d35ff-withdraw-needs-no-code
checks:
- id: gate-size
  source: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  file: CompanyShare.sol
  line: 16
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  file: CompanyShare.sol
  line: 17
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  file: CompanyShare.sol
  lines:
  - 82
  - 84
  has: isHuman()
  says: withdraw carries isHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pid
  source: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  file: CompanyShare.sol
  line: 87
  has: uint256 _pID = pIDxAddr_[msg.sender];
  says: withdraw looks up the caller's team id
  for:
  - what
- id: withdraw-pays
  source: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  file: CompanyShare.sol
  line: 93
  has: team_[_pID].addr.transfer(_eth);
  says: withdraw pays the team member's address
  for:
  - what
  - evidence-1
- id: four-teams
  source: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  file: CompanyShare.sol
  lines:
  - 30
  - 37
  has: team_[4] = CompanySharedatasets.Player(fourth,0, 125);
  says: the constructor sets four team members
  for:
  - what
- id: caller-weth
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from a contract reverts at the code-size check
  for:
  - what
  - justification
- id: caller-team1
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  data: '0x3ccfd60b'
  from: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  is: 0x
  says: withdraw called from team member 1, which has no code, succeeds
  for:
  - what
  - justification
- id: caller-team1-code
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  data: '0x3ccfd60b'
  from: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  override:
    '0x446c67dc80e44588405dbbfcfd1de5718797cde8':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdraw reverts at the check once team member 1 has code
  for:
  - what
  - justification
- id: team1-now
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  fn: team_(uint256)(address,uint256,uint256)
  args: ['1']
  is: ['0x446c67dc80e44588405dbbfcfd1de5718797cde8', '0', '500']
  at: 26714000
  says: team member 1 and its earnings, zero
  for:
  - notes
- id: team1-code-now
  code: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  is: empty
  at: 26714000
  says: team member 1 has no code
  for:
  - notes
- id: team2-now
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  fn: team_(uint256)(address,uint256,uint256)
  args: ['2']
  is: ['0x70aabfdcf6b98f571e0bebc4eb777f7caaa42429', '0', '250']
  at: 26714000
  says: team member 2 and its earnings, zero
  for:
  - notes
- id: team2-code-now
  code: '0x70aabfdcf6b98f571e0bebc4eb777f7caaa42429'
  is: empty
  at: 26714000
  says: team member 2 has no code
  for:
  - notes
- id: team3-now
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  fn: team_(uint256)(address,uint256,uint256)
  args: ['3']
  is: ['0x9a099cf4d575f9152ab98b0f566c4e255d08c7a3', '0', '125']
  at: 26714000
  says: team member 3 and its earnings, zero
  for:
  - notes
- id: team3-code-now
  code: '0x9a099cf4d575f9152ab98b0f566c4e255d08c7a3'
  is: empty
  at: 26714000
  says: team member 3 has no code
  for:
  - notes
- id: team4-now
  call: '0xbad1e58c2a609694169f053ad377f0d33af5817c'
  fn: team_(uint256)(address,uint256,uint256)
  args: ['4']
  is: ['0xadd148cc4f7b1b7520325a7c5934c002420ab3d5', '0', '125']
  at: 26714000
  says: team member 4 and its earnings, zero
  for:
  - notes
- id: team4-code-now
  code: '0xadd148cc4f7b1b7520325a7c5934c002420ab3d5'
  is: empty
  at: 26714000
  says: team member 4 has no code
  for:
  - notes
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbad1e58c2a609694169f053ad377f0d33af5817c']
  is: '0'
  at: 26714000
  says: the contract holds no ETH
  for:
  - notes
---

## What happens

This CompanyShare copy keeps its four team members' earnings and pays them only in withdraw, which refuses a caller that has code. A team member whose account moves to code can no longer withdraw what the contract holds for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xbad1e58c2a609694169f053ad377f0d33af5817c#code) gates withdraw on isHuman, which reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8 (the same code), whose reviewed card (companyshare-9d9d35ff-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,663,900 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check team1 and what rests on it (evidence-2, notes), because it gives FAIL: 0x446c67dc80e44588405dbbfcfd1de5718797cde8, 0, 500.
- Left out here: check team2 and what rests on it (notes), because it gives FAIL: 0x70aabfdcf6b98f571e0bebc4eb777f7caaa42429, 0, 250.
- Left out here: check team3 and what rests on it (notes), because it gives FAIL: 0x9a099cf4d575f9152ab98b0f566c4e255d08c7a3, 0, 125.
- Left out here: check team4 and what rests on it (notes), because it gives FAIL: 0xadd148cc4f7b1b7520325a7c5934c002420ab3d5, 0, 125.
- Left out with those parts: check team1-pid.
- Left out with those parts: check weth-code.
- Left out with those parts: check team1-code.
- Left out with those parts: check team1-nonce.
- Left out with those parts: check team2-code.
- Left out with those parts: check team3-code.
- Left out with those parts: check team4-code.
- Stake (block 26,714,000): nobody is owed anything. The contract holds no ETH, and the earnings of its four team members, none of which has code, are zero.

### History

- 2026-12-24: Written by script from the reviewed card of the same code (companyshare-9d9d35ff-withdraw-needs-no-code), by tools/copies.py; no reader has read this address.
- 2026-12-26: #5638: added who has something at stake: nobody at block 26,714,000.
