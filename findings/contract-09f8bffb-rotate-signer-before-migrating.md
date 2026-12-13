---
id: contract-09f8bffb-rotate-signer-before-migrating
format: 2
title: Fee claims stop if the fee signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the fee signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  code: bytecode
  code_url: https://etherscan.io/address/0x09f8bffb28b0c25f64855767e576a926353d8e9c#code
  copies: 1
  admin: '0x3162002b655e4fa4accb649713e4a0b1d365d214'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the fee signer key with setFeeAuth before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover-cmp
  bytecode: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  has: 5b600f549091506001600160a01b038083169116146120d857604051
  says: after recovery the code loads storage slot 15 and compares it with the recovered address, jumping past the
    revert only on a match
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  has: 70496e76616c6964207369676e61747572656078
  says: the revert text on a mismatch is "Invalid signature"
  for:
  - evidence-1
- id: eth-prefix
  bytecode: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash uses the Ethereum Signed Message prefix, an ECDSA signature by an account key
  for:
  - what
- id: pay-caller
  bytecode: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  has: 339083908381818185875af1
  says: the claim sends ETH to the caller
  for:
  - what
- id: setter
  bytecode: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  has: 5b5f546001600160a01b03163314610cc55760405162461bcd60e51b81526004016108c390613546565b600f80546001600160a0
  says: setFeeAuth requires the caller to be the owner in slot 0 and writes slot 15
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-setfeeauth
  selector: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  fn: setFeeAuth(address)
  says: the code has the setFeeAuth function
  for:
  - evidence-2
- id: feeauth
  storage: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  slot: '0xf'
  is: '0x000000000000000000000000f52bf02e0abf594f77b84550165bec005bb51e8a'
  says: the fee signer key stored at the block
  for:
  - what
- id: feeauth-code
  code: '0xf52bf02e0abf594f77b84550165bec005bb51e8a'
  is: empty
  says: the fee signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  fn: owner()(address)
  is: '0x3162002b655e4fa4accb649713e4a0b1d365d214'
  says: the owner that can call setFeeAuth
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x3162002b655e4fa4accb649713e4a0b1d365d214'
  is: 10
  says: the owner account has sent transactions, so it is live
  for:
  - notes
- id: no-1271
  selector: '0x09f8bffb28b0c25f64855767e576a926353d8e9c'
  absent: true
  says: the code never asks ERC-1271
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09f8bffb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x09f8bffb is an unverified token launcher (41 tokens launched) whose
    claim function 0x05b00ee9 pays a token''s pending fee share to a caller bringing an ECDSA signature from the
    fee signer in slot 15, with no ERC-1271 and no fixed gas; the live code-less owner (nonce 10) can replace it
    with setFeeAuth: PQ-17 migration notice, INFORMATIONAL. A second, unsigned collect path pays the other fee share,
    not the claimant''s. Bytecode evidence only, so it stays a candidate; whose is empty. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered ECDSA signer with slot 15 (revert \"Invalid signature\"); owner-only setFeeAuth rewrites slot 15; owner live (nonce 10), no ERC-1271."
  claims: "a8a815a4f6ec2d111ba10e6bb2fb50e69a6e0ee2851cf70e2473e90b5bdb3462"
related: []
---

## What happens

This token launcher pays a token's collected fees to a caller who brings an ECDSA signature from one stored fee signer key. If that key's account takes real code, claims are refused; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x09f8bffb28b0c25f64855767e576a926353d8e9c#code) compares the recovered signer with the stored fee signer and reverts with "Invalid signature".
- The [bytecode](https://etherscan.io/address/0x09f8bffb28b0c25f64855767e576a926353d8e9c#code) lets the owner set a new fee signer with setFeeAuth.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x05b00ee9 (address, bytes, bytes) enters at 0x07b1 and calls an internal check at 0x1ef0: it requires the token to be registered, checks a stored username hash (revert "Invalid username"), builds keccak256 over the arguments and CALLER, applies the Ethereum Signed Message prefix (0x2029), recovers with the ECDSA precompile through a try-recover routine that forwards all gas (STATICCALL at 0x2d0e), and compares the result with storage slot 15 (0x2084-0x2099), else reverts "Invalid signature". On success it sends the token's stored ETH fees to CALLER (CALL at 0x086f) and collects Uniswap V3 position fees. setFeeAuth (0x348ef988, body at 0x0c9c) requires CALLER == slot 0 (owner) and writes slot 15. At the block slot 15 is 0xf52bf02e0abf594f77b84550165bec005bb51e8a, an account with no code and nonce 0; the owner is 0x3162002b655e4fa4accb649713e4a0b1d365d214, an account with no code and nonce 10.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a fee signer with code: the selector 0x1626ba7e does not occur in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x2d0e passes GAS, all remaining gas.
- Ruled out: a delegate-call that the scanner counted: the DELEGATECALL byte at 0x4e7d lies inside the compiler metadata after the code, not in reachable code.
- Ruled out: an unset or code-holding key: slot 15 holds an account with no code at the block, and the owner that can replace it has no code and has sent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
