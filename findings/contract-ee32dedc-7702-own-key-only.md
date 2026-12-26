---
id: contract-ee32dedc-7702-own-key-only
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
  address: '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  code: decompiled
  code_url: code/0xa975fa2f50f9fa4c6c67b4780f4a695490fd593ce98e1dab27fdc05db9cfa3ca.sol
  copies: 1
value:
  usd: 13031
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  is: delegation
  target: '0xf9d3fafa1097d6e35818cdfae4f81b2ae0ee7065'
  says: the account's code is an EIP-7702 delegation to the batch logic
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  is: 99
  says: the account has a nonce of 99 at the block
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  is: '220118191475107891'
  says: the account holds 0.22 ETH
  for:
  - evidence-3
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  is: '12646337345'
  says: the account holds 12,646.34 USDT
  for:
  - evidence-3
  - what
- id: ec
  bytecode: '0xf9d3fafa1097d6e35818cdfae4f81b2ae0ee7065'
  has: 6020604051602081039080840390855afa1580156107ad57
  says: the logic calls a precompile with all remaining gas (GAS, STATICCALL) and keeps the result
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xf9d3fafa1097d6e35818cdfae4f81b2ae0ee7065'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102eb57
  says: the signed path compares an address with ADDRESS, the account itself, and reverts on a mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xf9d3fafa1097d6e35818cdfae4f81b2ae0ee7065'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: junk
  call: '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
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
  nonce: '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  at: 25790999
  is: 99
  says: the account's nonce was already 99 about 648,000 blocks (90 days) before the pinned block
  for:
  - what
- id: bal-idle
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  at: 25790999
  is: '220118191475107891'
  says: the ETH balance was the same 90 days earlier
  for:
  - what
- id: usdt-idle
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  at: 25790999
  is: '12646337345'
  says: the USDT balance was the same 90 days earlier
  for:
  - what
- id: counter
  storage: '0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b'
  slot: '0x0'
  at: 25790999
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the batch counter was 5 before the window and still 5 at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee32dedc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/nonce check: ''an EOA in use'' is false: nonce 99, both balances and the batch counter
    are identical at blocks 25,790,999, 26,338,999 and 26,438,999, so the account is dormant for 90+ days; the card
    must say so, backed by a two-block check (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account (nonce 99, 0.22 ETH, 12,646 USDT) delegating to unverified batch logic (own disassembly):
    a signed batch runs only if the signature recovers to the account itself, no ERC-1271; as real code it could
    not sign or send (EIP-3607), so its funds lock. The refuter objected to the nonce check''s wording (''an EOA
    in use'') and to the missing dormancy: the nonce, both balances and the batch counter are identical at blocks
    25,790,999 and 26,438,999; I corrected the check''s text and added a What-happens sentence with the refuter''s
    checks. Candidate INFORMATIONAL PQ-20.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: 7702 delegate to logic, ecrecover compared with ADDRESS, no 1271, junk signature refused, balances idle 90 days"
  claims: "ae410f0d23f9bdf28326ede1859b8573174cea78f67e3337d64cdb1b228323cc"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic runs a signed batch only if ecrecover returns the account's own address. All 14 checks re-ran ok on the node at block 26,438,999."
  claims: "a90a9f2e69f3e14fc2237f12cfd47e56bca01bc0258d919f7a3f79c286d392b7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "65458d7a61dfa7fd0b6742f005652bdd33117ad1a42cf18af42ac13650efe6c2"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A signed batch runs only if the signature recovers to the account itself; no ERC-1271 function. As real code it could not sign, and EIP-3607 blocks sending: its funds lock. It has been idle for 90 days.

## Evidence

- The [logic](https://etherscan.io/address/0xf9d3fafa1097d6e35818cdfae4f81b2ae0ee7065#code) runs a signed batch only if ecrecover returns the account's own address.
- The [logic](https://etherscan.io/address/0xf9d3fafa1097d6e35818cdfae4f81b2ae0ee7065#code) answers no ERC-1271 request, so no signer with real code is ever asked.
- The [account](https://etherscan.io/address/0xee32dedce9e65239b3d2327e7385a6a04d3e6d0b) delegates to it and holds 0.22 ETH and 12,646 USDT.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 99) whose code is an EIP-7702 indicator to an unverified 4,645-byte logic. Dispatch has three selectors: execute((address,uint256,bytes)[]) 0x3f707e6b, execute((address,uint256,bytes)[],bytes) 0x6171d1c9 and nonce() 0xaffed0e0. The unsigned execute reverts 'Invalid authority' unless the caller is the account itself. The signed execute hashes the batch with the \x19Ethereum Signed Message prefix, calls the precompile at address 1 with all remaining gas (GAS then STATICCALL, no fixed amount), compares the result with ADDRESS and reverts 'Invalid signature' otherwise. The code has one SSTORE (a counter at slot 0) and one CALL (the batch); the only ADDRESS uses are the two own-address compares, so no stored key exists. I read the runtime bytecode with my own disassembly beside the decompiler.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: fixed-gas-recovery: the staticcall to the precompile is preceded by GAS, so it forwards all gas.
- Ruled out: an ERC-1271 or user-operation route: the isValidSignature selector is absent; only three selectors are dispatched.
- Ruled out: a stored key, owner or guardian: the only storage the code touches is the counter at slot 0 (nonce() reads 5).
- Ruled out: not-in-use: this is an EOA with nonce 99, ETH and USDT, not an unused implementation; no call to it was seen in the last 90 days (dossier), so the card does not say the logic is in active use.
- Ruled out: a replay: none is listed for this address, so none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
