---
id: superstar-bb8b3f4d-stipend-locked-payout
format: 2
title: 'SuperStar pays members only by transfers inside other people''s calls'
status: confirmed
severity: INFORMATIONAL
justification: 'Other people''s payments pay a member''s income, by transfer; a coded member makes their calls revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b"
  name: "SuperStar"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x458384bc4850f61b9cdecccb0a0167ce721212d1"
value:
  usd: 694
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a member''s account free of code that can''t take 2,300 gas; no function lets a member withdraw its income.'
evidence_level: source
checks:
- id: record
  source: '0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b'
  file: SuperStar.sol
  line: 114
  has: 'users[msg.sender] = user;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b'
  file: SuperStar.sol
  line: 288
  has: 'referrerAddress.transfer(user.userIncome - systemThreshold);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: next
  call: '0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b'
  fn: currentUserId()(uint256)
  is: 19
  says: '18 members have joined'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b']
  is: 463000000000000000
  says: 'the contract holds 0.463 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: a member's income is paid by transfer inside another person's registration or purchase (288); a refusal reverts it; no withdraw function"
  claims: "8a8094e2961d71973da5450b6975e510db3b7e8b89b120af4f982afbb40a82b2"
related: []
---

## What happens

Members of SuperStar earn income when others join or buy below them. The contract collects it and pays a member out only inside such a call, with transfer. If the member's account has code that can't take the 2,300-gas stipend, those calls revert and its collected income stays locked.

## Evidence

- [canSwitchSystem and slotCycleUpdate](https://etherscan.io/address/0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b#code) pay a member's collected income with transfer inside another person's registration or purchase.
- [The contract](https://etherscan.io/address/0xbb8b3f4d90a0a77ec8fdb9cbf844f783fd2a741b#code) holds 0.463 ETH for 18 members, and anyone can still register for 0.05 ETH.

## Reviewer notes

### Mechanism

registration stores the joiner and credits its five upline members (line 114). A member's userIncome builds up until it passes the price of the first slot; the call that passes it sends the member the excess (line 288) and buys the slot from the rest. slotCycleUpdate pays later income the same way. A refusal reverts the joiner's call, so nobody can join below that member, and its income stays. The fee shares sent to eight partners in the same calls are a separate matter.

At the block: next member number 19, balance 0.463 ETH. Registration is open to anyone with an existing referrer.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim only the member can make: none; it has no withdraw function.
- Ruled out: an owner rescue: none seen in the source.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
