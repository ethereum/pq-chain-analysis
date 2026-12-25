---
id: companyshare-9d9d35ff-withdraw-needs-no-code
format: 2
title: Team members who move their account to code cannot withdraw earnings
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a team member moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  name: CompanyShare
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8#code
  proxy_of:
  copies: 2
  family: '0x87dd3df41228e8165e1365cfc50ed52d0dc9cc39743a4051fef45a043eb7a56b'
  upgradeable: 'no'
  admin:
value:
  usd: 685
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell team members to withdraw their earnings before they move their accounts to code.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gate on withdraw (CompanyShare.sol 82-94), the only ETH send; four team balances read"
  claims: "2f1843fa60f128a0e490cdb0541bd359f08e33bc62f9322d37cf07f033ba8759"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the four team accounts read again; whose users to operator, because they are the operator's own."
  claims: "b7993396435d79ad7d89e6aad573c855821fc370d0e355ad33339d174fc25df8"
related: []
checks:
- id: gate-size
  source: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  file: CompanyShare.sol
  line: 16
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  file: CompanyShare.sol
  line: 17
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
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
  source: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  file: CompanyShare.sol
  line: 87
  has: uint256 _pID = pIDxAddr_[msg.sender];
  says: withdraw looks up the caller's team id
  for:
  - what
  - notes
- id: withdraw-pays
  source: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  file: CompanyShare.sol
  line: 93
  has: team_[_pID].addr.transfer(_eth);
  says: withdraw pays the team member's address
  for:
  - what
  - evidence-1
  - notes
- id: four-teams
  source: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  file: CompanyShare.sol
  lines:
  - 30
  - 37
  has: team_[4] = CompanySharedatasets.Player(fourth,0, 125);
  says: the constructor sets four team members
  for:
  - what
  - notes
- id: team1
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 1
  is:
  - '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  - 126209483490308214
  - 500
  says: team member 1 has 0.1262 ETH of earnings
  for:
  - evidence-2
  - notes
- id: team2
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 2
  is:
  - '0x70aabfdcf6b98f571e0bebc4eb777f7caaa42429'
  - 63104741745154104
  - 250
  says: team member 2 has 0.0631 ETH of earnings
  for:
  - notes
- id: team3
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 3
  is:
  - '0x9a099cf4d575f9152ab98b0f566c4e255d08c7a3'
  - 31552370872577048
  - 125
  says: team member 3 has 0.03155 ETH of earnings
  for:
  - notes
- id: team4
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 4
  is:
  - '0xadd148cc4f7b1b7520325a7c5934c002420ab3d5'
  - 31552370872577066
  - 125
  says: team member 4 has 0.03155 ETH of earnings
  for:
  - notes
- id: team1-pid
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  fn: pIDxAddr_(address)(uint256)
  args:
  - '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  is: 1
  says: team member 1 is id 1
  for:
  - evidence-2
  - notes
- id: caller-weth
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from a contract reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the calling address of the previous check has code
  for:
  - evidence-2
- id: caller-team1
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  data: '0x3ccfd60b'
  from: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  is: 0x
  says: withdraw called from team member 1, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-team1-code
  call: '0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8'
  data: '0x3ccfd60b'
  from: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  override:
    '0x446c67dc80e44588405dbbfcfd1de5718797cde8':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdraw reverts at the check once team member 1 has code
  for:
  - what
  - evidence-2
  - justification
- id: team1-code
  code: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  is: empty
  says: team member 1's account has no code today
  for:
  - evidence-2
- id: team1-nonce
  nonce: '0x446c67dc80e44588405dbbfcfd1de5718797cde8'
  is: 0
  says: team member 1's key has not sent a transaction
  for:
  - notes
- id: team2-code
  code: '0x70aabfdcf6b98f571e0bebc4eb777f7caaa42429'
  is: empty
  says: team member 2's account has no code today
  for:
  - notes
- id: team3-code
  code: '0x9a099cf4d575f9152ab98b0f566c4e255d08c7a3'
  is: empty
  says: team member 3's account has no code today
  for:
  - notes
- id: team4-code
  code: '0xadd148cc4f7b1b7520325a7c5934c002420ab3d5'
  is: empty
  says: team member 4's account has no code today
  for:
  - notes
---

## What happens

This CompanyShare copy keeps its four team members' earnings and pays them only in withdraw, which refuses a caller that has code. A team member whose account moves to code can no longer withdraw what the contract holds for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8#code) gates withdraw on isHuman, which reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; the [team member owed 0.1262 ETH](https://etherscan.io/address/0x446c67dc80e44588405dbbfcfd1de5718797cde8), which has no code, succeeds.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (CompanyShare.sol lines 12-19) and reverts with "sorry humans only" unless it is zero. withdraw (lines 82-94) carries isHuman, looks up the caller's team id in pIDxAddr_ (line 87), computes its earnings in withdrawEarnings, clears them, and pays team_[_pID].addr.transfer (line 93). The constructor sets four team members (lines 30-37); team 1 to 4 hold 0.1262, 0.0631, 0.03155 and 0.03155 ETH. No other function sends ETH. Team member 1's key has not sent a transaction and is presumed live. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too. The main deployment at 0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d runs the same source; its runtime code differs only in the metadata hash.

### Checks

- At block 26,663,900: team_(1) is 0x446c67dc80e44588405dbbfcfd1de5718797cde8 with 0.126209483490308214 ETH; team_(2) has 0.063104741745154104 ETH, team_(3) 0.031552370872577048 ETH and team_(4) 0.031552370872577066 ETH. withdraw called from WETH reverts with "sorry humans only"; from team member 1, which has no code, it succeeds; from team member 1 with a state override that gives the account one byte of code it reverts with "sorry humans only". All four team addresses have no code today.
- Whose: the four accounts are the team the constructor names, and nobody else is owed anything: their 0.2524 ETH and whatever else the contract was sent as the team's share is the operator's.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-23: #4849: the four team accounts read again; `whose` users to operator, because they are the operator's own.
- 2026-12-24: copies list published (#3670).
