---
id: pipot-ee52d05a-stipend-locked-payout
format: 2
title: 'PIPOT pays its winners only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner''s call pays the winners, by transfer; one coded winner makes it revert, and none can claim.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee52d05a2351151beabedb7a9e38cc1a2095a8ce"
  name: "PIPOT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee52d05a2351151beabedb7a9e38cc1a2095a8ce#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6"
value:
  usd: 240
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xee52d05a2351151beabedb7a9e38cc1a2095a8ce'
  file: PIPOT.sol
  line: 197
  has: 'orders[game][betPrice].push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xee52d05a2351151beabedb7a9e38cc1a2095a8ce'
  file: PIPOT.sol
  line: 233
  has: 'orders[game][winPrice][i].transfer(toPlayer);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x11e41a1bf35aa9175c181913e7fb09cfe6100848c2b29e863d1b5c7bb45c26f1'
  to: '0xee52d05a2351151beabedb7a9e38cc1a2095a8ce'
  ok: true
  says: 'the real payout, in block 6,734,615'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6'
  data: '0x00000000'
  from: '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6'
  at: 6734614
  override:
    '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6':
      code: '0x3415600657005b73498ccc04796f88719fef1f37cda5b72c0cf4863731611fe0527f95805dad00000000000000000000000000000000000000000000000000000000610000527f0000159e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073ee52d05a2351151beabedb7a9e38cc1a2095a8ce5af161200052611fe05173498ccc04796f88719fef1f37cda5b72c0cf486373103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000ea7aa67b2d00000'
  says: 'the owner''s start pays a winner 1.056 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6'
  data: '0x00000000'
  from: '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6'
  at: 6734614
  override:
    '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6':
      code: '0x3415600657005b73498ccc04796f88719fef1f37cda5b72c0cf4863731611fe0527f95805dad00000000000000000000000000000000000000000000000000000000610000527f0000159e00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073ee52d05a2351151beabedb7a9e38cc1a2095a8ce5af161200052611fe05173498ccc04796f88719fef1f37cda5b72c0cf486373103612020526040612000f3'
    '0x498ccc04796f88719fef1f37cda5b72c0cf48637':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  call: '0xee52d05a2351151beabedb7a9e38cc1a2095a8ce'
  fn: owner()(address)
  is: '0xb7cc6c9fcb6e272e2959101571e3ed005ddc68c6'
  says: 'the owner is 0xb7cc6c9f'
  for: [justification, evidence-1, notes]
- id: active
  call: '0xee52d05a2351151beabedb7a9e38cc1a2095a8ce'
  fn: isActive()(bool)
  is: true
  says: 'tickets are on sale'
  for: [evidence-2, notes]
- id: price
  call: '0xee52d05a2351151beabedb7a9e38cc1a2095a8ce'
  fn: ticketPrice()(uint256)
  is: 120000000000000000
  says: 'a ticket costs 0.12 ETH'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xee52d05a2351151beabedb7a9e38cc1a2095a8ce']
  is: 160000000000000000
  says: 'the contract holds 0.16 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: start is onlyOwner and pays each matching player by transfer (233); one refusal reverts all; no withdraw function; push runs back it"
  claims: "52ddd98ba5ce83ef13e49d4ad97664e64a276ae5666932477d5840ef9e45f8ef"
related: []
---

## What happens

PIPOT sells tickets that guess a price, and its owner's start call names the winning price and pays every matching player with transfer. If one winner's account has code that can't take the 2,300-gas stipend, the call reverts, and no winner can claim its share.

## Evidence

- [start](https://etherscan.io/address/0xee52d05a2351151beabedb7a9e38cc1a2095a8ce#code) is for the owner alone; it pays each stored winner with transfer, so one refusal reverts the call for all of them.
- [The contract](https://etherscan.io/address/0xee52d05a2351151beabedb7a9e38cc1a2095a8ce#code) holds 0.16 ETH and still sells tickets at 0.12 ETH. No function withdraws the ETH.

## Reviewer notes

### Mechanism

buyTicket stores msg.sender under the price it guesses (line 197). start(winPrice), only for the owner, splits the round's jackpot among the players who guessed that price (line 233) and opens the next round. A refusal reverts the call; the owner could only name another price.

At the block: balance 0.16 ETH, ticket sales open (isActive). Dormant: the owner has to close a round. The replayed payout was in block 6,734,615 (November 2018).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 6,734,615), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.
- Ruled out: an owner rescue: no function withdraws the ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
