---
id: bo3kmain-269a6ffb-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their revenue
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  name: BO3KMain
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x269a6ffb97325e8e371f067fea216c9f62848833#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 82
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their revenue before they move their accounts to code.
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman extcodesize gate (BO3KMain.sol 120-128) on withdraw (445-482), the only payout to a player; other sends go to Admin"
  claims: "79068b289f35374d6c418f638256d03ed4c3ee51946eb5c1855991f81a683d7e"
related: []
checks:
- id: gate-size
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 125
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 126
  has: require(_codeLength == 0, "Addresses not owned by human are forbidden");
  says: isHuman reverts with Addresses not owned by human are forbidden unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 445
  has: function withdraw( uint256 _roundID ) isActivated() isHuman() public {
  says: withdraw carries isHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-1
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 456
  has: msg.sender.transfer( _discountRevenue + _refferedRevenue + _winRevenue + _flagRevenue );
  says: withdraw pays the caller its round revenue
  for:
  - what
  - evidence-1
  - notes
- id: withdraw-pays-2
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 459
  has: msg.sender.transfer( getTeamBonus(_roundID) + _discountRevenue + _refferedRevenue + _winRevenue + _flagRevenue );
  says: withdraw pays the caller plus its team bonus after the round
  for:
  - what
  - evidence-1
  - notes
- id: admin-end
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 352
  has: Admin.transfer( potValue );
  says: endRound pays Admin
  for:
  - whose
  - notes
- id: admin-withdraw
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 604
  has: Admin.transfer( adminRevenue );
  says: withdrawAdminRevenue pays Admin
  for:
  - whose
  - notes
- id: general-refund
  source: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  file: BO3KMain.sol
  line: 487
  has: msg.sender.transfer( LEADER_FEE );
  says: becomeGeneral returns the fee from the caller's payment
  for:
  - notes
- id: active
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: getIsActive()(bool)
  is: true
  says: getIsActive is true
  for:
  - notes
- id: round-id
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: roundID()(uint256)
  is: 10
  says: roundID is 10
  for:
  - notes
- id: withdrawable
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: getAllWithdrawableRevenue(uint256)(uint256)
  args:
  - 9
  from: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  is: 3806745486149587
  says: the player has 0.003807 ETH to withdraw from round 9
  for:
  - evidence-2
  - notes
- id: team-bonus
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: getTeamBonus(uint256)(uint256)
  args:
  - 9
  from: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  is: 2615661326182579
  says: the team bonus is 0.002615661326182579 ETH
  for:
  - notes
- id: flag-revenue
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: getFlagRevenue(uint256)(uint256)
  args:
  - 9
  from: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  is: 1191084159967008
  says: the flag revenue is 0.001191084159967008 ETH
  for:
  - notes
- id: round-data
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: getRoundData(uint256)(address,uint256,uint256,bool)
  args:
  - 9
  is:
  - '0xf40d8280ead8b45db0a749a81ac6eb9fd555ae4a'
  - 11625000000000000
  - 22000000000000000
  - true
  says: round 9 has ended
  for:
  - notes
- id: admin-revenue
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: getAdminRevenue()(uint256)
  is: 29756250000000000
  says: adminRevenue is 0.02976 ETH
  for:
  - whose
  - notes
- id: caller-weth
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: withdraw(uint256)()
  args:
  - 9
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: Addresses not owned by human are forbidden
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
- id: caller-player
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: withdraw(uint256)()
  args:
  - 9
  from: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  is: 0x
  says: withdraw called from the player, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-code
  call: '0x269a6ffb97325e8e371f067fea216c9f62848833'
  fn: withdraw(uint256)()
  args:
  - 9
  from: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  override:
    '0x6f2af73b748e0ea9194aea91aca2fef336ca9015':
      code: '0x00'
  reverts_with: Addresses not owned by human are forbidden
  says: withdraw reverts at the check once the player's account has code
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  is: empty
  says: the player's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0x6f2af73b748e0ea9194aea91aca2fef336ca9015'
  is: 36
  says: the player's key has sent transactions
  for:
  - notes
---

## What happens

BO3KMain keeps each player's round revenue and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw its revenue.

## Evidence

- The [verified source](https://etherscan.io/address/0x269a6ffb97325e8e371f067fea216c9f62848833#code) gates withdraw on isHuman, which reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Addresses not owned by human are forbidden"; [a player owed 0.003807 ETH](https://etherscan.io/address/0x6f2af73b748e0ea9194aea91aca2fef336ca9015), which has no code, succeeds.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (BO3KMain.sol lines 120-128) and reverts with "Addresses not owned by human are forbidden" unless it is zero. withdraw(uint256) (lines 445-482) carries isActivated and isHuman, requires the caller to have registered in the round, and pays msg.sender.transfer of its discount, referral, win and flag revenue, plus the team bonus when the round is over (lines 456 and 459). The other ETH sends pay Admin: endRound (line 352) and withdrawAdminRevenue (line 604); becomeGeneral sends LEADER_FEE back from the caller's msg.value (line 487). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: getIsActive is true, roundID is 10, and round 9 has ended. For player 0x6f2af73b748e0ea9194aea91aca2fef336ca9015 in round 9, getAllWithdrawableRevenue is 0.003806745486149587 ETH: getTeamBonus 0.002615661326182579 ETH plus getFlagRevenue 0.001191084159967008 ETH. withdraw(9) called from WETH reverts with "Addresses not owned by human are forbidden"; from the player, which has no code and has sent 36 transactions, it succeeds; from the player with a state override that gives the account one byte of code it reverts with the same reason. getAdminRevenue is 0.02975625 ETH, held for Admin.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
