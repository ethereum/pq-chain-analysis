---
id: contract-767c8bb1-fixed-gas-recovery
format: 2
title: An unnamed trading bot's fixed ecrecover gas reverts every signed order
status: confirmed
severity: CRITICAL
justification: The 3,000 gas and the signer key are constants in code that is not a proxy.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  code: decompiled
  code_url: code/0xf1f0ad7795db2d2ce1c0a8d60eb9f7429301dc8895a82091c632e93b7fc4d39f.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move order flow to a new bot that gives ecrecover all its gas; this one's 3,000 is fixed in its code.
evidence_level: bytecode
checks:
- id: notproxy
  code: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  is: contract
  says: the address runs its own code, not a proxy
  for:
  - action
  - justification
- id: gascall
  bytecode: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  has: 60006001610bb8fa
  says: the runtime code staticcalls the ecrecover precompile with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: failrevert
  bytecode: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  has: fa6101da576101da61032061006c56
  says: when that call fails, the code jumps to its revert (custom error 0x898477d6) instead of continuing
  for:
  - evidence-1
  - what
- id: errrevert
  bytecode: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  has: 5b63898477d6600052
  says: the jump target stores error 0x898477d6 and reverts
  for:
  - evidence-1
  - what
- id: keyconst
  bytecode: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  has: 7f000000000000000000000000403c92fa3623a5ffbba3054a4a24a55ceec73b13
  says: the signer key 0x403c...3b13 is a constant in the code
  for:
  - justification
  - what
  - whose
- id: keycode
  code: '0x403c92fa3623a5ffbba3054a4a24a55ceec73b13'
  is: empty
  says: the signer key's account has no code
  for:
  - notes
- id: ordertx
  tx: '0x28c9dcd7ac7f82a7cfef35d85df9639c0e86a1b68842c2ce5bc63169251f6397'
  to: '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  ok: true
  says: an order sent by 0x4b8c...9b70 at block 17,727,457 (July 2023) succeeded
  for:
  - evidence-2
  - what
  - whose
- id: opcode
  code: '0x4b8ce3cace76ea0ea8893c2018ca86e847f19b70'
  is: empty
  says: the order sender is an account without code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  is: '7440000000000'
  says: the bot holds 0.00000744 ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x767c8bb1574bee5d4fe35e27e0003c89d43c5121'
  is: '487'
  says: the bot holds 0.000487 USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-767c8bb1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: An unnamed trading bot''s fixed ecrecover gas reverts every signed order. This trading bot runs
    an order only when the key 0x403c...3b13, fixed in its code, signed it, and recovers that key with a 3,000-gas
    call. EIP-8151 makes the call fail, and the bot then reverts every order. Move order flow to a new bot that
    gives ecrecover all its gas; this one''s 3,000 is fixed in its code. CRITICAL PQ-14 (candidate), re-rated from
    the old MEDIUM entry. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x1cb: STATICCALL(3000, 0x01) then JUMPI to 0x01da on success, else jump to the revert; signer is a constant; no DELEGATECALL; node checks hold"
  claims: "61f323222357d479056f24b2a894d4f201871b2938f27b5f9ed423321af72db9"
related: []
---

## What happens

This trading bot runs an order only when the key 0x403c...3b13, fixed in its code, signed it, and recovers that key with a 3,000-gas call. EIP-8151 makes the call fail, and the bot then reverts every order.

## Evidence

- The [runtime code](https://etherscan.io/address/0x767c8bb1574bee5d4fe35e27e0003c89d43c5121#code) staticcalls address 1 with a constant 3,000 gas and reverts when it fails.
- A signed [order](https://etherscan.io/tx/0x28c9dcd7ac7f82a7cfef35d85df9639c0e86a1b68842c2ce5bc63169251f6397) ran in July 2023.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (offsets corrected by one) and the decompile. The fallback reads calldata word 0x44; unless it is 0x60 (the callback branches for calldata sizes 0x84 and 0xa4), it hashes the caller and the order bytes, puts v from calldata byte 0x40 and r, s at memory 0x40, and STATICCALLs address 1 with a literal 0x0bb8 gas (60006001610bb8fa). On failure it does not take the JUMPI to 0x01da (a JUMPDEST, 0x5b) and jumps to 0x006c, which reverts with error 0x898477d6. It then requires the returned address to equal the PUSH32 constant 0x403c...3b13 and a deadline, and executes the order (swaps, transfers, WETH). Under EIP-8151 the staticcall runs out of gas and every signed order reverts. The key and gas are constants; the code is not a proxy. The key 0x403c...3b13 has no code. Recoveries by this bot ran from block 17,727,457 to 20,640,321 (2023-2024); no call in the 90 days to the block. It holds 0.00000744 ETH and 0.000487 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: not a proxy; the gas and the key are literals in the runtime code, and the only storage write seen is a one-slot lock.
- Ruled out: A path without the recovery for the same act: the two other branches (calldata sizes 0x84 and 0xa4) are swap callbacks, not order entry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
