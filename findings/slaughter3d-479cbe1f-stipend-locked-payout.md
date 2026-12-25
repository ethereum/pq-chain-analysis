---
id: slaughter3d-479cbe1f-stipend-locked-payout
format: 2
title: 'One loser''s code blocks the refund line of every loser behind it'
status: confirmed
severity: INFORMATIONAL
justification: 'Refunds leave one by one by transfer; a coded player at the head can''t be paid and blocks everyone behind it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x479cbe1f6a7fa4d7e304ae983803c46e85ced870"
  name: "Slaughter3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x479cbe1f6a7fa4d7e304ae983803c46e85ced870#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1042
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before a player in line takes code that refuses 2,300 gas, get its refund paid; the line has no way to skip a player.'
evidence_level: source
checks:
- id: record
  source: '0x479cbe1f6a7fa4d7e304ae983803c46e85ced870'
  file: Slaughter3D.sol
  line: 363
  has: 'RefundWaitingLine[NextAtLineEnd] = sacrifice;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x479cbe1f6a7fa4d7e304ae983803c46e85ced870'
  file: Slaughter3D.sol
  line: 184
  has: 'RefundWaitingLine[NextInLine].transfer(0.1 ether);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: next
  call: '0x479cbe1f6a7fa4d7e304ae983803c46e85ced870'
  fn: NextInLine()(uint256)
  is: 27
  says: 'entry 27 is next in line'
  for: [evidence-2, notes]
- id: end
  call: '0x479cbe1f6a7fa4d7e304ae983803c46e85ced870'
  fn: NextAtLineEnd()(uint256)
  is: 27
  says: 'the line ends at entry 27, so nobody waits'
  for: [evidence-2, notes]
- id: pot
  call: '0x479cbe1f6a7fa4d7e304ae983803c46e85ced870'
  fn: Refundpot()(uint256)
  is: 5000000000000000
  says: 'the refund pot'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x479cbe1f6a7fa4d7e304ae983803c46e85ced870']
  is: 695000000000000000
  says: 'the contract holds 0.695 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: Payoutnextrefund pays the line's head by transfer (184) with no skip; nobody is in line and the pot is under 0.1 ETH, so it is dormant as the card says"
  claims: "1b5540d1027479987ffe115acb6456a9b9213eab0c2f27c838d84a9cf7cffb6c"
related: []
---

## What happens

Slaughter3D puts each loser in a refund line, and anyone can pay 0.1 ETH to the player at its head, with transfer. If that player's account has code that can't take the 2,300-gas stipend, the call reverts and the line stops: nobody behind it can be refunded.

## Evidence

- [Payoutnextrefund](https://etherscan.io/address/0x479cbe1f6a7fa4d7e304ae983803c46e85ced870#code) is open to anyone; it pays the head of the line with transfer and moves on only if that succeeds.
- [The contract](https://etherscan.io/address/0x479cbe1f6a7fa4d7e304ae983803c46e85ced870#code) holds 0.695 ETH, 0.005 ETH of it for refunds. All 27 losers so far have been refunded; new ones can join the line.

## Reviewer notes

### Mechanism

tryFinalizeStage picks a loser and appends it to RefundWaitingLine (line 363). Payoutnextrefund pays RefundWaitingLine[NextInLine] 0.1 ETH (line 184) and then raises NextInLine; a refusal reverts the call, and no function skips an entry. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The players' winnings are separate: each withdraws its own.

Contract 0xa76daa02 is a later version, with 500 players in line and a card of its own. At the block: NextInLine and NextAtLineEnd are both 27, refund pot 0.005 ETH, balance 0.695 ETH. Dormant: a finished game brings the next entry, and the pot must pass 0.1 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: nobody is in line at the block. The same function of 0xa76daa02 was run for its own card.
- Ruled out: an owner rescue: no function moves the line or pays it another way.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
