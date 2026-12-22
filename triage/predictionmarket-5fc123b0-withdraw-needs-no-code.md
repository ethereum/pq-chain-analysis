---
id: predictionmarket-5fc123b0-withdraw-needs-no-code
format: 2
title: 'Bettors whose account has code cannot claim their wins or refunds'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a bettor moves its account to code; then the only call that pays its win or refund refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5fc123b01f341c31415b7e015775832c17c2d8e0"
  name: "PredictionMarket"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5fc123b01f341c31415b7e015775832c17c2d8e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x25c02ac0e11fc0499678b5e6878222de220a8e9e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: gate
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 117
  has: require(!_isContract(msg.sender), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 665
  has: size := extcodesize(account)
  says: _isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-claim
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 214
  has: function claim(uint256[] calldata epochs) external nonReentrant notContract
  says: claim carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 242
  has: token.safeTransfer(msg.sender, reward);
  says: a win or a refund is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000071'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: 0x
  says: an account without code can claim its refund for round 113
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000071'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  override:
    '0x8848d8d478ce6ceda7e512255986b263c9c9794f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: bet
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 113
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is:
  - 1
  - 7970000000000000000000
  - false
  says: 0x8848d8d4 bet 7,970 HILO in round 113 and has not claimed
  for:
  - evidence-2
  - notes
- id: refundable
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: refundable(uint256,address)(bool)
  args:
  - 113
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: true
  says: round 113 is refundable to it
  for:
  - evidence-2
  - notes
- id: held
  call: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  is: 90341293938020659780085
  says: the contract holds 90,341.29 HILO
  for:
  - whose
  - evidence-2
  - notes
- id: owner-fn
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 315
  has: function claimTreasury(
  says: the function the notes name for the owner or admin
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This HILO prediction market pays a win or a refund only to the bettor itself, in a call that refuses an account with code. 4 accounts have 7 payouts open. One whose account moves to code first can no longer collect.

## Evidence

- [claim](https://etherscan.io/address/0x5fc123b01f341c31415b7e015775832c17c2d8e0#code) refuses any caller that has code. No other function pays a bettor.
- [The contract](https://etherscan.io/address/0x5fc123b01f341c31415b7e015775832c17c2d8e0#code) holds 90,341.29 HILO. 0x8848d8d4 can claim back a bet of 7,970 HILO today, but not once its account has code.

## Reviewer notes

### Mechanism

claim carries a check that reads the caller's code size, and pays only the caller. It works while the market is paused, as it is at the block. The admin can take only the treasury amount with claimTreasury.

At the block, 4 accounts have 7 rounds they can claim: 4 wins and 3 refunds of rounds the oracle never closed; none of these accounts has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, for each open payout, with and without code. Every account that ever used the contract was asked for all its rounds.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
