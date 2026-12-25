---
id: contract-ae6adfaf-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  code: decompiled
  code_url: code/0xe4e847632ef7b70b5aa60fc593f1ab75ccc080ee2016b8798d10d56018e2a9e0.sol
  copies: 3
  family: '0xfe59ca3bb7f6e07a5e68d5ed30ddbf2372c389b8e5801d70f31dde807f5071f9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  is: delegation
  target: '0xc4bbb0ded19ef6e1fef396028f46491fd6b39637'
  says: the account's code is an EIP-7702 delegation to the batch logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  is: 19
  says: the account is an EOA that has sent 19 transactions
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae6adfaf07f91542e3821b84c173b810048942cf'
  is: '939038163000'
  says: the account holds 0.00000094 ETH
  for:
  - evidence-3
  - what
- id: ec
  bytecode: '0xc4bbb0ded19ef6e1fef396028f46491fd6b39637'
  has: 6020604051602081039080840390855afa15801561050257
  says: the logic calls a precompile with all remaining gas (GAS, STATICCALL) and keeps the result
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xc4bbb0ded19ef6e1fef396028f46491fd6b39637'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102a657
  says: the signed path compares the recovered address with ADDRESS, the account itself, and reverts on a mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc4bbb0ded19ef6e1fef396028f46491fd6b39637'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: junk
  call: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signed batch with a signature that is not the account's is refused
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: nonce-idle
  nonce: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  at: 25790999
  is: 19
  says: the account's nonce was already 19 about 90 days before the pinned block
  for:
  - what
- id: bal-idle
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae6adfaf07f91542e3821b84c173b810048942cf'
  at: 25790999
  is: '939038163000'
  says: the ETH balance was the same 90 days earlier
  for:
  - what
- id: counter
  storage: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the batch counter is 1 at the pinned block
  for:
  - what
- id: counter-idle
  storage: '0xae6adfaf07f91542e3821b84c173b810048942cf'
  slot: '0x0'
  at: 25790999
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the batch counter was 1 before the window, as at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae6adfaf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified batch logic 0xc4bbb0de: the signed batch runs
    only when the signature recovers the account itself, the unsigned entry only when the account calls itself,
    and there is no ERC-1271 path; if the account took this logic as real code it could neither sign nor send, locking
    its ETH. Keeping the delegation is safe. Re-rated to INFORMATIONAL PQ-20, a candidate on bytecode; idle over
    90 days (nonce 19, batch counter 1 unchanged). Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the account delegates to the logic, the logic compares the recovered signer with the account itself, no ERC-1271 function; nonce, balance and counter are read at both blocks. Candidate on bytecode; INFORMATIONAL PQ-20 fits."
  claims: "f2f17955f907e88795a1217b994aa6db99c33b12b7361434c09652d01f32e9f5"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic runs a signed batch only if ecrecover returns the account's own address. All 13 checks re-ran ok on the node at block 26,438,999."
  claims: "fbd8c8b031e68202cbf8924db058204afb026990e963d9058d4391c62083aafa"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (11 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "c3b54d4a2bf106a96359f5ce38bbffe65515c09192831f07df8624bfb073ffa9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "d9c66cc34792127f3c58368aa4c199d58f08022a4a48427e32f9a1865539e792"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A signed batch runs only if the signature recovers to the account itself; no ERC-1271 function. As real code it could not sign, and EIP-3607 blocks sending: its ETH locks. It has been idle for 90 days.

## Evidence

- The [logic](https://etherscan.io/address/0xc4bbb0ded19ef6e1fef396028f46491fd6b39637#code) runs a signed batch only if ecrecover returns the account's own address.
- The [logic](https://etherscan.io/address/0xc4bbb0ded19ef6e1fef396028f46491fd6b39637#code) answers no ERC-1271 request, so no signer with real code is ever asked.
- The [account](https://etherscan.io/address/0xae6adfaf07f91542e3821b84c173b810048942cf) delegates to it and holds 0.00000094 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 19) whose code is an EIP-7702 indicator to the unverified 3,311-byte logic 0xc4bbb0de. Dispatch has three selectors: execute((address,uint256,bytes)[]) 0x3f707e6b, a signed execute 0x6171d1c9 (batch plus signature) and nonce() 0xaffed0e0. The unsigned execute reverts 'Invalid authority' unless CALLER equals ADDRESS (the account sending to itself). The signed execute requires a 65-byte signature, calls the recovery precompile with all remaining gas (GAS then STATICCALL), compares the result with ADDRESS and reverts 'Invalid signature' otherwise. The code has one SSTORE (a counter at slot 0, now 1) and one CALL (the batch); the only ADDRESS uses are these two own-address compares, so no stored key exists. Judged from my own disassembly beside the decompiler output.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: fixed-gas-recovery: the STATICCALL to the precompile is preceded by GAS, so it forwards all gas; nothing breaks under EIP-8151 alone while the delegation stays.
- Ruled out: an ERC-1271 or other key: the isValidSignature selector 0x1626ba7e is absent and only three selectors are dispatched; the only storage written is the counter at slot 0.
- Ruled out: not-in-use: this is an EOA with nonce 19 and a delegation at the block, not an unused implementation; nonce, ETH balance and counter are unchanged since block 25,790,999, so the card says it is idle.
- Ruled out: a replay: the family's only replay (0xfa709ecf) is of another account (0xed54d737) running the same logic, so it is not cited for this account; 3 other addresses run this code and are not described here.
- Ruled out: other assets: only ETH is stated; token holdings beyond the priced list were not read, so the card does not say the account holds nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
