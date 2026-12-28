---
id: convexwrapper-21663227-signed-shortcut-lost
format: 2
title: Convex wrapper share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x216632270ccc61f9da20fca159fd21767c75b472'
  name: ConvexWrapper
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0x216632270ccc61f9da20fca159fd21767c75b472#code
  copies: 6
  family: a700cc98454ba012813f0a2ea305bd68
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x216632270ccc61f9da20fca159fd21767c75b472'
  has: 73542f008e4584a847fb4816de92460b7ff5ae6df05af4
  says: the address is a clone that delegates every call to the ConvexWrapper implementation 0x542f008e…
  for:
  - what
- id: permit-fn
  selector: '0x542f008e4584a847fb4816de92460b7ff5ae6df0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - justification
  - what
- id: approve-fn
  selector: '0x542f008e4584a847fb4816de92460b7ff5ae6df0'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x542f008e4584a847fb4816de92460b7ff5ae6df0'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x542f008e4584a847fb4816de92460b7ff5ae6df0'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x216632270ccc61f9da20fca159fd21767c75b472'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x216632270ccc61f9da20fca159fd21767c75b472'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x216632270ccc61f9da20fca159fd21767c75b472'
  file: node_modules/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 206
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller itself, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: napier
  source: '0x216632270ccc61f9da20fca159fd21767c75b472'
  file: src/wrapper/StandardERC4626Wrapper.sol
  line: 31
  has: Napier ERC4626
  says: the verified source names Napier as the team behind the wrapper
  for:
  - project
  - what
- id: name
  call: '0x216632270ccc61f9da20fca159fd21767c75b472'
  fn: name()(string)
  is: pxETH/stETH Convex Deposit
  says: the wrapper wraps the Convex deposit token of the pxETH/stETH pool
  for:
  - what
- id: supply
  call: '0x216632270ccc61f9da20fca159fd21767c75b472'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: init
  logs: '0x216632270ccc61f9da20fca159fd21767c75b472'
  topic: '0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2'
  from: 22322056
  to: 22322056
  count: 1
  says: the clone was initialized in block 22,322,056
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-21663227, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ConvexWrapper, a clone of 0x542f008e whose share token has solady''s ECDSA-only permit. No shares
    exist, but anyone can deposit. PQ-19, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. The clone's target and the zero supply are read."
  claims: "080b998f7715e992d1963606764f597c2ebfb050474a786750b8685bf943b13b"
related: []
---

## What happens

This Napier wrapper for a Convex pool issues ERC-20 shares that a holder can approve with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block no shares exist.

## Evidence

- [permit](https://etherscan.io/address/0x216632270ccc61f9da20fca159fd21767c75b472#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x216632270ccc61f9da20fca159fd21767c75b472#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 109-byte clone with immutable args (pool 273 on the Convex Booster 0xf403c135812408bfbe8713b5a23a04b3d48aae31) that delegates to ConvexWrapper at 0x542f008e4584a847fb4816de92460b7ff5ae6df0. The wrapper is a Solady ERC4626 whose share token inherits Solady ERC20. permit (ERC20.sol, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448), and reverts unless the returned address equals the owner (line 454); then it sets the allowance. approve (line 186) sets the caller's own allowance. No code path asks the owner's account: neither isValidSignature selector is in the implementation. Under EIP-8151 a holder whose account has real code is no longer recovered, so its permits are refused; a delegated account still recovers. Under the amended text a holder's wallet can vouch in the transaction that uses the permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and the source has no such branch.
- Ruled out: another signed function: the sources recover a signature only in permit.
- Ruled out: a fixed gas amount: the recovery is a staticcall with gas() (ERC20.sol, line 448).
- Ruled out: an unused implementation: this address is a clone that was initialized (one Initialized event in block 22,322,056), not the implementation; it has no shares, no assets and no PrincipalToken set at the block, but anyone can deposit, so the signed path stays open.
- Ruled out: a proxy upgrade: the clone's code fixes the implementation address; no EIP-1967 slot is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
