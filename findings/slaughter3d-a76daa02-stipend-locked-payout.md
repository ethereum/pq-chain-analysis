---
id: slaughter3d-a76daa02-stipend-locked-payout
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
  address: "0xa76daa02c1a6411c6c368f3a59f4f2257a460006"
  name: "Slaughter3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa76daa02c1a6411c6c368f3a59f4f2257a460006#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1265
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
  source: '0xa76daa02c1a6411c6c368f3a59f4f2257a460006'
  file: Slaughter3D.sol
  line: 363
  has: 'RefundWaitingLine[NextAtLineEnd] = sacrifice;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xa76daa02c1a6411c6c368f3a59f4f2257a460006'
  file: Slaughter3D.sol
  line: 184
  has: 'RefundWaitingLine[NextInLine].transfer(0.1 ether);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b7348fe0b01a9ec8b90c4d0505ce323ecffc771978331611fe0527fd988a0f900000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073a76daa02c1a6411c6c368f3a59f4f2257a4600065af161200052611fe0517348fe0b01a9ec8b90c4d0505ce323ecffc77197833103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'a third party''s Payoutnextrefund pays the head of the line 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b7348fe0b01a9ec8b90c4d0505ce323ecffc771978331611fe0527fd988a0f900000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073a76daa02c1a6411c6c368f3a59f4f2257a4600065af161200052611fe0517348fe0b01a9ec8b90c4d0505ce323ecffc77197833103612020526040612000f3'
    '0x48fe0b01a9ec8b90c4d0505ce323ecffc7719783':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: next
  call: '0xa76daa02c1a6411c6c368f3a59f4f2257a460006'
  fn: NextInLine()(uint256)
  is: 32
  says: 'entry 32 is next in line'
  for: [evidence-2, notes]
- id: end
  call: '0xa76daa02c1a6411c6c368f3a59f4f2257a460006'
  fn: NextAtLineEnd()(uint256)
  is: 532
  says: 'the line ends at entry 532, so 500 players wait'
  for: [what, evidence-2, whose, notes]
- id: head
  call: '0xa76daa02c1a6411c6c368f3a59f4f2257a460006'
  fn: RefundWaitingLine(uint256)(address)
  args: [32]
  is: '0x48fe0b01a9ec8b90c4d0505ce323ecffc7719783'
  says: 'the head is 0x48fe0b01'
  for: [evidence-2, notes]
- id: pot
  call: '0xa76daa02c1a6411c6c368f3a59f4f2257a460006'
  fn: Refundpot()(uint256)
  is: 153234823950111842
  says: 'the refund pot'
  for: [evidence-2, notes]
- id: head-code
  code: '0x48fe0b01a9ec8b90c4d0505ce323ecffc7719783'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa76daa02c1a6411c6c368f3a59f4f2257a460006']
  is: 843426819527239237
  says: 'the contract holds 0.8434 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: Payoutnextrefund pays the head by transfer (184) and only then advances; push runs fail once the head is coded; 500 wait behind it"
  claims: "cd03191e507ed1897da3f9ec1ec48565d9f29c4c9342b0e4374f3c3cb3ecbedf"
related: []
---

## What happens

Slaughter3D puts each loser in a refund line, and anyone can pay 0.1 ETH to the player at its head, with transfer. If that player's account has code that can't take the 2,300-gas stipend, the call reverts and the line stops: nobody behind it can be refunded.

## Evidence

- [Payoutnextrefund](https://etherscan.io/address/0xa76daa02c1a6411c6c368f3a59f4f2257a460006#code) is open to anyone; it pays the head of the line with transfer and moves on only if that succeeds.
- [The contract](https://etherscan.io/address/0xa76daa02c1a6411c6c368f3a59f4f2257a460006#code) holds 0.8434 ETH, 0.1532 ETH of it for refunds. 500 players wait, and 0x48fe0b01 is next.

## Reviewer notes

### Mechanism

tryFinalizeStage picks a loser and appends it to RefundWaitingLine (line 363). Payoutnextrefund pays RefundWaitingLine[NextInLine] 0.1 ETH (line 184) and then raises NextInLine; a refusal reverts the call, and no function skips an entry. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The players' winnings are separate: each withdraws its own.

At the block: NextInLine 32, NextAtLineEnd 532, refund pot 0.1532 ETH, balance 0.8434 ETH, so one refund can be paid now; dividends of the contract's P3D tokens and donations refill the pot. The head is 0x48fe0b01 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: no function moves the line or pays it another way.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
