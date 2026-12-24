---
id: highlander-d361e374-stipend-locked-payout
format: 2
title: 'Highlander pays its winner only by a send the next entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next entry pays the winner by unchecked send; a coded winner gets nothing and its prize stays for a later one.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae"
  name: "Highlander"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7b77e5e0849a150241fc06406e91be5824ae7bb4"
value:
  usd: 7497
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the last entrant''s account free of code that can''t take 2,300 gas until the next entry pays it; nobody can pay it otherwise.'
evidence_level: source
checks:
- id: record
  source: '0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae'
  file: Highlander.sol
  line: 35
  has: 'contestant[idx].etherAddress = msg.sender;'
  says: 'each entrant is stored as msg.sender'
  for: [what, evidence-1, whose]
- id: push
  source: '0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae'
  file: Highlander.sol
  line: 48
  has: 'contestant[idx-1].etherAddress.send(this.balance - 5 ether);'
  says: 'the prize is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x732ff080a723010c7ddbd923f50a1083f93173030c31611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000004563918244f4000073d361e374be9e3907fceac60c6ea5cbdce89fc9ae5af161200052611fe051732ff080a723010c7ddbd923f50a1083f93173030c3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000003e73362871420000'
  says: 'the next 5 ETH entry pays the last entrant 4.5 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x732ff080a723010c7ddbd923f50a1083f93173030c31611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f0000000000000000000000000000000000000000000000004563918244f4000073d361e374be9e3907fceac60c6ea5cbdce89fc9ae5af161200052611fe051732ff080a723010c7ddbd923f50a1083f93173030c3103612020526040612000f3'
    '0x2ff080a723010c7ddbd923f50a1083f93173030c':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: count
  storage: '0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: '2 contestants have entered'
  for: [evidence-2, notes]
- id: last
  call: '0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae'
  fn: contestant(uint256)(address)
  args: [1]
  is: '0x2ff080a723010c7ddbd923f50a1083f93173030c'
  says: 'the last entrant is 0x2ff080a7'
  for: [evidence-2, whose, notes]
- id: since
  call: '0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae'
  fn: PT()(uint256)
  is: 1460063572
  says: 'the last entry was on 2016-04-07'
  for: [evidence-2, notes]
- id: head-code
  code: '0x2ff080a723010c7ddbd923f50a1083f93173030c'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae']
  is: 5000000000000000000
  says: 'the contract holds 5 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the next 5 ETH entry sends the last entrant the pot unchecked (Highlander.sol 48); kill needs balance <= 5 wei; push runs back it"
  claims: "0419bc4a046f16be88ce4a2fee2591c87ae9955613d406401bf91b68cbd812fe"
related: []
---

## What happens

Highlander is a 2016 last-one-standing game: whoever entered last wins the pot once a day passes without an entry. The next entrant's 5 ETH triggers the payout with send. If the winner's account has code that can't take the 2,300-gas stipend, it gets nothing and the pot stays.

## Evidence

- [enter](https://etherscan.io/address/0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae#code) pays the previous entrant with an unchecked send in the next entrant's transaction, then goes on with the new entrant as last.
- [The contract](https://etherscan.io/address/0xd361e374be9e3907fceac60c6ea5cbdce89fc9ae#code) holds 5 ETH; its last entrant came in April 2016, so the next entry pays that account 4.5 ETH.

## Reviewer notes

### Mechanism

enter() (lines 26-57, also the fallback) takes exactly 5 ETH, stores msg.sender as the newest contestant (line 35), sends the owner a tenth (line 37) and, if more than a day has passed since the last entry, sends the previous contestant the balance less 5 ETH (line 48) without checking the result. A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the pot goes to a later winner instead.

At the block: 2 contestants; the last is 0x2ff080a7 (no code); the last entry was on 2016-04-07; balance 5 ETH. Entry is open to anyone and nothing closes it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the winner's own path: it can only enter again with 5 ETH, of which 0.5 ETH goes to the owner.
- Ruled out: an owner rescue: kill (lines 59-65) works only when at most 5 wei are left.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
