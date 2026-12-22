---
id: contract-f6dffffe-stipend-locked-payout
format: 2
title: 'Over-the-counter desk pays buyers only when the seller confirms'
status: candidate
severity: INFORMATIONAL
justification: 'The seller''s or a manager''s call releases a trade, by transfer; a coded buyer blocks it and can''t claim the ETH.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf6dffffe632a181038336164c3426293f0942ff6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf6dffffe632a181038336164c3426293f0942ff6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 463
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Close every open trade before the buyer''s account takes code that refuses 2,300 gas; the buyer can''t release it itself.'
evidence_level: bytecode
checks:
- id: fn-4427f647
  bytecode: '0xf6dffffe632a181038336164c3426293f0942ff6'
  has: '0x634427f647'
  says: 'the managers'' payout function 0x4427f647'
  for: [notes]
- id: fn-sellerconfirm
  selector: '0xf6dffffe632a181038336164c3426293f0942ff6'
  fn: sellerConfirm(address)
  says: 'the seller''s sellerConfirm(address)'
  for: [what, evidence-1, justification]
- id: real
  tx: '0x1a644d7fa5abcc2a4c6f5d97b4979da2cc480d91e1644ebff1e3a75a299c7848'
  to: '0xf6dffffe632a181038336164c3426293f0942ff6'
  ok: true
  says: 'the real payout, in block 16,031,182'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xd07ad9618d56d4c77e9c97fe15eece4d018a6be6'
  data: '0x00000000'
  from: '0xd07ad9618d56d4c77e9c97fe15eece4d018a6be6'
  at: 16031181
  override:
    '0xd07ad9618d56d4c77e9c97fe15eece4d018a6be6':
      code: '0x36600557005b733d5fa1b223c5a0648b0d4e2398d4836fdcef015031611fe0527f28af46180000000000000000000000003d5fa1b223c5a0648b0d4e2398d4836f610000527fdcef015000000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073f6dffffe632a181038336164c3426293f0942ff65af161200052611fe051733d5fa1b223c5a0648b0d4e2398d4836fdcef01503103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'the seller''s confirmation pays the buyer 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xd07ad9618d56d4c77e9c97fe15eece4d018a6be6'
  data: '0x00000000'
  from: '0xd07ad9618d56d4c77e9c97fe15eece4d018a6be6'
  at: 16031181
  override:
    '0xd07ad9618d56d4c77e9c97fe15eece4d018a6be6':
      code: '0x36600557005b733d5fa1b223c5a0648b0d4e2398d4836fdcef015031611fe0527f28af46180000000000000000000000003d5fa1b223c5a0648b0d4e2398d4836f610000527fdcef015000000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073f6dffffe632a181038336164c3426293f0942ff65af161200052611fe051733d5fa1b223c5a0648b0d4e2398d4836fdcef01503103612020526040612000f3'
    '0x3d5fa1b223c5a0648b0d4e2398d4836fdcef0150':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf6dffffe632a181038336164c3426293f0942ff6']
  is: 171755020000000000
  says: 'the contract holds 0.1718 ETH'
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

Sellers put up ETH in this contract, buyers pay them outside it, and the seller then confirms, which releases the ETH to the buyer with transfer. If the buyer's account has code that can't take the 2,300-gas stipend, the confirmation reverts, and the buyer can't release the trade itself.

## Evidence

- [sellerConfirm](https://etherscan.io/address/0xf6dffffe632a181038336164c3426293f0942ff6#code) runs in the seller's transaction and pays the stored buyer with transfer, so a refusal reverts it.
- [The contract](https://etherscan.io/address/0xf6dffffe632a181038336164c3426293f0942ff6#code) holds 0.1718 ETH of its users' ETH. The replayed release was in block 16,031,182.

## Reviewer notes

### Mechanism

sellerConfirm(buyer), sent by the seller, pays the ETH of an open trade to the buyer it names with a CALL that carries the 2,300-gas stipend; a failure reverts it. 0x4427f647, only for listed managers, returns users' ETH the same way. With a buyer that can't be paid, the seller has the buyer's payment and the ETH stays in the contract until the order can be taken out again.

At the block: balance 0.1718 ETH. The replayed release was in block 16,031,182 (November 2022), and the last transaction was in block 16,038,897.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 16,031,182), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a release by the buyer: sent by the payee, the replayed calls reverted.

### Questions

- How much of the balance belongs to trades that are still open at the block?

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
