---
id: contract-d4001a2b-fixed-signer
format: 2
title: 'PrimaBlock pool: its operator key is set once by the factory'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  code: bytecode
  code_url: https://etherscan.io/address/0xd4001a2bee20bcad4775d47499a3fc3516e93a08#code
  copies: 87
  family: 'b97a87082eb1f85c6e54f7983136cb75'
value:
  usd: 2637
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Holder of 0xaa0afc85: sign any needed pool transfers or admin calls before moving that account to real
  code.'
evidence_level: bytecode
checks:
- id: signer
  storage: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  slot: '0x14'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the pool stores the operator key that its signed functions compare with
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signereoa
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the operator key is a plain key account
  for:
  - justification
- id: signernonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: the operator key has sent transactions
  for:
  - action
- id: factory
  storage: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  slot: '0x17'
  is: '0x00000000000000000000000023c4af28b3f1e519cc6b8e981f88a74d5959ca56'
  says: the only caller allowed to replace the signer is the factory
  for:
  - justification
  - what
- id: state
  storage: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the pool is in state 2
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  is: '1461250000000000000'
  says: the pool holds 1.46125 ETH
  for:
  - what
  - whose
- id: factorycode
  bytecode: '0x23c4af28b3f1e519cc6b8e981f88a74d5959ca56'
  has: 1bb1850e
  says: the factory's entry is createPool
  for:
  - justification
- id: owed
  storage: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  slot: '0x11'
  is: '0x000000000000000000000000000000000000000000000000144767220a0a2000'
  says: the pool records 1.46125 ETH, its whole balance, in slot 0x11
  for:
  - what
  - whose
- id: fees-key
  call: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key runs the fee withdrawal 0x12d7e533 by a direct call
  for:
  - evidence-1
  - what
  - whose
- id: fees-other
  call: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts: true
  says: another caller cannot
  for:
  - evidence-1
  - what
- id: pay
  call: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  data: '0xfffe58a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2c96f1d7eacca955bf628b9f554828bb412a26b'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: the investor payout runs from any caller with no signature
  for:
  - what
- id: deposit
  tx: '0x3218fb6bc1f4d863e277a5201c2f486c62feaf39fbded3789c5e2ca5ee921c96'
  to: '0xd4001a2bee20bcad4775d47499a3fc3516e93a08'
  ok: true
  says: an investor deposited with a call the key signed
  for:
  - evidence-2
- id: tsig
  bytecode: '0xb380e09911e8694d193514cabfeae4074e41b308'
  has: 6c324928
  says: the library has the operator-signed transfer entry
  for:
  - what
- id: no1271
  bytecode: '0xb380e09911e8694d193514cabfeae4074e41b308'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the library
  for:
  - notes
- id: "who-sends"
  tx: "0x3218fb6bc1f4d863e277a5201c2f486c62feaf39fbded3789c5e2ca5ee921c96"
  to: "0xd4001a2bee20bcad4775d47499a3fc3516e93a08"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d4001a2b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified PrimaBlock pool: operator key 0xaa0afc85 is set only by the factory at creation; if it
    takes real code only its signed steps stop; it still moves the 1.46 ETH (the operator''s 0.5% fee) to the fee
    contract by direct call 0x12d7e533: liveness, whose operator. Moved to fixed-signer, PQ-17, INFORMATIONAL. Refuter
    agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: library compares signature to slot-0x14 key 0xaa0afc85 (bytecode), only factory sets it on new pools; state 2, 1.46 ETH fee moves by key direct call, payout 0xfffe58a2 unsigned; key no code; admins lose, unfixed third-party"
  claims: "9222ff56e6b723d2b522ceaee718cff532ed1f7c276726cf63596206a8887e6f"
related: []
---

## What happens

This finished pool's signed transfers and admin call need one stored key's ECDSA signature. If that key's account takes real code, they stop for good and pool admins can't make it vouch. The key still moves the 1.46 ETH of fees by a direct call, and payouts need no signature.

## Evidence

- [Pool](https://etherscan.io/address/0xd4001a2bee20bcad4775d47499a3fc3516e93a08#code): stores key 0xaa0afc85 in slot 0x14; only the key runs 0x12d7e533 directly.
- [Deposit](https://etherscan.io/tx/0x3218fb6bc1f4d863e277a5201c2f486c62feaf39fbded3789c5e2ca5ee921c96): an investor paid in with a key-signed call.

## Reviewer notes

### Mechanism

The pool delegatecalls library 0xb380e099, whose signed entries (0x13347323, 0x6c324928 and signature branches of 0x148b9557 and others) recover a signature and compare it with slot 0x14, holding 0xaa0afc85 (an EOA, nonce 223). Slot 0x14 is written only by 0x5295dfe6, callable by slot 0x17, the factory 0x23c4af28, whose single entry is createPool. Slot 0 is 2. Slot 0x11 equals the ETH balance, 1.46125 ETH; 0x12d7e533 runs at the block when the key calls it directly and reverts for others. The payout 0xfffe58a2 runs for an investor from any caller. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 87 addresses run this code.
- Ruled out: a route that rewrites slot 0x14 on an existing pool: only the factory may, and it only creates pools.
- Ruled out: funds locked: the recorded ETH leaves by the key's direct call, which still works after it takes real code.
- Ruled out: an ERC-1271 path: the library has no 0x1626ba7e selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
