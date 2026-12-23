---
id: contract-c7e61a27-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer place orders in this escrow
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; orders already placed are not affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  code: decompiled
  code_url: code/0x77007400bf2fc35f7f0e0c80773f13e94e3581e2f86f5ca3724ee07d9d99b9a2.sol
  copies: 4
  family: dd37bc8e0d6e45f74b57cb42f63f1a96
  admin: '0xb4afac168ca0cce40c5b4d4e8e49a1e18a630b40'
value:
  usd: 4162
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  has: 602060016080600060015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: badsig
  call: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  data: '0x996628a00000000000000000000000000000000000000000000000000000000001312d0100000000000000000000000000000000000000000000000000000000012b1faa000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda0291300000000000000000000000000000000000000000000000000000000682f93d000000000000000000000000000000000000000000000000000000000682fa1e0000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000075e8000000000000000000000000ff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4000000000000000000000000ff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000419c4440e7874c8e3c538219a946b85a42ffb622d6eb957fe9abfd7dc517a62e0d5ddaad1e662096b19521a95cc8cea4c6ecc0d9f29b28dc0fac6830ec3bbe9a451c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2002d368c670f5db65f732152f8887677933d830'
  reverts_with: InvalidSignature
  says: a solver's deposit of an order whose signature does not match its maker reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: solveronly
  call: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  data: '0x996628a00000000000000000000000000000000000000000000000000000000001312d0000000000000000000000000000000000000000000000000000000000012b1faa000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda0291300000000000000000000000000000000000000000000000000000000682f93d000000000000000000000000000000000000000000000000000000000682fa1e0000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000075e8000000000000000000000000ff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4000000000000000000000000ff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000419c4440e7874c8e3c538219a946b85a42ffb622d6eb957fe9abfd7dc517a62e0d5ddaad1e662096b19521a95cc8cea4c6ecc0d9f29b28dc0fac6830ec3bbe9a451c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4'
  reverts_with: Invalid solver
  says: the maker cannot deposit its own order by a direct call
  for:
  - evidence-2
  - what
- id: solver
  call: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  fn: isAllowedSolver(address)(bool)
  args:
  - '0x2002d368c670f5db65f732152f8887677933d830'
  is: 'true'
  says: the depositing sender is an allowed solver
  for:
  - evidence-1
- id: deposit
  tx: '0x11902822073310095e68c8a7ea7c2600a88cd5b90bfd3f3050b067c2d3506701'
  to: '0xc7e61a273517271b52ffb93321a4d2a46c217532'
  ok: true
  says: a solver's deposit of a maker-signed order succeeded
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7e61a27, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified order contract: only an approved solver can deposit an order, and only with the maker''s
    own ECDSA signature (plain ecrecover, no ERC-1271), so a maker with real code can no longer place orders; placed
    orders are withdrawn or cancelled by the user''s own call. Re-rated from LOW to INFORMATIONAL PQ-21. Not paused;
    owner live; holds its own 4,163 USDC. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass on the node: deposit is solver-only, recovers the order's offerer by ecrecover with all gas and no ERC-1271, and the offerer cannot deposit directly, so a maker with real code can no longer place orders while placed orders remain cancellable. PQ-21, migration-notice, INFORMATIONAL and impact liveness follow the rules."
  claims: "3171e15f508b8497ec1c385abb0f53a38f0c5f9501630e2e7f7ff0b12defa6ea"
related: []
---

## What happens

This cross-chain order escrow lets an approved solver deposit a maker's order, pulling the maker's tokens, only with the maker's ECDSA signature. A maker whose account takes real code can place no order; an EIP-7702 delegation keeps working.

## Evidence

- [A deposit](https://etherscan.io/tx/0x11902822073310095e68c8a7ea7c2600a88cd5b90bfd3f3050b067c2d3506701) by a solver of an order signed by its maker; changing the order makes the same call fail on its signature.
- [The code](https://etherscan.io/address/0xc7e61a273517271b52ffb93321a4d2a46c217532#code) asks no signer contract (no ERC-1271 call), and the maker cannot call deposit itself.

## Reviewer notes

### Mechanism

deposit (0x996628a0, and 0x555c3898 with a hook) is gated to allowed solvers ('Invalid solver'), hashes the order (EIP-712, eip712Domain present) and recovers the signer with the ecrecover precompile given all gas (PUSH1 1 GAS STATICCALL), reverting InvalidSignature unless it equals the order's offerer; on success USDC moves from the offerer to the escrow (tx 0x1190...6701 log). No function lets the maker place an order by its own call: the same deposit from the offerer reverts 'Invalid solver'. cancel(bytes32) lets the solver, or the offerer after expiry, cancel directly, so placed orders stay recoverable. Owner 0xb4af... (EOA, nonce 630) manages solvers, chains and pause; paused() is false at the block. Judged from bytecode and eth_call probes; the decompiler output was a lead only.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A direct order path: deposit from the offerer itself reverts 'Invalid solver' (call check).
- Ruled out: Fixed gas: the recovery staticcall gets GAS (all gas), not a constant.
- Ruled out: Funds stuck for makers with code: cancel(bytes32) lets the offerer cancel after expiry by its own call (revert text in code), so this is a notice, not a lock.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
