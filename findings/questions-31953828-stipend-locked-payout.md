---
id: questions-31953828-stipend-locked-payout
format: 2
title: 'Questions pays an answer''s author only by a transfer the last voter sends'
status: confirmed
severity: INFORMATIONAL
justification: 'The last vote pays the author by transfer; a coded author is never paid, and a spam vote sends it to the asker.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3195382801e388e1c58210bd7612182fbc9bf3e6"
  name: "Questions"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3195382801e388e1c58210bd7612182fbc9bf3e6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2488d18fe46d8cb00bc9d6f784422cd46a03723d"
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you answer with free of code that can''t take 2,300 gas until your answer has all its votes.'
evidence_level: source
checks:
- id: record
  source: '0x3195382801e388e1c58210bd7612182fbc9bf3e6'
  file: Questions.sol
  line: 159
  has: 'answers[questionId][msg.sender] = Answer({'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x3195382801e388e1c58210bd7612182fbc9bf3e6'
  file: Questions.sol
  line: 201
  has: 'creator.transfer(questions[questionId].paymentForAnswer);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x54aafe982a46f6f89ad9d4ed87a83ebebccd824d2d2804d7dfa153fdce090835'
  to: '0xadb1c68238d4f5b528d766290d60bfaea7d69578'
  ok: true
  says: 'the real payout, in block 26,539,163'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x8eafcc06b424a586d04186be7295e387cfa8f586'
  data: '0x00000000'
  from: '0x8eafcc06b424a586d04186be7295e387cfa8f586'
  at: 26539162
  override:
    '0x8eafcc06b424a586d04186be7295e387cfa8f586':
      code: '0x36600557005b7352503cd057090d826b455a07620c9501bd59031031611fe0527f6f08eb5700000000000000000000000000000000000000000000000000000000610000527f0000008000000000000000000000000000000000000000000000000000000000610020527f0000014000000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080527f000000050000000000000000000000006332697d27a8465274aa5b25adb9ad226100a0527ffc6651a80000000000000000000000003b4f15fe95946ef641286318f1d560316100c0527f629c6dfc000000000000000000000000dfe9b1770f2688a474fdd4d6bd1599496100e0527f6fc1522c000000000000000000000000d37076f21a9abe876521986225a06b80610100527feb9acd6b00000000000000000000000067c36a16f9e04d12e2b757c8e8449e30610120527ff8f33ab300000000000000000000000000000000000000000000000000000000610140527f0000000100000000000000000000000052503cd057090d826b455a07620c9501610160527fbd59031000000000000000000000000000000000000000000000000000000000610180526000600061018460007f000000000000000000000000000000000000000000000000000000000000000073adb1c68238d4f5b528d766290d60bfaea7d695785af161200052611fe0517352503cd057090d826b455a07620c9501bd5903103103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001c6bf52634000'
  says: 'the last vote pays the answer''s author 0.0005 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x8eafcc06b424a586d04186be7295e387cfa8f586'
  data: '0x00000000'
  from: '0x8eafcc06b424a586d04186be7295e387cfa8f586'
  at: 26539162
  override:
    '0x8eafcc06b424a586d04186be7295e387cfa8f586':
      code: '0x36600557005b7352503cd057090d826b455a07620c9501bd59031031611fe0527f6f08eb5700000000000000000000000000000000000000000000000000000000610000527f0000008000000000000000000000000000000000000000000000000000000000610020527f0000014000000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080527f000000050000000000000000000000006332697d27a8465274aa5b25adb9ad226100a0527ffc6651a80000000000000000000000003b4f15fe95946ef641286318f1d560316100c0527f629c6dfc000000000000000000000000dfe9b1770f2688a474fdd4d6bd1599496100e0527f6fc1522c000000000000000000000000d37076f21a9abe876521986225a06b80610100527feb9acd6b00000000000000000000000067c36a16f9e04d12e2b757c8e8449e30610120527ff8f33ab300000000000000000000000000000000000000000000000000000000610140527f0000000100000000000000000000000052503cd057090d826b455a07620c9501610160527fbd59031000000000000000000000000000000000000000000000000000000000610180526000600061018460007f000000000000000000000000000000000000000000000000000000000000000073adb1c68238d4f5b528d766290d60bfaea7d695785af161200052611fe0517352503cd057090d826b455a07620c9501bd5903103103612020526040612000f3'
    '0x52503cd057090d826b455a07620c9501bd590310':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3195382801e388e1c58210bd7612182fbc9bf3e6']
  is: 6000000000000000
  says: 'the contract holds 0.006 ETH'
  for: [evidence-2, whose, notes]
- id: to-creator
  source: '0x3195382801e388e1c58210bd7612182fbc9bf3e6'
  file: Questions.sol
  line: 206
  has: 'questions[questionId].creator.transfer(questions[questionId].paymentForAnswer);'
  says: 'a fifth vote with a rating of zero or below pays the question''s creator'
  for: [what, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fifth vote pays the author by transfer (201); a refusal reverts it, and a spam fifth vote pays the creator instead (206), checked: funds-loss per the ruling"
  claims: "6b6c0f5085485ba2e934e17a6284a6e7dac642a1f3c25370807fde89c7376cc2"
related: []
---

## What happens

Questions pays those who answer. An author is paid with transfer in the last needed voter's transaction. If the author's account has code that can't take the 2,300-gas stipend, that vote reverts: the author is never paid, and a fifth vote marking it spam can pay the asker instead.

## Evidence

- [voteForAnswer](https://etherscan.io/address/0x3195382801e388e1c58210bd7612182fbc9bf3e6#code) pays the answer's stored author with transfer once the answer has its last vote.
- [The contract](https://etherscan.io/address/0x3195382801e388e1c58210bd7612182fbc9bf3e6#code) holds 0.006 ETH. The last vote that paid an author, 0.0005 ETH, was in block 26,539,163.

## Reviewer notes

### Mechanism

placeAnswer stores msg.sender as the author. voteForAnswer pays each voter its part and, on the fifth vote, pays the author with transfer when the rating is positive (line 201), or returns the ETH to the question's creator the same way. A refusal reverts the fifth vote, so while the rating stays positive the answer stays one vote short and its payment stays in the contract; a fifth vote that brings the rating to zero or below pays the question's creator instead (line 206). The owner's withdrawEther takes only its own fees.

At the block: balance 0.006 ETH; the replayed payment was in block 26,539,163.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 26,539,163), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the author can make: none, and an author can't vote for its own answer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: read again: left a candidate; a spam vote can send a coded author's payment to the question's creator (line 206), a question on impact for the lead.
- 2026-12-22: #4529: re-rated funds-loss on the lead's ruling (08:29 on #4469, again at 10:55): a prize a coded winner can't take goes to other players.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
