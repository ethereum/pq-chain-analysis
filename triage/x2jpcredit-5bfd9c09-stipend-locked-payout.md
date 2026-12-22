---
id: x2jpcredit-5bfd9c09-stipend-locked-payout
format: 2
title: 'Second deposit queue pays only by sends that anyone can trigger'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may pay the queue and loses nothing if a send fails; a coded depositor''s payout is marked paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0"
  name: "x2jpCredit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x14584576c3c55c70cd55c73a20bd730fd10bd070"
value:
  usd: 1484
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued depositor''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: fn-payout
  bytecode: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  has: '0x639a76c4b2'
  says: 'the code has the selector 0x9a76c4b2'
  for: [what, notes]
- id: real
  tx: '0xac0aa336ba116f9d450f9c72f74d28862c8156313ab77f29f8c8460daebe7f7c'
  to: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  ok: true
  says: 'the real payout, in block 8,421,234'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x12bce5a3716cc7f4988f6bba6a3611509c144cfc'
  data: '0x00000000'
  from: '0x12bce5a3716cc7f4988f6bba6a3611509c144cfc'
  at: 8421233
  override:
    '0x12bce5a3716cc7f4988f6bba6a3611509c144cfc':
      code: '0x3415600657005b734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c331611fe0527f0000000000000000000000000000000000000000000000000000000000000000610000526000600061001460007f000000000000000000000000000000000000000000000000002386f26fc10000735bfd9c09e937095677ed8b9d9fd37a211aa731b05af161200052611fe051734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c33103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001434c04928f8000'
  says: 'a third party''s call pays the queued depositor 0.091 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x12bce5a3716cc7f4988f6bba6a3611509c144cfc'
  data: '0x00000000'
  from: '0x12bce5a3716cc7f4988f6bba6a3611509c144cfc'
  at: 8421233
  override:
    '0x12bce5a3716cc7f4988f6bba6a3611509c144cfc':
      code: '0x3415600657005b734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c331611fe0527f0000000000000000000000000000000000000000000000000000000000000000610000526000600061001460007f000000000000000000000000000000000000000000000000002386f26fc10000735bfd9c09e937095677ed8b9d9fd37a211aa731b05af161200052611fe051734fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c33103612020526040612000f3'
    '0x4fcc1eaa0baedd2b9e117f45e6e6f8b551dc82c3':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: next
  storage: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one deposit has been paid'
  for: [evidence-2, notes]
- id: count
  storage: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'one deposit has been made'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0']
  is: 990000000000000000
  says: 'the contract holds 0.99 ETH'
  for: [evidence-2, whose, notes]
- id: addjp
  selector: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: addJP(address)
  says: '0x9a76c4b2 is addJP(address), which adds a credit and to the jackpot'
  for: [notes]
- id: src-send
  source: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  file: x2jpCredit.sol
  line: 320
  has: 'deposits[i].depositor.send(deposits[i].payout);'
  says: 'payDeposits pays each due deposit by an unchecked send'
  for: [notes]
- id: src-sweep
  source: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  file: x2jpCredit.sol
  line: 341
  has: 'owner.transfer(address(this).balance - weiAmount);'
  says: 'the jackpot payout sends the rest of the balance to the owner'
  for: [notes]
- id: paused
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: paused()(bool)
  is: true
  says: 'deposits are paused; a new one is refunded'
  for: [evidence-2, notes]
- id: jackpot
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: jackpotAmount()(uint256)
  is: 990000000000000000
  says: 'the whole 0.99 ETH is counted as the jackpot'
  for: [evidence-2, notes]
- id: last-payout
  call: '0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0'
  fn: lastPayoutTime()(uint256)
  is: 1566760558
  says: 'the last payout time is in August 2019, long past the 300-second winner period'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract lines up deposits for a fixed return, and anyone can call its payout function, which pays the due deposits in order with send. If a depositor's account has code that can't take the 2,300-gas stipend, its payout is marked as paid and stays in the contract.

## Evidence

- [The payout function](https://etherscan.io/address/0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0#code) is open to anyone; it pays the due deposits with an unchecked send and moves on either way.
- [The contract](https://etherscan.io/address/0x5bfd9c09e937095677ed8b9d9fd37a211aa731b0#code) holds 0.99 ETH. All of it is counted as the jackpot; its one deposit was paid in block 8,421,234, and new deposits are paused.

## Reviewer notes

### Mechanism

The fallback takes deposits of 0.01 ETH each and runs payDeposits, which anyone may also call; it marks each due deposit as paid and sends its payout by an unchecked send (line 320). addJP(address) (0x9a76c4b2) adds a credit and grows the jackpot. In the executed call a refusal did not stop the queue: the call succeeded and the coded depositor got nothing. So a refusal costs the depositor its own payout and does not block those behind it, unlike the other contracts of the same ruling.

The depositor can make the call itself as long as its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first.

Contract 0x4e4c2801 runs a later version with the same functions and has a card of its own. At the block: one deposit, paid, balance 0.99 ETH. Deposits are paused (paused() is true), so a new one is refunded until the owner calls start().

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source, x2jpCredit.sol.
- Executed as a read-only call on the state before a real payout (block 8,421,234), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim that pays the depositor alone: none in the code.

### Questions

- The 0.99 ETH is all jackpotAmount, and the jackpot payout's condition holds at the block: anyone's empty call to the fallback sends it by an unchecked send to deposits[0]'s depositor 0x4fcc1eaa (line 338), and the same call sends the rest of the balance to the owner (line 341). So if that account's code refuses the stipend, the jackpot goes to the owner instead of staying here. Should What happens describe this jackpot payout, rather than the deposit queue?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4460: the notes are corrected to the verified source (the selector is addJP, deposits are paused); kept a candidate with the question above.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
