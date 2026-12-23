---
id: contract-c0eeacb4-stipend-locked-payout
format: 2
title: 'Dice game drops an expired bet''s refund when the bettor''s code refuses it'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; if the bettor has code, the refund is only logged and it is lost.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc0eeacb4b90250a8bd2167376d38cbe353f7e963"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc0eeacb4b90250a8bd2167376d38cbe353f7e963#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 29
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: bytecode
checks:
- id: fn-d7260cba
  bytecode: '0xc0eeacb4b90250a8bd2167376d38cbe353f7e963'
  has: '0x63d7260cba'
  says: 'the refund function refundGame(uint256)'
  for: [what, evidence-1, justification]
- id: fn-c1075329
  bytecode: '0xc0eeacb4b90250a8bd2167376d38cbe353f7e963'
  has: '0x63c1075329'
  says: 'withdrawFunds(address,uint256)'
  for: [notes]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73caf4b222dbaa0bb82f44b52900f859298f8cb8c931611fe0527fd7260cbab9860f4c0b04d89f6da654c98045917bc1a47fbc5f2202dde4f47b7a610000527f6c27586100000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073c0eeacb4b90250a8bd2167376d38cbe353f7e9635af161200052611fe05173caf4b222dbaa0bb82f44b52900f859298f8cb8c93103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73caf4b222dbaa0bb82f44b52900f859298f8cb8c931611fe0527fd7260cbab9860f4c0b04d89f6da654c98045917bc1a47fbc5f2202dde4f47b7a610000527f6c27586100000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073c0eeacb4b90250a8bd2167376d38cbe353f7e9635af161200052611fe05173caf4b222dbaa0bb82f44b52900f859298f8cb8c93103612020526040612000f3'
    '0xcaf4b222dbaa0bb82f44b52900f859298f8cb8c9':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xcaf4b222dbaa0bb82f44b52900f859298f8cb8c9'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc0eeacb4b90250a8bd2167376d38cbe353f7e963']
  is: 19408895955609056
  says: 'the contract holds 0.0194 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This dice game takes bets that the house settles. Once a bet has expired, anyone can call refundGame, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes and the stake is no longer owed.

## Evidence

- [refundGame](https://etherscan.io/address/0xc0eeacb4b90250a8bd2167376d38cbe353f7e963#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0xc0eeacb4b90250a8bd2167376d38cbe353f7e963#code) holds 0.0194 ETH. One expired bet can be refunded now: 0.01 ETH to 0xcaf4b222.

## Reviewer notes

### Mechanism

The code follows the dice2.win game. refundGame(uint256) (0xd7260cba) has no check of the caller in the decompiled code: for a stored bet more than 250 blocks old it sets the amount to 0, lowers the ETH set aside for bets and pays the stored bettor with a CALL that carries the 2,300-gas stipend. A failure is only logged; nothing keeps the debt.

At the block: balance 0.0194 ETH. The refundable bets were found by listing every bet in the contract's transactions that was neither settled nor refunded, and running the refund of each at the block: a bet of 0.01 ETH. The simulated bet was placed in block 6,690,431 by 0xcaf4b222dbaa0bb82f44b52900f859298f8cb8c9 (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The contract's last transaction before the scan was in block 8,212,423: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can refund its expired bets, and a refused refund is not kept.
