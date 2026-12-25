---
id: blockrock-4a1a4c9f-withdraw-needs-no-code
format: 2
title: 'Subscribers whose account has code cannot claim their QQQAITest tokens'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a subscriber moves its account to code; then claim, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628"
  name: "BlockRock"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa4315af755d4fd9835608035b5ab1a91384d6f13"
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
  source: '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  file: src/BlockRock.sol
  line: 98
  has: require(!_isContract(msg.sender), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  file: src/BlockRock.sol
  line: 367
  has: size := extcodesize(account)
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  file: src/BlockRock.sol
  line: 247
  has: period.rewardToken.transfer(msg.sender, claimAmount);
  says: claim pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  data: '0x379607f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcbf9a0a7bdce16024d8a87b4cac3249f3efb678a'
  override:
    '0xd25ce418631db1f324d9b96086637166092ec1f9':
      code: '0x5f3560e01c8063a9059cbb1461004d57806323b872dd1461004d57806342842e0e1461004d578063b88d4fde1461004d57806340c10f191461004d5769042684a41abfd84000005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb000000000000000000000000cbf9a0a7bdce16024d8a87b4cac3249f3efb678a000000000000000000000000000000000000000000000249781bbb25cac00000'
  says: 'claim sends 0xcbf9a0a7 10,800 QQQAITest: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  data: '0x379607f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcbf9a0a7bdce16024d8a87b4cac3249f3efb678a'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  data: '0x379607f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcbf9a0a7bdce16024d8a87b4cac3249f3efb678a'
  override:
    '0xcbf9a0a7bdce16024d8a87b4cac3249f3efb678a':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xd25ce418631db1f324d9b96086637166092ec1f9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628'
  is: 19600000000000000000000
  says: the contract holds 19,600 QQQAITest
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim refuses a coded caller and pays an uncoded one; the UserSubscribed events name six subscribers, two unclaimed for 19,600 QQQAITest."
  claims: "ed7350e7dc93d682b25b3f2367d3a76a8cec12a26e384c4665fd867629d71d17"
related: []
---

## What happens

This contract holds QQQAITest tokens for 2 subscribers and pays them only in claim, which refuses a caller that has code. A subscriber whose account moves to code can no longer claim its tokens.

## Evidence

- [claim](https://etherscan.io/address/0x4a1a4c9f65c106474b2ee57bf0059d0e0f413628#code) refuses a caller that has code, with "Contract not allowed".
- [A subscriber](https://etherscan.io/address/0xcbf9a0a7bdce16024d8a87b4cac3249f3efb678a) that is owed 10,800 QQQAITest can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

claim carries notContract, which refuses a caller that has code, and pays the caller its share of a period once.

At the block, 2 subscribers can claim 19,600 QQQAITest; none of them has code. The contract holds 19,600 QQQAITest. QQQAITest has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xcbf9a0a7, which has no code, can call claim, and is refused once it has one byte of code.
- The UserSubscribed events name six subscribers; getUserClaimed and claim(0) at the block, run with the reward token's code replaced by one that returns the transfer it is asked for, show two unclaimed: 8,800 and 10,800 QQQAITest. The contract holds 19,600 QQQAITest.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
