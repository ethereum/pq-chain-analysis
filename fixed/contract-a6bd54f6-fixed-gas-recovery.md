---
id: contract-a6bd54f6-fixed-gas-recovery
format: 2
title: Trading contract's signed swaps stop for good once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, which the new price exceeds, and its code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba'
  code: bytecode
  code_url: https://etherscan.io/address/0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement that gives the signature check all available gas, and move trading to it before EIP-8151.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba'
  has: 608060006001610bb8fa
  says: the call to the signature precompile gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swap-selector
  bytecode: '0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba'
  has: 8119c065
  says: the signed swap entry point (selector 0x8119c065) is in the code
  for:
  - what
- id: signer
  call: '0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba'
  fn: signer()(address)
  is: '0x8FE3d900086214fB71817be7f9C90fb6bF6FB819'
  says: a signer key is set at the block
  for:
  - what
- id: no-proxy
  storage: '0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-a6bd54f6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified trading contract: its only signed entry recovers the order signer (slot 1, a plain
    account; setSigner rotates it) with a constant 3,000-gas STATICCALL to the precompile; no proxy, no upgrade,
    no delegatecall, so the gas cannot change and every signed swap reverts under EIP-8151: re-rated from MEDIUM
    to CRITICAL PQ-14. Holds $0. Stays a candidate (bytecode, decompiled). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code at 0x0690 STATICCALLs precompile 0x01 with constant 0x0bb8 gas, reverts on failure, compares result to slot 1 signer; no proxy slot, no DELEGATECALL, no upgrade function"
  claims: "fc0726a161a2af408cbbc8a3ac02a5e21f925ba8c94e31559321685a9eeaa954"
related: []
---

## What happens

This unverified trading contract runs a swap only when its stored signer has signed the order. It gives the signature check a fixed 3,000 gas; under EIP-8151 the check costs more, so every signed swap fails, and the code cannot be upgraded.

## Evidence

- The [deployed code](https://etherscan.io/address/0xa6bd54f6ded7f0d1e2c7bdc87399efe88926e9ba#code) calls the signature precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Selector 0x8119c065 (payable, packed calldata) hashes the order, calls precompile 0x01 by STATICCALL with a constant 3,000 gas (bytecode at 0x0690: PUSH1 0x80 PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 STATICCALL), and requires the recovered address to equal the stored signer (slot 1, signer() = 0x8fe3...b819), a deadline and msg.sender to match fields of the order; then it swaps through pools. Under EIP-8151 the recovery needs more than 3,000 gas, the call fails, and the function reverts. setSigner (0x6c19e783, owner-only per the decompiler) changes the key, not the gas. No proxy slot, no DELEGATECALL, no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: not a proxy (EIP-1967 slot empty), no upgradeTo; setSigner replaces only the key.
- Ruled out: the old note's claim that the owner can withdraw everything: owner-only withdraw functions exist per the decompiler, but they do not restore signed swaps; the contract holds 0 ETH and no priced tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
