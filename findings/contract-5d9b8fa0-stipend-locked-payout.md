---
id: contract-5d9b8fa0-stipend-locked-payout
format: 2
title: 'LastIsMe pays a round''s winner only by a send the next buyer triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next ticket buyer pays the winner by unchecked send; a coded winner''s jackpot rolls into the next round.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5d9b8fa00c16bcafae47deed872e919c8f6535bf"
  name: LastIsMe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d9b8fa00c16bcafae47deed872e919c8f6535bf#code
  proxy_of:
  copies: 2
  family: '0x3a6098e5557b82ac610873e23f3951bfbf00e23c05aa62990fafedfc5da2bf65'
  upgradeable: "no"
  admin: "0x7ac328ebda09d27098e2c40d18bb9c39cb95bc34"
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep a winning account free of code that can''t take 2,300 gas until its jackpot is paid; only the next purchase pays it.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b731fbb2d5aa97e5ffde30058223a7a324538db3f4531611fe0527fa5f8cdbb000000000000000000000000742d35cc6634c0532925a3b844bc454e610000527f4438f44e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000002386f26fc10000735d9b8fa00c16bcafae47deed872e919c8f6535bf5af161200052611fe051731fbb2d5aa97e5ffde30058223a7a324538db3f453103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'another account''s ticket pays the stored winner 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b731fbb2d5aa97e5ffde30058223a7a324538db3f4531611fe0527fa5f8cdbb000000000000000000000000742d35cc6634c0532925a3b844bc454e610000527f4438f44e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000002386f26fc10000735d9b8fa00c16bcafae47deed872e919c8f6535bf5af161200052611fe051731fbb2d5aa97e5ffde30058223a7a324538db3f453103612020526040612000f3'
    '0x1fbb2d5aa97e5ffde30058223a7a324538db3f45':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: entry
  selector: '0x5d9b8fa00c16bcafae47deed872e919c8f6535bf'
  fn: buyTicket(address)
  says: 'the code has buyTicket(address), the function that queues and pays'
  for: [what, evidence-1, justification, action]
- id: winner
  call: '0x5d9b8fa00c16bcafae47deed872e919c8f6535bf'
  fn: lastPlayer()(address)
  is: '0x1fbb2d5aa97e5ffde30058223a7a324538db3f45'
  says: 'the last player, who won the round, is 0x1fbb2d5a'
  for: [evidence-2, notes]
- id: jackpot
  call: '0x5d9b8fa00c16bcafae47deed872e919c8f6535bf'
  fn: jackpot()(uint256)
  is: 10000000000000000
  says: 'the jackpot is 0.01 ETH'
  for: [evidence-2, whose, notes]
- id: over
  call: '0x5d9b8fa00c16bcafae47deed872e919c8f6535bf'
  fn: remaining()(uint256)
  is: 0
  says: 'no blocks remain in the round: it is won'
  for: [evidence-2, notes]
- id: winner-code
  code: '0x1fbb2d5aa97e5ffde30058223a7a324538db3f45'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5d9b8fa00c16bcafae47deed872e919c8f6535bf']
  is: 10000000000000000
  says: 'the contract holds 0.01 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: buyTicket pays the stored winner by unchecked send and rolls an unpaid jackpot into the next round; the push run pays 0.01 ETH at the block."
  claims: "9ba2d6ff99f836cbf6bda38a6ad42bd706a75958142fb4a540b42d7345e1929e"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTicket sends the jackpot (slot 0x0d) to lastPlayer with the stipend and ignores the result (code at 1907), then sets jackpot to the balance; push-plain/push-coded re-ran ok"
  claims: "9f4f9b810565856bff6918efcb63ee99bf42572c81e717818984496d10b1ca3c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "d764677096e3fd644739b5f5f1d877d358b9dff7260041166daf60561e4778ed"
related: []
---

## What happens

LastIsMe is a 2016 lottery: the last buyer before a round runs out wins, and the next ticket buyer's transaction pays that winner the jackpot with send. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot rolls into the next round for another player.

## Evidence

- [buyTicket](https://etherscan.io/address/0x5d9b8fa00c16bcafae47deed872e919c8f6535bf#code) pays the stored winner with an unchecked send in the next buyer's transaction, then hands the jackpot to the next round.
- [The contract](https://etherscan.io/address/0x5d9b8fa00c16bcafae47deed872e919c8f6535bf#code) holds 0.01 ETH; its round is won and the winner, 0x1fbb2d5a, is paid only when someone buys the next ticket.

## Reviewer notes

### Mechanism

Etherscan's verified source: buyTicket (lines 70-112): when the round's blocks have run out, the next buyer's call sends the jackpot to lastPlayer (line 80) without checking the result, then makes the buyer lastPlayer and sets the jackpot to the whole balance (lines 83-85), so an unpaid jackpot rolls into the next round. A send to an account whose code cannot take the 2,300-gas stipend fails, the buyer's transaction succeeds, and the jackpot stays in the balance for the next round. The winner can send the next buyTicket itself; its account is then warm, and a receive that fits the stipend once warm is paid, at the price of a new ticket. At the block: lastPlayer 0x1fbb2d5a (no code), jackpot 0.01 ETH, remaining 0, balance 0.01 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Source: Etherscan shows verified source; Sourcify and Routescan have none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: the owner can only set fees and lottery addresses.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: impact funds-locked to funds-loss by the lead's ruling of 10:55 on #4469 (the unpaid jackpot rolls into the next round); confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
