---
id: companyshare-ab274af9-withdraw-needs-no-code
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
  address: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  name: CompanyShare
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d#code
  proxy_of:
  copies: 1
  upgradeable: 'no'
  admin:
value:
  usd: 6577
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
  claims: "005e5f69a6e438def98104d50f25f11c347f11cee54e5105be7e6d7618868056"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the four team accounts read again; whose users to operator, because they are the operator's own."
  claims: "d207df599509f7c85ac4b56df2a5d2249447184cacd7bdbde0d4ddec5f6c99dc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "377c7f4a1be60f2e1eba90c3b867f1d0f9f6e86d53697252ba271518e4ab4178"
related: []
checks:
- id: gate-size
  source: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  file: CompanyShare.sol
  line: 16
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  file: CompanyShare.sol
  line: 17
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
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
  source: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  file: CompanyShare.sol
  line: 87
  has: uint256 _pID = pIDxAddr_[msg.sender];
  says: withdraw looks up the caller's team id
  for:
  - what
  - notes
- id: withdraw-pays
  source: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  file: CompanyShare.sol
  line: 93
  has: team_[_pID].addr.transfer(_eth);
  says: withdraw pays the team member's address
  for:
  - what
  - evidence-1
  - notes
- id: four-teams
  source: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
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
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 1
  is:
  - '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394'
  - 1746907415068463041
  - 500
  says: team member 1 has 1.7469 ETH of earnings
  for:
  - evidence-2
  - notes
- id: team2
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 2
  is:
  - '0x70aabfdcf6b98f571e0bebc4eb777f7caaa42429'
  - 2402987227144591319
  - 250
  says: team member 2 has 2.403 ETH of earnings
  for:
  - notes
- id: team3
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 3
  is:
  - '0x9a099cf4d575f9152ab98b0f566c4e255d08c7a3'
  - 48533735276099432
  - 125
  says: team member 3 has 0.04853 ETH of earnings
  for:
  - notes
- id: team4
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  fn: team_(uint256)(address,uint256,uint256)
  args:
  - 4
  is:
  - '0xadd148cc4f7b1b7520325a7c5934c002420ab3d5'
  - 182521826175550
  - 125
  says: team member 4 has 0.0001825 ETH of earnings
  for:
  - notes
- id: team1-pid
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  fn: pIDxAddr_(address)(uint256)
  args:
  - '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394'
  is: 1
  says: team member 1 is id 1
  for:
  - evidence-2
  - notes
- id: caller-weth
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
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
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  data: '0x3ccfd60b'
  from: '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394'
  is: 0x
  says: withdraw called from team member 1, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-team1-code
  call: '0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d'
  data: '0x3ccfd60b'
  from: '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394'
  override:
    '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdraw reverts at the check once team member 1 has code
  for:
  - what
  - evidence-2
  - justification
- id: team1-code
  code: '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394'
  is: empty
  says: team member 1's account has no code today
  for:
  - evidence-2
- id: team1-nonce
  nonce: '0xc1cac10cbe165706ce5c4fe5fad076394e8f6394'
  is: 15
  says: team member 1's key has sent transactions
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

CompanyShare keeps its four team members' earnings and pays them only in withdraw, which refuses a caller that has code. A team member whose account moves to code can no longer withdraw what the contract holds for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xab274af9ccf1dd9ac0d7de680fb41ffc2486ce8d#code) gates withdraw on isHuman, which reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; the [team member owed 1.7469 ETH](https://etherscan.io/address/0xc1cac10cbe165706ce5c4fe5fad076394e8f6394), which has no code, succeeds.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (CompanyShare.sol lines 12-19) and reverts with "sorry humans only" unless it is zero. withdraw (lines 82-94) carries isHuman, looks up the caller's team id in pIDxAddr_ (line 87), computes its earnings in withdrawEarnings, clears them, and pays team_[_pID].addr.transfer (line 93). The constructor sets four team members (lines 30-37); team 1 to 4 hold 1.7469, 2.403, 0.04853 and 0.0001825 ETH. No other function sends ETH. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too. The second deployment at 0x9d9d35ffd945be6e1a75e975fd696ac4736e65c8 runs the same source; its runtime code differs only in the metadata hash, and it is filed as its own entry.

### Checks

- At block 26,663,900: team_(1) is 0xc1cac10cbe165706ce5c4fe5fad076394e8f6394 with 1.746907415068463041 ETH; team_(2) has 2.402987227144591319 ETH, team_(3) 0.048533735276099432 ETH and team_(4) 0.00018252182617555 ETH. withdraw called from WETH reverts with "sorry humans only"; from team member 1, which has no code and has sent 15 transactions, it succeeds; from team member 1 with a state override that gives the account one byte of code it reverts with "sorry humans only". All four team addresses have no code today.
- Whose: the four accounts are the team the constructor names, and nobody else is owed anything: their 4.1986 ETH and whatever else the contract was sent as the team's share is the operator's.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-23: #4849: the four team accounts read again; `whose` users to operator, because they are the operator's own.
- 2026-12-24: copies 2 -> 1 (#3670): no other address has this exact code; the earlier count took near copies.
