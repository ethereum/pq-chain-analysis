---
id: risk-5ddbd198-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their share
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  name: RISK
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 104
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their share before they move their accounts to code.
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
  note: "tools/verify_card.py, another model, from --prepare: RequireHuman extcodesize gate (420-429) on withdraw (265-276), the only payout of a player's share; other sends are refunds and the admin fee"
  claims: "91fe462a10e25c8826cfc6cf7e32e185605b5e3055ac2a78340201b195a4b5c5"
related: []
checks:
- id: gate-size
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 427
  has: assembly {size := extcodesize(addr)}
  says: RequireHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 428
  has: require(size == 0 );
  says: RequireHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 268
  has: RequireHuman();
  says: withdraw calls RequireHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 274
  has: msg.sender.transfer(balance);
  says: withdraw pays the caller its share
  for:
  - what
  - evidence-1
  - notes
- id: roll-gated
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 110
  has: RequireHuman();
  says: roll calls RequireHuman
  for:
  - notes
- id: buyname-gated
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 283
  has: RequireHuman();
  says: buyname calls RequireHuman
  for:
  - notes
- id: name-refund
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 331
  has: prevowner.transfer(reimbursement);
  says: buyname pays the name's previous owner
  for:
  - notes
- id: admin-fee
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 247
  has: admin.transfer(fee);
  says: endround pays admin a fee
  for:
  - whose
  - notes
- id: admin-cut
  source: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  file: RISK.sol
  line: 208
  has: uint256 fee =_pot/20; //5% admin fee
  says: endround takes 5% of the pot for admin
  for:
  - whose
  - notes
- id: round-id
  call: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  fn: roundID()(uint256)
  is: 4
  says: roundID is 4
  for:
  - notes
- id: active
  call: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  fn: isactive()(bool)
  is: true
  says: isactive is true
  for:
  - notes
- id: balance
  call: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  fn: getbalance(uint256)(uint256)
  args:
  - 4
  from: '0xcbeacda6cec34db176216a4379d1ae33d810a6cc'
  is: 59408181818181818
  says: the player has 0.05941 ETH to withdraw
  for:
  - evidence-2
  - notes
- id: caller-weth
  call: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts: true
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
  call: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  data: '0x3ccfd60b'
  from: '0xcbeacda6cec34db176216a4379d1ae33d810a6cc'
  is: 0x
  says: withdraw called from the player, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-code
  call: '0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64'
  data: '0x3ccfd60b'
  from: '0xcbeacda6cec34db176216a4379d1ae33d810a6cc'
  override:
    '0xcbeacda6cec34db176216a4379d1ae33d810a6cc':
      code: '0x00'
  reverts: true
  says: withdraw reverts once the player's account has code
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: '0xcbeacda6cec34db176216a4379d1ae33d810a6cc'
  is: empty
  says: the player's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0xcbeacda6cec34db176216a4379d1ae33d810a6cc'
  is: 5
  says: the player's key has sent transactions
  for:
  - notes
---

## What happens

RISK keeps each player's share of a round's pot and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw its share.

## Evidence

- The [verified source](https://etherscan.io/address/0x5ddbd1980a2b589b9f26f77ae7aca20e725f5c64#code) gates withdraw on RequireHuman, which reverts unless the caller has no code.
- Called from a contract, withdraw reverts; [a player owed 0.05941 ETH](https://etherscan.io/address/0xcbeacda6cec34db176216a4379d1ae33d810a6cc), which has no code, succeeds.

## Reviewer notes

### Mechanism

RequireHuman reads extcodesize of the caller (RISK.sol lines 420-429) and reverts when it is not zero. withdraw (lines 265-276) calls RequireHuman (line 268), reads getbalance(roundID) and pays msg.sender.transfer(balance) (line 274). roll and buyname also call RequireHuman (lines 110 and 283); their transfers are a refund of the caller's overpayment and a reimbursement to a name's previous owner (line 331). endround pays admin 5% of the pot (lines 208 and 247). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: roundID is 4, isactive is true, and getbalance(4) for player 0xcbeacda6cec34db176216a4379d1ae33d810a6cc is 0.059408181818181818 ETH. withdraw called from WETH reverts; from the player, which has no code and has sent 5 transactions, it succeeds; from the player with a state override that gives the account one byte of code it reverts.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
