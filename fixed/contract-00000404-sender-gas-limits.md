---
id: contract-00000404-sender-gas-limits
format: 2
title: Signed withdrawals run out of gas on their sender's tight limits under EIP-8151
status: candidate
severity: LOW
justification: Its admin sends withdrawals with too little spare gas for the dearer recovery; it can raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000404734b3926572a2f004680a4e496e7da09'
  code: decompiled
  code_url: code/0x878e37bebf049d753cdfbbbed0aff27b26435e5e98674cade75538eabfacf60d.sol
  copies: 2
  family: a7594b2b6808bce8dee497c837f06071
  upgradeable: 'no'
  admin: '0x140e07aece8a8bc6820a1b77bc2619a451713d71'
value:
  usd: 531
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Have admin 0x6579...dc08, and any other sender of signed withdrawals, re-estimate each gas limit under EIP-8151.
evidence_level: executed
checks:
- id: recover
  bytecode: '0x00000404734b3926572a2f004680a4e496e7da09'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the recovery precompile (address 1) is given all available gas (GAS STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: super
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: isSuperAdmin(address)(bool)
  args:
  - '0xb0a523a0aaa4c60db62bf674577c9eb6b45a2494'
  is: 'true'
  says: the recovered signer 0xb0a5...2494 is a super admin
  for:
  - what
- id: admin-sender
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  data: '0x24d7806c0000000000000000000000006579d010e3f05b2aaad37f18079fa1960f62dc08'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the sender of the withdrawals, 0x6579...dc08, is an admin
  for:
  - action
  - justification
  - what
- id: nonce-now
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: withdrawNonce()(uint256)
  is: '10'
  says: 10 signed withdrawals have run by the block
  for:
  - notes
- id: nonce-90d
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: withdrawNonce()(uint256)
  is: '1'
  at: 25790999
  says: 'one had run 90 days before: nine came in the window'
  for:
  - notes
- id: tx-ok
  tx: '0x724e50bdd0586bc4e82ce5ffd0a968210085695f8d1bfdc489be13e67dac722a'
  to: '0x00000404734b3926572a2f004680a4e496e7da09'
  ok: true
  says: the withdrawal succeeded at block 26,397,463
  for:
  - evidence-2
  - justification
  - what
- id: last
  tx: '0x431c34249af371a6d87c59e668c160da9be5ac0c3a99783889a051a34a29968e'
  to: '0x00000404734b3926572a2f004680a4e496e7da09'
  ok: true
  says: the last signed withdrawal found, block 26,397,932
  for:
  - notes
- id: replay-ok
  replay: '0x724e50bdd0586bc4e82ce5ffd0a968210085695f8d1bfdc489be13e67dac722a'
  run: today
  ok: true
  says: the replay succeeds under today's rules
  for:
  - evidence-2
  - what
- id: replay-fail
  replay: '0x724e50bdd0586bc4e82ce5ffd0a968210085695f8d1bfdc489be13e67dac722a'
  run: eip8151
  ok: false
  says: the same withdrawal runs out of gas under EIP-8151 at its sender's limit
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-00000404, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified admin-sent signed withdrawals (2 addresses): one super-admin recovery (cold, +3,100) with
    no fixed gas; all 9 withdrawals in the window had limits 85-989 above the least that passes (author''s and refuter''s
    bisects); the replay runs out of gas under EIP-8151; still in use after the block. LOW PQ-18, liveness, candidate
    (no more-gas run). Refuter agreed with no objection.'
related: []
---

## What happens

This contract pays out tokens on a signed withdrawal; an admin sends it and the signer seen is a super admin. Those withdrawals leave too little spare gas for the dearer recovery, so the one replayed runs out of gas under EIP-8151.

## Evidence

- The [contract's code](https://etherscan.io/address/0x00000404734b3926572a2f004680a4e496e7da09#code) gives the signature recovery all available gas: no amount is fixed.
- [This withdrawal](https://etherscan.io/tx/0x724e50bdd0586bc4e82ce5ffd0a968210085695f8d1bfdc489be13e67dac722a) succeeds today and runs out of gas under EIP-8151 at its sender's limit of 89,372.

## Reviewer notes

### Mechanism

Unverified code (6,596 bytes, Ownable2Step, owner 0x140e...3d71) with admin and super-admin mappings and a withdrawNonce. Function 0xa21bd3a7 takes two byte-array lists and a 65-byte signature; in the cited transaction the list holds one packed (token, amount, recipient) entry and the contract transfers 2 USDT to the recipient. It recovers the signature with the precompile through a staticcall given no fixed gas amount (bytecode 0x129e-0x12b4: PUSH1 0x01 ... GAS STATICCALL); the recovered address 0xb0a5...2494 is a super admin; withdrawNonce goes up by one per withdrawal. Under EIP-8151 the recovered signer is not otherwise touched, so its recovery is cold: 6,100 gas instead of 3,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount (PQ-14): both staticcalls in the code pass GAS; the replay ends out of gas at the transaction's own limit (89,372 used of 89,372).
- Ruled out: how many are tight: withdrawNonce reads 1 at block 25,790,999 and 10 at block 26,438,999; bisecting it over blocks gives one increase in each of 9 blocks, each holding one call of 0xa21bd3a7 from 0x6579...dc08 (2026-09-15 to 2026-11-12). Each succeeds by eth_call at the block before (same sender, calldata, value) at its own limit and fails at 3,100 below it, so all 9 of 9 set a limit less than 3,100 above the least that passes; for 0x724e...722a the least is 88,438, a limit 934 above it. The last signed withdrawal found is 0x431c3424...968e (block 26,397,932, 2026-11-12). Only 0x724e...722a has a replay.
- Ruled out: recoveries per transaction: the two-week window shows 3 recoveries in 3 transactions, all returning 0xb0a5...2494.
- Ruled out: signer migration: the super admin 0xb0a5...2494 holds no code (nonce 0); a key-rotation notice would be a separate row.
- Ruled out: copies: the study counts 2 addresses on this code; this address holds the family's value.

### Questions

- No eip8151_more_gas replay exists for 0x724e50bd...722a: does it succeed under EIP-8151 with 300,000 more gas? The claim that more gas fixes it rests on the code fixing no gas amount to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
