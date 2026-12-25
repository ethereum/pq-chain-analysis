---
id: contract-664a2f27-stipend-locked-payout
format: 2
title: 'LastIsMe pays a round''s winner only by a send the next buyer triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next ticket buyer pays the winner by unchecked send; a coded winner''s jackpot goes to the next round''s winner.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4"
  name: LastIsMe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4#code
  proxy_of:
  copies: 13
  family: "0x8c638826bd18c2ca0262dde0e392c0e75d34da466799d3ccb2555306e008a03e"
  upgradeable: "no"
  admin: "0x7ac328ebda09d27098e2c40d18bb9c39cb95bc34"
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep a winning account free of code that can''t take 2,300 gas until its jackpot is paid; nothing else pays it.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73ca9dc3f33d0e1c3975300d1dcdf114b9e9c305e831611fe0527fa5f8cdbb000000000000000000000000742d35cc6634c0532925a3b844bc454e610000527f4438f44e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000470de4df82000073664a2f27c4b6a778c5fac601ba2afc1d4d1adca45af161200052611fe05173ca9dc3f33d0e1c3975300d1dcdf114b9e9c305e83103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000470de4df820000'
  says: 'another account''s ticket pays the stored winner 0.02 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b73ca9dc3f33d0e1c3975300d1dcdf114b9e9c305e831611fe0527fa5f8cdbb000000000000000000000000742d35cc6634c0532925a3b844bc454e610000527f4438f44e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000470de4df82000073664a2f27c4b6a778c5fac601ba2afc1d4d1adca45af161200052611fe05173ca9dc3f33d0e1c3975300d1dcdf114b9e9c305e83103612020526040612000f3'
    '0xca9dc3f33d0e1c3975300d1dcdf114b9e9c305e8':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  fn: buyTicket(address)
  says: 'the code has buyTicket(address), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: winner
  call: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  fn: lastPlayer()(address)
  is: '0xca9dc3f33d0e1c3975300d1dcdf114b9e9c305e8'
  says: 'the last player, who won the round, is 0xca9dc3f3'
  for: [evidence-2, notes]
- id: jackpot
  call: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  fn: jackpot()(uint256)
  is: 20000000000000000
  says: 'the jackpot is 0.02 ETH'
  for: [evidence-2, whose, notes]
- id: over
  call: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  fn: remaining()(uint256)
  is: 0
  says: 'no blocks remain in the round: it is won'
  for: [evidence-2, notes]
- id: winner-code
  code: '0xca9dc3f33d0e1c3975300d1dcdf114b9e9c305e8'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4']
  is: 20000000000000000
  says: 'the contract holds 0.02 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  is: contract
  bytes: 2368
  says: 'the runtime code is 2,368 bytes'
  for: [notes]
- id: twin-size
  code: '0x33a683a7af55942220e4efec514da11b5dc47996'
  is: contract
  bytes: 2368
  says: 'the carded twin 0x33a683a7''s runtime code is also 2,368 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x33a683a7af55942220e4efec514da11b5dc47996'
  has: '5481565b6104f5600a54600160a060020a031681565b6104e3600e5481565b61'
  says: 'the twin''s code has this contract''s 32 bytes at offset 1,184'
  for: [notes]
- id: rollover
  bytecode: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  has: 'f15050600d8054600c8054909101905542600e55600a8054600160a060020a0319163317905543600b5530600160a060020a0316319055'
  says: 'after the send its result is dropped, the buyer becomes the last player and the whole balance is stored in slot 13'
  for: [what, justification, notes]
- id: jackpot-slot
  storage: '0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4'
  slot: 13
  is: 20000000000000000
  says: 'slot 13 holds the jackpot'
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
  note: "tools/verify_card.py, another model, from --prepare: send result dropped, buyer made lastPlayer, whole balance stored as jackpot (bytecode run, slot 13 = jackpot); push runs back it; the next round's winner takes it: funds-loss"
  claims: "eaff26a737f29803e1a5720b3e9e7efe505b971780e5555ecff538b6497386ad"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only contract.name and contract.code changed to the tool's Etherscan reading; the card's claims and checks are unchanged."
  claims: "edefe64f764be52c3f1052634565cd4c010b867802c779569bb54013a5c9b3b3"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name capitalization restored to the Etherscan reading; only contract.name changed."
  claims: "74ce506f0348165885f90e28a56191aefa39b9c998742f24ac068320760cdee3"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to 13 to match its copies list; checks pass at block 26,660,000."
  claims: "e8dd40a400e6919f13e7880e7e32012d96c0a5d64177138b08ff6f47f2646f87"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "1a94ad4f2e2aa360adeca721fd444c92a1c7c6bbf64ef11d126cf7d9b2db3ef8"
related: []
---

## What happens

LastIsMe is a 2016 lottery: the last buyer before a round runs out wins, and the next ticket buyer's transaction pays that winner the jackpot with send. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot rolls into the next round, which another player wins.

## Evidence

- [buyTicket](https://etherscan.io/address/0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4#code) pays the stored winner with an unchecked send in the next buyer's transaction, then hands the jackpot to the next round.
- [The contract](https://etherscan.io/address/0x664a2f27c4b6a778c5fac601ba2afc1d4d1adca4#code) holds 0.02 ETH; its round is won and the winner, 0xca9dc3f3, is paid only when someone buys the next ticket.

## Reviewer notes

### Mechanism

Etherscan's verified source: buyTicket (lines 70-112): when the round's blocks have run out, the next buyer's call sends the jackpot to lastPlayer (line 80) without checking the result, then makes the buyer lastPlayer and sets the jackpot to the whole balance (lines 83-85), so an unpaid jackpot rolls into the next round, which another player wins. The bytecode has it: after the send at offset 0x772 its result is dropped, the buyer becomes lastPlayer and the whole balance is stored as the jackpot (slot 13). A send to an account whose code needs more than 2,300 gas fails, the buyer's transaction succeeds, and the winner loses the jackpot. At the block: lastPlayer 0xca9dc3f3 (no code), jackpot 0.02 ETH, remaining 0, balance 0.02 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Same code as 0x33a683a7, already carded: both runtimes are 2,368 bytes and share the 32 bytes at offset 1,184; the full code hashes match at the block.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only set fees and lottery addresses.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: read again: left a candidate until the lead rules whether a jackpot that rolls to the next round is funds-loss (question added).
- 2026-12-22: #4529: re-rated funds-loss on the lead's ruling (08:29 on #4469, again at 10:55): a prize a coded winner can't take goes to other players.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
