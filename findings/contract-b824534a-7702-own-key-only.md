---
id: contract-b824534a-7702-own-key-only
format: 2
title: EIP-7702 account accepts only its own key; real code would lock it
status: confirmed
severity: INFORMATIONAL
justification: Signatures keep counting while the account is a delegation; they stop once it takes real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  code: bytecode
  code_url: https://etherscan.io/address/0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb#code
  copies: 1
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the delegation, or re-delegate to logic that accepts another key, before moving this account to real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: delegation
  target: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  says: the account's code is an EIP-7702 delegation to the logic at 0x0e9c14…
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: 1815
  says: the account has a transaction count of 1,815 at the block
  for:
  - evidence-1
  - whose
- id: impl
  code: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  is: contract
  bytes: 17339
  says: the delegate is real contract code of 17,339 bytes
  for:
  - evidence-2
- id: isvalid
  selector: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate implements ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
- id: sigself
  bytecode: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  has: 60015afa156105ce575f516001600160a01b0316801515908161187e575b501561187257630b135d3f60e11b90565b6001600160e01b031990565b905030145f611861
  says: the ecrecover result must be non-zero and equal ADDRESS (the account) before the ERC-1271 success value
    is returned
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b824534a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EIP-7702 account delegating to unverified logic (17,339 bytes) whose isValidSignature returns
    the ERC-1271 success value only when the recovered address equals the account itself (bytecode read; nonce 1,815):
    INFORMATIONAL PQ-20 migration notice, candidate (unverified code). Refuter agreed with no objection. My correction:
    whose set to null (the card said the operator''s own money, backed only by the delegation and the nonce, which
    do not show whose it is). Impact funds-locked rests on EIP-3607 (an account with real code cannot send transactions),
    as in the filed 7702-own-key-only notices.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account holds an EIP-7702 delegation to the logic below and has a transaction count of 1,815. All 5 checks re-ran ok on the node at block 26,438,999."
  claims: "6da6d215f4ca28d9954c26c0856460c83312c64970282feb061a92e120a3e8f8"
related: []
---

## What happens

This account is an EIP-7702 delegation to unverified logic whose signature check accepts a signature only if it recovers to the account itself. Once the account takes real code, EIP-8151 makes the recovery return nothing and every signature fails; a delegation keeps working.

## Evidence

- [The account](https://etherscan.io/address/0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb#code) holds an EIP-7702 delegation to the logic below and has a transaction count of 1,815.
- [The delegate's signature check](https://etherscan.io/address/0x0e9c145436b2da963461ad3047f65d4b93e8805e#code) returns the ERC-1271 success value only when the recovered address equals its own.

## Reviewer notes

### Mechanism

The account (23 bytes) is an EIP-7702 delegation to 0x0e9c14…8805e (17,339 bytes, unverified). Its isValidSignature (selector 0x1626ba7e, in the dispatcher at offset 0x31) recovers with the ecrecover precompile (PUSH1 1, GAS, STATICCALL, all gas forwarded) and returns 0x1626ba7e at a single place (offset 0x1868), after ADDRESS EQ against the recovered address; a zero recovery returns 0xffffffff. No stored key, no code-size branch, no second path. The other entry points that move assets are guarded by ADDRESS CALLER SUB (only the account calling itself) or by fixed callers. Read from the disassembly; a decompiler's reading was only a lead.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or stored-key path that accepts another signer: the success value is built at one offset only (0x1868), right after the comparison with ADDRESS.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a signature checked later on chain (PQ-15): the delegate checks it in the call that uses it.
- Ruled out: an unused implementation: the account itself is in use (transaction count 1,815) and delegates to this code; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
