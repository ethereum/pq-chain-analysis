---
id: contract-e0b95571-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a player moves its account to code; then the functions that pay players all refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe0b9557142fded513d610b2d678f793023fad00d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe0b9557142fded513d610b2d678f793023fad00d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0xe0b9557142fded513d610b2d678f793023fad00d'
  fn: withdrawAll(uint256)
  says: the code has withdrawAll(uint256), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xe0b9557142fded513d610b2d678f793023fad00d'
  data: '0x958e2d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344'
  override:
    '0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0b9557142fded513d610b2d678f793023fad00d'
  is: 663652738875812
  says: the contract holds 0.000663653 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0xe0b9557142fded513d610b2d678f793023fad00d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This game keeps what players have earned and pays it only through functions that refuse a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdrawAll](https://etherscan.io/address/0xe0b9557142fded513d610b2d678f793023fad00d#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xdcba75f99f72bb258ed6c9731f71f6dcfcb2a344) that is owed about 0.000654 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawAll, withdrawCommon and withdrawDT compare the caller with tx.origin, read its code size, and pay the caller what it has earned in a round. By their public signatures, where one is known, no other function pays a player.

At the block, withdrawAll goes through for 355 of the 639 accounts that ever used the game and pays 3 of them, about 0.00117632 ETH in all; none of the 3 has code. For the other 284 it fails, with or without code: some are blocked, and some may be owed more than the contract can pay. The contract holds 0.000663653 ETH. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0xdcba75f9, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdrawAll for round 1 pays it, and how much and its code read at the block.

### Questions

- The amounts come from running withdrawAll with the contract's ETH balance lowered until it fails. The checks can't change a balance, so they show only that the call goes through.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
