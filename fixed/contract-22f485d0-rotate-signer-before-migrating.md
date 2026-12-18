---
id: contract-22f485d0-rotate-signer-before-migrating
format: 2
title: Orion exchange atomic-swap claims stop if its matcher's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the matcher key's account takes real code; the live owner can then set a new matcher.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  code: bytecode
  code_url: https://etherscan.io/address/0x22f485d0e314e9e38b16da4f2992ad4cbf7585be#code
  proxy_of: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfcf5257b3174be3ba1f756b8febae134ff63caba'
value:
  usd: 613
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the matcher with owner function 0xfddf1b04 (passing its other settings' current values) before its
  account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007fbd6b0e72588751f7ffc25e8df2612c2655be77'
  says: the proxy runs implementation 0x7fbd6b0e
  for:
  - what
- id: claim-sel
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: claimAtomic(address,bytes,bytes)
  says: the implementation has claimAtomic
  for:
  - what
- id: claim-entry
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b34801561048c57600080fd5b5061024161049b36600461484f565b61106956
  says: claimAtomic's entry decodes its arguments and jumps to its body at 0x1069
  for:
  - evidence-1
  - what
- id: claim-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b60085460a6546040516386f2ba4b60e01b815260009273
  says: claimAtomic's body, with no caller check, loads the matcher (slot 8) and passes it to the library's claim
    function 0x86f2ba4b
  for:
  - action
  - evidence-1
  - what
- id: lib
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 4892c61505f8e7556ffdd3b660183f2679ce9601
  says: the implementation names the atomic-swap library it delegates to
  for:
  - evidence-1
  - what
- id: claim-hash
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 5b6000808a8a60405161021b929190611efb565b60405180910390209050600061024d60405180604001604052808f6001600160a01b0316815260200184815250610acc565b
  says: the library's claim hashes the secret and builds the claim message over the receiver and that hash
  for:
  - evidence-1
  - what
- id: claim-cmp
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 610b6f9050565b6001600160a01b0316146102c1
  says: the library recovers the claim signature and requires it to equal the matcher passed in, else E2
  for:
  - evidence-1
  - justification
  - what
- id: atom-ecr
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 60019060a0016020604051602081039080840390855afa
  says: the library calls the ecrecover precompile with gas(), no fixed amount
  for:
  - evidence-1
  - what
- id: matcher
  storage: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  slot: '0x8'
  is: '0x000000000000000000000001798e811c96ffe470e1fbdfa221e5391016eb014a'
  says: slot 8 holds the matcher 0x798e811c
  for:
  - justification
  - what
- id: matcher-code
  code: '0x798e811c96ffe470e1fbdfa221e5391016eb014a'
  is: empty
  says: the matcher key's account has no code today
  for:
  - notes
- id: matcher-nonce
  nonce: '0x798e811c96ffe470e1fbdfa221e5391016eb014a'
  is: 51
  says: the matcher has sent transactions
  for:
  - notes
- id: setter-sel
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63fddf1b0414610992
  says: the dispatcher routes function 0xfddf1b04 to its entry at 0x0992
  for:
  - action
  - evidence-2
- id: setter
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b611e6f6126a4565b600680546001600160a01b03199081166001600160a01b03978816179091556007805482169587169590951790945560088054851693861693909317909255
  says: function 0xfddf1b04 runs the owner check, then writes slots 6, 7 and 8 (the matcher)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-check
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b336126ad6114df565b6001600160a01b03161461125457
  says: the owner check requires the caller to equal the owner
  for:
  - action
  - evidence-2
- id: owner-slot
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b606d546001600160a01b0316
  says: the owner is read from slot 0x6d
  for:
  - evidence-2
- id: owner
  call: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  fn: owner()(address)
  is: '0x857851ee6e398651cb7c72462cc7ce2a94d8f1c6'
  says: the owner is 0x857851ee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x857851ee6e398651cb7c72462cc7ce2a94d8f1c6'
  is: 182
  says: the owner is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x857851ee6e398651cb7c72462cc7ce2a94d8f1c6'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: no-1271-impl
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - what
- id: no-1271-lib
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: last-claim
  tx: '0x56f578c0068cf525cf3be08b81150b3d1d15334775ebb5c5c6ac953831b19f21'
  to: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  ok: true
  says: a claimAtomic (0x62a3f4dd) sent to this address on 2024-08-29 succeeded
  for:
  - evidence-3
  - what
- id: last-claim-log
  logs: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  topic: '0xe4efc926785e8287f79fae88209e8625600f4493b87d12e6eff70d9eba5bc755'
  from: 20635072
  to: 20635072
  count: 2
  says: that block holds the address's two last AtomicClaimed events found
  for:
  - evidence-3
  - what
- id: setter-entry
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b34801561099e57600080fd5b506102416109ad366004614ea2565b611e6756
  says: 0xfddf1b04's entry decodes its arguments and jumps to its body at 0x1e67
  for:
  - action
  - evidence-2
- id: claim-balchange
  logs: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  topic: '0x2210a3e9136294756a7a989c32de6a75280c32dafeccc1280adcc9bb469f44a3'
  from: 20635072
  to: 20635072
  has: 0000000000000000000000003ca2070165b221fe655f27bfbbb814418d37844c0000000000000000000000000258f474786ddfd37abce6df6bbb1dd5dfc4434a0000000000000000000000000000000000000000000000000000000006117cf0
  says: 'the claim emitted BalanceChange(0x3ca2070c, ORN, 101,809,392): an exchange-balance credit'
  for:
  - evidence-3
- id: rcv-credit
  call: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  data: '0xd4fac45d0000000000000000000000000258f474786ddfd37abce6df6bbb1dd5dfc4434a0000000000000000000000003ca2070165b221fe655f27bfbbb814418d37844c'
  is: '0x0000000000000000000000000000000000000000000000000000000006117cf0'
  says: the claimant's ORN exchange balance is still exactly the claimed 1.018 ORN
  for:
  - whose
- id: matcher-credit
  call: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  data: '0xd4fac45d0000000000000000000000000258f474786ddfd37abce6df6bbb1dd5dfc4434a000000000000000000000000798e811c96ffe470e1fbdfa221e5391016eb014a'
  is: '0x000000000000000000000000000000000000000000000000000000031ca2ccde'
  says: the matcher holds 133.65 ORN on the exchange
  for:
  - whose
- id: orn-held
  call: '0x0258f474786ddfd37abce6df6bbb1dd5dfc4434a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  is: '44766217254'
  says: the proxy holds 447.66 ORN
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22f485d0-rot, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3 and what-1: a claim does not pay anything out. It credits the receiver''s exchange
    balance (BalanceChange, no token Transfer); 0x3ca2070c''s 1.018 ORN from the 2024-08-29 claim is still on the
    exchange. Say ''credits the locked swap to the receiver''s exchange balance'' in what-1, and in evidence-3 ''...
    was sent to this address and credited the receiver''s balance''.; whose: set value.whose = mixed. The held ORN
    backs the matcher 0x798e811c''s own 133.65 ORN exchange balance and users'' balanc (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Orion exchange claimAtomic): crediting a locked swap to the receiver needs
    the stored matcher''s ECDSA signature (no ERC-1271), anyone submits; no owner or operator function does the
    same claim; the live owner can replace the matcher; last claim found 2024-08-29; exchange balances of the matcher
    and users (mixed). INFORMATIONAL PQ-17, liveness, candidate. Refuter''s what-1, evidence-3, action and whose
    fixes applied by the reader with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

This Orion exchange credits a locked atomic swap to the receiver's exchange balance when anyone submits its secret and the stored matcher's signature; last claim found 2024-08-29. If the matcher's account takes real code, claims fail until the owner sets a new matcher; EIP-7702 delegations work.

## Evidence

- The [implementation](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) hands the stored matcher to its claim library, with no caller check; the recovered signer must equal it.
- Its owner-only [function 0xfddf1b04](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) rewrites the matcher slot; the owner is a live account without code.
- [The last claim found](https://etherscan.io/tx/0x56f578c0068cf525cf3be08b81150b3d1d15334775ebb5c5c6ac953831b19f21), on 2024-08-29, was sent to this address and credited the receiver's exchange balance.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode. The proxy runs 0x7fbd6b0e72588751f7ffc25e8df2612c2655be77 (since block 21,000,763). claimAtomic (0x62a3f4dd, body 0x1069) has no caller check: it loads slot 8 (matcher 0x798e811c96ffe470e1fbdfa221e5391016eb014a) and delegatecalls library 0x4892c61505f8e7556ffdd3b660183f2679ce9601 (0x86f2ba4b). The library hashes the secret, builds the claim hash over receiver and secret hash, recovers the matcher's signature (staticcall to 0x01, gas()) and requires it to equal the matcher (E2), then requires the lock to exist and be unused, marks it used and credits the receiver. Under EIP-8151 a matcher account with real code recovers nothing, so every claim reverts. Function 0xfddf1b04 (body 0x1e67) runs the owner check (caller equals slot 0x6d, owner() 0x857851ee6e398651cb7c72462cc7ce2a94d8f1c6, no code, nonce 182), then writes slots 6, 7, 8 and 0xa2. The matcher is also the caller key of 0x1ef3b8c1, 0x253d73a8 and 0xa9d5ec76 (caller equals slot 8); none recovers the matcher or pays a lock to a receiver, so the matcher cannot do a claim directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the automation exception: claimAtomic is the receiver's act, sent by anyone; no matcher-only or open function pays a lock to its receiver without the matcher's signature (refundAtomic 0x6628b464 is the lock's other exit).
- Ruled out: a rated signature-rechecked issue: the live owner can install a new matcher, which can re-sign a pending claim without anyone migrating.
- Ruled out: ERC-1271 for a matcher with code: 0x1626ba7e and 0x20c13b0b are absent from the implementation and the library.
- Ruled out: fixed gas: the library's staticcall to 0x01 passes gas().
- Ruled out: redeem orders and order checks compare recoveries with the order's sender or user: separate cards contract-22f485d0-signed-shortcut-lost and libvalidator-22f485d0-entry-by-own-signature-only.
- Ruled out: use: AtomicClaimed logs (topic 0xe4efc926), 2,000-block windows, 20,636,762 to 26,438,999: none after block 20,635,072, whose two claims (0x2a3b2cd6, 0x56f578c0 at index 140) used the previous implementation and the same matcher. Since the upgrade at 21,000,763 the proxy logged no event. It holds $613, so it is not dropped as unused.
- Ruled out: whose: the holdings back users' exchange balances, shown only by the exchange's logs; left unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
