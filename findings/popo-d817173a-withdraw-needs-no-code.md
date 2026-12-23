---
id: popo-d817173a-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdrawOrderRefund and withdrawInviteReward refuse it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  name: "Popo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 499
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their refunds and rewards before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 245
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 246
  has: "require (_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraworderrefund-gated
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  lines:
  - 889
  - 891
  has: "isHuman"
  says: "withdrawOrderRefund carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraworderrefund-pays-904
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 904
  has: "msg.sender.transfer(_actualTotalRefund);"
  says: "withdrawOrderRefund pays the caller"
  for:
  - evidence-1
  - notes
- id: withdrawinvitereward-gated
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  lines:
  - 957
  - 959
  has: "isHuman"
  says: "withdrawInviteReward carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdrawinvitereward-pays-970
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 970
  has: "msg.sender.transfer(_withdrawal);"
  says: "withdrawInviteReward pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  data: "0x9e8f2750"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdrawInviteReward called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: refund-owner
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 898
  has: "require (_order.pID == addr_pID_[msg.sender], \"only owner can withdraw\");"
  says: "only the player who placed an order takes its refund"
  for:
  - notes
- id: pid-new
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 322
  has: "if (addr_pID_[msg.sender] != 0) {"
  says: "determinePID keeps an existing player's id"
  for:
  - notes
- id: pid-addr
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 328
  has: "pID_Player_[pIDIndex_].addr = msg.sender;"
  says: "a new id gets the caller's address"
  for:
  - notes
- id: team-pot
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 516
  has: "teamPot_ = teamPot_.add(_value.mul(3).div(100));"
  says: "3% of each order is booked to the team pot"
  for:
  - whose
  - notes
- id: community-pot
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 517
  has: "communityPot_ = communityPot_.add(_value.mul(4).div(100));"
  says: "4% of each order is booked to the community pot"
  for:
  - whose
  - notes
- id: team-send
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 1019
  has: "msg.sender.transfer(teamPot_);"
  says: "withdrawTeamPot pays the team pot from the same balance"
  for:
  - whose
  - notes
- id: community-send
  source: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  file: "Popo.sol"
  line: 1033
  has: "msg.sender.transfer(communityPot_);"
  says: "withdrawCommunityPot pays the community pot from the same balance"
  for:
  - whose
  - notes
- id: team-pot-now
  call: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  fn: "teamPot_()(uint256)"
  is: 0
  says: "the team pot not yet withdrawn"
  for:
  - whose
  - notes
- id: community-pot-now
  call: "0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9"
  fn: "communityPot_()(uint256)"
  is: 0
  says: "the community pot not yet withdrawn"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (Popo.sol 245-246) gates both payouts to msg.sender (904, 970); the only other sends are the CEO pots (1019, 1033), read 0; ids are set once (322-330); WETH call reverts"
  claims: "aa16da284d1fbfbae9edea4885072004be3c6d15c880ac0a1cbb322b60eee61c"
related: []
---

## What happens

Popo keeps each player's order refunds and invite rewards and pays them only in withdrawOrderRefund and withdrawInviteReward, which refuse any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9#code) puts withdrawOrderRefund and withdrawInviteReward behind isHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawInviteReward reverts with "sorry humans only".

## Reviewer notes

### Mechanism

isHuman (lines 245-246) reads the code size of the caller and reverts unless it is zero. withdrawOrderRefund pays an order's refund to the player who placed it (lines 898, 904) and withdrawInviteReward pays invite rewards (line 970); both carry isHuman and pay the caller. A player's id keeps the address it was created for (lines 322, 328). The team and community pots, 3% and 4% of each order (lines 516-517), are the operator's and leave through withdrawTeamPot and withdrawCommunityPot (lines 1019, 1033) from the same balance. Both are empty, so what the game holds is what players have not taken out.

### Checks

- At block 26,653,800: withdrawInviteReward called from WETH reverts with "sorry humans only".
- teamPot_ is 0.0000 ETH and communityPot_ 0.0000 ETH: the operator has nothing left here.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-18: #3557: confirmed.
