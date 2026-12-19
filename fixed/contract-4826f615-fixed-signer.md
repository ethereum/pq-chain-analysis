---
id: contract-4826f615-fixed-signer
format: 2
title: PrimaBlock pool signs with a fixed key that must not move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the holder of the fixed key moves that account to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  code: bytecode
  code_url: https://etherscan.io/address/0x4826f615cdd26999d45b5f02c1be2ebff67ae57f#code
  copies: 58
  family: e3740397c563aedcaada7579efdd7eff
value:
  usd: 1741
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep key 0xaa0afc85 free of real code (an EIP-7702 delegation keeps working), or the pool's signed steps
  stop.
evidence_level: bytecode
checks:
- id: impl
  bytecode: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  has: 73dcc74735f2b8c57b06828b017674f05fc26ebd90
  says: the pool delegates every call to a constant implementation
  for:
  - evidence-1
  - what
- id: const
  bytecode: '0xdcc74735f2b8c57b06828b017674f05fc26ebd90'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the implementation holds the key as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  bytecode: '0xdcc74735f2b8c57b06828b017674f05fc26ebd90'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d877733146111d257
  says: 'PUSH20 key, CALLER, EQ, PUSH2 0x11d2, JUMPI (a JUMPDEST): a direct-caller branch for the key'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xdcc74735f2b8c57b06828b017674f05fc26ebd90'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: eoa
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the key has no code
  for:
  - action
  - justification
- id: live
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: the key is live
  for:
  - action
- id: state
  storage: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020000'
  says: pool state 2
  for:
  - notes
- id: feeslot
  storage: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000d63278a1513b000'
  says: fee slot 0.9647 ETH
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  is: '964658219200000000'
  says: the pool holds exactly the fee slot in ETH
  for:
  - what
  - whose
- id: fees-signer
  call: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key moves the fees by a direct call
  for:
  - what
  - whose
- id: fees-other
  call: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot
  for:
  - what
- id: claim-sel
  bytecode: '0xdcc74735f2b8c57b06828b017674f05fc26ebd90'
  has: 63fffe58a2
  says: the claim entry exists
  for:
  - notes
- id: rec
  tx: '0x4cb55bf6b99f72e92cf4c55306c9a3bef86819a63f99cb6f81666f1c2a1c8026'
  to: '0x4826f615cdd26999d45b5f02c1be2ebff67ae57f'
  ok: true
  says: a signed call to the pool succeeded in 2019
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4826f615, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PrimaBlock pool: signed forwardTransaction needs constant key 0xaa0afc85 with no caller
    bypass; the 0.9647 ETH held is the fee (slot 4 equals the balance), which only the key moves, by direct call
    12d7e533: liveness, whose operator. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

This pool runs fixed code that checks signatures against one key written into that code, 0xaa0afc85. If that key takes real code, its signed steps stop; its direct calls keep working, and the 0.9647 ETH held is the fee, which the key moves by direct call.

## Evidence

- [The pool](https://etherscan.io/address/0x4826f615cdd26999d45b5f02c1be2ebff67ae57f#code) delegates to fixed code holding the key 0xaa0afc85 and a direct-caller branch for it.

## Reviewer notes

### Mechanism

The 107-byte runtime delegatecalls every call to 0xdcc74735f2b8c57b06828b017674f05fc26ebd90, a constant; nothing can change it. That code pushes 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777 as a constant (4 times) and compares ecrecover results with it; this pool's 2019 recoveries returned that key. The key is an EOA with 223 transactions. Slot 0 holds state 2. The key also passes a plain CALLER check (PUSH20 key, CALLER, EQ, JUMPI 0x11d2, a JUMPDEST): at the block 0x12d7e533 succeeds from it and reverts from another caller. The ETH balance equals the fee in slot 4.

### Checks

- Header facts: this address alone, at block 26,438,999; 58 addresses run this code.
- Ruled out: a way to replace the key: it is a constant in code reached through a fixed address.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector.
- Ruled out: locked funds: the ETH held equals the fee slot and moves by the key's direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
