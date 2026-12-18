---
id: popo-d817173a-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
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
action: "Tell players to withdraw what the game keeps for them before they move their accounts to code."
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Popo keeps each player's order refunds and invite rewards and pays them in withdrawOrderRefund and withdrawInviteReward, which refuse any caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xd817173ac58fd36a1f90b208e0518d5fc8ebd6d9#code) puts withdrawOrderRefund and withdrawInviteReward behind isHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract ([WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2#code)), withdrawInviteReward reverts with "sorry humans only".

## Reviewer notes

### Mechanism

isHuman (lines 245-246) reads extcodesize of the caller and reverts unless it is zero. withdrawOrderRefund and withdrawInviteReward carry it and pay the caller (lines 904, 970). An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdrawInviteReward called from WETH reverts with "sorry humans only".

### Questions

- Which players hold a balance here, and does any path other than withdrawOrderRefund and withdrawInviteReward pay it out, such as an owner function? Not read yet.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
