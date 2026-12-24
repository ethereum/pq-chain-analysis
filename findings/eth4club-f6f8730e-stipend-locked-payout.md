---
id: eth4club-f6f8730e-stipend-locked-payout
format: 2
title: 'One staker''s code blocks ETH4CLUB''s prize for the last five stakers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s call pays the prize to five stakers by transfer; one coded staker makes it revert for all.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e"
  name: "ETH4CLUB"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc3cbc482a853e62244f75da5623793fdeeb87044"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  file: ETH4CLUB.sol
  line: 259
  has: 'stakeIDToDepositIndex[currentPrizeStakeID] = midnitrunDeposit;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  file: ETH4CLUB.sol
  line: 340
  has: 'stakeIDToDepositIndex[currentPrizeStakeID].user.transfer(toPay.mul(stakeIDToDepositIndex[currentPrizeStakeID].value).div(totalValue));'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  data: '0x49c53b2d'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  is: '0x'
  says: 'another account''s doMidnightRun pays the last five stakers'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  data: '0x49c53b2d'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x8eafcc06b424a586d04186be7295e387cfa8f586':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: prize
  call: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  fn: midnightPrize()(uint256)
  is: 1000000000000000
  says: 'the open prize is 0.001 ETH'
  for: [evidence-2, notes]
- id: stakes
  call: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  fn: currentPrizeStakeID()(uint256)
  is: 7
  says: 'seven stakes are stored'
  for: [notes]
- id: payee-code
  code: '0x8eafcc06b424a586d04186be7295e387cfa8f586'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e']
  is: 1200000000000001
  says: 'the contract holds 0.0012 ETH'
  for: [evidence-2, whose, notes]
- id: human
  source: '0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e'
  file: ETH4CLUB.sol
  line: 116
  has: 'extcodesize(investor)'
  says: 'isHuman refuses a caller with code'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: doMidnightRun pays five stakers by transfer (340-352); deposit runs it first; push runs back it; isHuman (116) also bars a coded member's own collect, now said"
  claims: "43ff52c317852ab877fcfb82be9ae8af29372d474b2ba7fe0388f786944502bd"
related: []
---

## What happens

ETH4CLUB pays a prize to its last five stakers in one call that others can make, with transfer. If one of the five has code that can't take the 2,300-gas stipend, the call reverts. None of the five is paid, and new deposits, which run the same call first, revert too.

## Evidence

- [doMidnightRun](https://etherscan.io/address/0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e#code) pays the last five stored stakers with transfer in one call, so one refusal reverts it.
- [The contract](https://etherscan.io/address/0xf6f8730e6aa86bc3cc8eb06c186864c4b29b814e#code) holds 0.0012 ETH, 0.0010 ETH of it the open prize, which such a call would pay out now.

## Reviewer notes

### Mechanism

deposit stores each staker with a stake number. doMidnightRun, once the prize time has passed, clears midnightPrize and shares it among the last five stake numbers (from line 340). A refusal reverts the call. deposit runs it first once the prize time has passed, so no new stake can push the coded one out of the last five. The members' daily payouts are separate: each collects its own while its account has no code, since every entry point refuses a caller with code (line 116).

At the block: balance 0.0012 ETH, 7 stakes, midnightPrize 0.001 ETH, prize time passed. The simulated coded staker is stake 7, 0x8eafcc06 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block from an account without code: the prize is paid, and the call reverts once one of the stakers has code that writes storage (over 2,300 gas).
- Ruled out: a claim by one of the five stakers alone: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: reworded: a member collects its own daily payout only while its account has no code (isHuman, line 116).
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
