---
id: fastum-1-b6d3dad9-stipend-locked-payout
format: 2
title: 'One depositor''s code at the head of fastum_1''s queue stops all deposits'
status: confirmed
severity: INFORMATIONAL
justification: 'Each deposit pays the queue head by transfer; a coded head makes every deposit revert, so nobody behind it is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4"
  name: "fastum_1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued account free of code that can''t take 2,300 gas until it is paid; the queue has no way to skip it.'
evidence_level: source
checks:
- id: record
  source: '0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4'
  file: fastum_1.sol
  line: 52
  has: 'queue.push(Deposit(msg.sender, uint128(msg.value), uint128(msg.value*MULTIPLIER/100)));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4'
  file: fastum_1.sol
  line: 96
  has: 'dep.depositor.transfer(dep.expect);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b7370678b77af39256993a44339680927e702ba76ae31611fe0526000600061000060007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073b6d3dad9dde4d21cae7e245c88a75fbf2efa18c45af161200052611fe0517370678b77af39256993a44339680927e702ba76ae3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000003383ac553e4000'
  says: 'a third party''s 0.05 ETH deposit pays the queue head 0.0145 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b7370678b77af39256993a44339680927e702ba76ae31611fe0526000600061000060007f00000000000000000000000000000000000000000000000000b1a2bc2ec5000073b6d3dad9dde4d21cae7e245c88a75fbf2efa18c45af161200052611fe0517370678b77af39256993a44339680927e702ba76ae3103612020526040612000f3'
    '0x70678b77af39256993a44339680927e702ba76ae':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: index
  storage: '0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000000000000000004c'
  says: 'entry 76 is next in line'
  for: [evidence-2, notes]
- id: count
  storage: '0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000097'
  says: '151 depositors have joined the queue'
  for: [evidence-2, notes]
- id: payee-code
  code: '0x70678b77af39256993a44339680927e702ba76ae'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4']
  is: 12000000000000000
  says: 'the contract holds 0.012 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29d7f-8f16-773c-95ea-6350136da2ff, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a 0.05 ETH deposit pays the head 0.0145 ETH with no code and reverts once its code writes storage; index 76 and 0.012 ETH at the block."
  claims: "1ce34ece05cdd1efe3e5c6afbfbbc445292f45990f50b96f8cb32c54c1bfd19a"
related: []
---

## What happens

fastum_1 is a queue: each deposit lines its sender up for more than it paid and pays the head of the queue with transfer. If the head's account has code that can't take the 2,300-gas stipend, every deposit that would pay it reverts, and the depositors behind it are never paid.

## Evidence

- [pay](https://etherscan.io/address/0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4#code) runs inside each deposit and pays the stored depositor at the head of the queue with transfer.
- [The contract](https://etherscan.io/address/0xb6d3dad9dde4d21cae7e245c88a75fbf2efa18c4#code) holds 0.012 ETH. 75 of 151 depositors still wait, and 0x70678b77 is next; a 0.05 ETH deposit would pay it 0.0145 ETH.

## Reviewer notes

### Mechanism

Each deposit stores msg.sender in the queue (line 52) and calls pay, which works from currentReceiverIndex and pays each depositor in full or, for the last one the money reaches, in part (line 96). A refusal reverts the deposit. A small deposit that leaves nothing to pay out still works, so the queue can grow but not move. The prize for the last depositor is separate: that depositor collects it itself.

At the block: balance 0.012 ETH, 151 entries, index 76, whose entry is 0x70678b77 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by a queued depositor: none.
- Ruled out: a function that skips an entry: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 6 accounts are owed or hold value; no refused account is established at 26,699,774.
