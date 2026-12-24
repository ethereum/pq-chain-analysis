---
id: lottery1eth-a64ea5cf-stipend-locked-payout
format: 2
title: 'Lottery1ETH pays winners only by sends that a later caller triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s call draws and pays by unchecked send; a coded winner gets nothing and the rest goes to the owner.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354"
  name: "Lottery1ETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x446b9bc432efe4f4b5dc318b9cc353b6dd815db0"
value:
  usd: 285
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  file: Lottery1ETH.sol
  line: 298
  has: 'players.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  file: Lottery1ETH.sol
  line: 367
  has: 'address(uint160(players[winnerIdx])).send(brilliant[1]);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: players
  call: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  fn: amountOfPlayers()(uint256)
  is: 19
  says: '19 tickets of the round are sold'
  for: [evidence-2, notes]
- id: limit
  call: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  fn: limit()(uint256)
  is: 100
  says: 'a round has 100 tickets'
  for: [evidence-2, notes]
- id: price
  call: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  fn: PRICE()(uint256)
  is: 10000000000000000
  says: 'a ticket costs 0.01 ETH'
  for: [evidence-2, notes]
- id: owner
  call: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  fn: owner()(address)
  is: '0x446b9bc432efe4f4b5dc318b9cc353b6dd815db0'
  says: 'the owner is 0x446b9bc4'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354']
  is: 190000000000000000
  says: 'the contract holds 0.19 ETH'
  for: [evidence-2, whose, notes]
- id: fee
  source: '0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354'
  file: Lottery1ETH.sol
  line: 382
  has: 'address(uint160(owner)).send(fee);'
  says: 'what is left after the draw, a skipped prize included, goes to the owner in the same call'
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: the draw pays winners by unchecked send (336-367) and sends the rest to the owner (382), so a skipped prize is lost to the owner: funds-loss"
  claims: "a98104d69a2b4d1b4c523ed49fa3e3a709f8206724885cf0fa46c5e260580c1d"
related: []
---

## What happens

Lottery1ETH sells 100 tickets a round. A later call by anyone draws the winners and pays them with send. If a winner's account has code that can't take the 2,300-gas stipend, the draw goes on without it, and what is left, its prize included, goes to the owner in the same call.

## Evidence

- [The fallback](https://etherscan.io/address/0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354#code) draws a full round for any caller, pays each winner with an unchecked send and sends the rest to the owner.
- [The contract](https://etherscan.io/address/0xa64ea5cf5a9f6649bfc78d695aa15ef3da757354#code) holds 0.19 ETH: 19 of 100 tickets of the open round, at 0.01 ETH. The owner can also withdraw it all.

## Reviewer notes

### Mechanism

buyTicket stores msg.sender (line 298). When 100 tickets are sold a future block is fixed, and after it any account's call runs drawing(): ten winners get 0.02 ETH, two or fewer 0.05 ETH, and one the main prize (line 367), all by send without looking at the result; the remaining balance is then sent to the owner as a fee (line 382), so a prize a coded winner can't take goes to the owner. A winner that sends the drawing call itself, with its delegate warm, may still be paid; anyone else's call does not warm it, and that caller gets its gas refunded (line 378).

The owner's path: withdraw(), only the owner 0x446b9bc4, sends the balance to the owner and clears the round. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: 19 players, not paused, balance 0.19 ETH. Dormant: 81 more tickets must be sold; the last one was sold in block 25,088,227. The last draw was in block 22,384,475.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: replaying a draw picks other winners, because it uses block hashes. The payout was read in the source.
- Ruled out: a claim only the winner can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: impact funds-locked to funds-loss, by the lead's ruling of 07:08 on #4460: a prize a coded winner can't take goes to the owner in the same call (line 382).
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 19 accounts are owed or hold value; no refused account is established at 26,699,774.
