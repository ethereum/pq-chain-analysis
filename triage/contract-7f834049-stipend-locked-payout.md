---
id: contract-7f834049-stipend-locked-payout
format: 2
title: 'Escrow pays a deal out only by a transfer that its other parties send'
status: candidate
severity: INFORMATIONAL
justification: 'Only the payer or the arbiter can release a deal to its payee, by transfer; a coded payee''s release reverts.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7f83404916beadc9e85a5f3ee280700ce96f3e47"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7f83404916beadc9e85a5f3ee280700ce96f3e47#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xab7bee56c164ac8cf4288e5bb29ffc47a4658d75"
value:
  usd: 337
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an account that is due an escrow payout free of code that can''t take 2,300 gas; no function changes the payee.'
evidence_level: bytecode
checks:
- id: fn-e709361a
  bytecode: '0x7f83404916beadc9e85a5f3ee280700ce96f3e47'
  has: '0x63e709361a'
  says: 'the arbiter''s release function 0xe709361a'
  for: [what, evidence-1, justification]
- id: fn-f14fcbc8
  bytecode: '0x7f83404916beadc9e85a5f3ee280700ce96f3e47'
  has: '0x63f14fcbc8'
  says: 'the payer''s release function 0xf14fcbc8'
  for: [what, evidence-1, justification]
- id: fn-cfb13928
  bytecode: '0x7f83404916beadc9e85a5f3ee280700ce96f3e47'
  has: '0x63cfb13928'
  says: 'the payee''s function 0xcfb13928, which refunds the payer'
  for: [what, notes]
- id: push-plain
  call: '0x327190a4e3460ae58e5c13b5e7629e2126f14458'
  data: '0x00000000'
  from: '0x327190a4e3460ae58e5c13b5e7629e2126f14458'
  override:
    '0x327190a4e3460ae58e5c13b5e7629e2126f14458':
      code: '0x3415600657005b73a78235cc3d3c2d606fd4202209826986f155a45431611fe0527fe709361a53e458f7f07181f2fb2f97683118606b9291a0269e74b2de1160ddb9610000527fc1a9a8cc00000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000737f83404916beadc9e85a5f3ee280700ce96f3e475af161200052611fe05173a78235cc3d3c2d606fd4202209826986f155a4543103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001d044c4833f8000'
  says: 'the arbiter''s release pays the deal''s payee 0.1307 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x327190a4e3460ae58e5c13b5e7629e2126f14458'
  data: '0x00000000'
  from: '0x327190a4e3460ae58e5c13b5e7629e2126f14458'
  override:
    '0x327190a4e3460ae58e5c13b5e7629e2126f14458':
      code: '0x3415600657005b73a78235cc3d3c2d606fd4202209826986f155a45431611fe0527fe709361a53e458f7f07181f2fb2f97683118606b9291a0269e74b2de1160ddb9610000527fc1a9a8cc00000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000737f83404916beadc9e85a5f3ee280700ce96f3e475af161200052611fe05173a78235cc3d3c2d606fd4202209826986f155a4543103612020526040612000f3'
    '0xa78235cc3d3c2d606fd4202209826986f155a454':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: deal
  call: '0x7f83404916beadc9e85a5f3ee280700ce96f3e47'
  data: '0x3d4dff7b53e458f7f07181f2fb2f97683118606b9291a0269e74b2de1160ddb9c1a9a8cc'
  is: '0x00000000000000000000000000000000000000000000000001d044c4833f8000000000000000000000000000f80f3e4e138ac1831db3e7262ead1c353d256f2d000000000000000000000000a78235cc3d3c2d606fd4202209826986f155a454'
  says: 'the deal holds 0.13068 ETH between 0xf80f3e4e and 0xa78235cc'
  for: [evidence-2, whose, notes]
- id: owner
  storage: '0x7f83404916beadc9e85a5f3ee280700ce96f3e47'
  slot: '0x0'
  is: '0x000000000000000000000000ab7bee56c164ac8cf4288e5bb29ffc47a4658d75'
  says: 'the owner is 0xab7bee56'
  for: [notes]
- id: payee-code
  code: '0xa78235cc3d3c2d606fd4202209826986f155a454'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7f83404916beadc9e85a5f3ee280700ce96f3e47']
  is: 224636038600000000
  says: 'the contract holds 0.2246 ETH'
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

This escrow holds a payer's ETH for a named payee, and only the payer or the arbiter can release it, with transfer. If the payee's account has code that can't take the 2,300-gas stipend, the release reverts. The payee can only send the ETH back to the payer.

## Evidence

- [The release functions](https://etherscan.io/address/0x7f83404916beadc9e85a5f3ee280700ce96f3e47#code) accept only the payer or the arbiter and pay the deal's stored payee with transfer.
- [The contract](https://etherscan.io/address/0x7f83404916beadc9e85a5f3ee280700ce96f3e47#code) holds 0.2246 ETH in five open deals. The largest is 0.1307 ETH for 0xa78235cc, which the arbiter 0x327190a4 can release.

## Reviewer notes

### Mechanism

0x7f8698e6(id, payee, arbiter) stores a deal: msg.sender as payer, the payee, the arbiter and the ETH. 0xf14fcbc8(id), payer only, and 0xe709361a(id), arbiter only, pay the payee; 0xcfb13928(id), payee only, and 0x2e5eed4a(id), arbiter only, pay the payer back. Each clears the deal and pays with a CALL that carries the 2,300-gas stipend; a failure reverts all of it. A coded payer can't be paid back either.

The owner's path: 0x83197ef0 and 0xf5074f41, only the owner 0xab7bee56, destroy the contract and send its whole balance to the owner or to an address it names. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.2246 ETH, five open deals (0.02, 0.004, 0.02, 0.1307 and 0.05 ETH). The payee of the largest is 0xa78235cc (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the payee can make: none; the payee's one function returns the ETH to the payer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
