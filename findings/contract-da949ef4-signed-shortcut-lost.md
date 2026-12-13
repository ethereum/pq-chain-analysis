---
id: contract-da949ef4-signed-shortcut-lost
format: 2
title: LP holders of this PYUSD/USDC pool whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals stop for a holder that moves to real code; a direct approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda949ef474cf73e93604a7a36d31334087289e72'
  code: bytecode
  code_url: https://etherscan.io/address/0xda949ef474cf73e93604a7a36d31334087289e72#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell LP holders to approve spenders with a direct approve call before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0xda949ef474cf73e93604a7a36d31334087289e72'
  fn: token0()(address)
  is: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  says: the pool's first token is PYUSD's address
  for:
  - what
- id: token0-sym
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: symbol()(string)
  is: PYUSD
  says: the first token's symbol is PYUSD
  for:
  - what
- id: token1
  call: '0xda949ef474cf73e93604a7a36d31334087289e72'
  fn: token1()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool's second token is USDC
  for:
  - what
- id: supply
  call: '0xda949ef474cf73e93604a7a36d31334087289e72'
  fn: totalSupply()(uint256)
  is: 1999939
  says: 1,999,939 LP units exist at the block
  for:
  - notes
- id: permit-ok
  call: '0xda949ef474cf73e93604a7a36d31334087289e72'
  data: '0xd505accf00000000000000000000000035cfb72ae169e40a1ef93e9a7382dd01ae58cc35000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd3307a4d697cef090b3d3aadad79a90ef1084ef3734156164aaa2c278ea21a2418aca2962fbee977b2bdc26e787cd1ae458440b90c9566dadfa17b075c2463c1'
  is: 0x
  says: a permit signed with the holder's own ECDSA key (owner 0x35cfb72a..., a test key) is accepted
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xda949ef474cf73e93604a7a36d31334087289e72'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd3307a4d697cef090b3d3aadad79a90ef1084ef3734156164aaa2c278ea21a2418aca2962fbee977b2bdc26e787cd1ae458440b90c9566dadfa17b075c2463c1'
  reverts_with: INVALID_SIGNATURE
  says: 'the same signature for another owner reverts: the recovered address must equal the holder named in the
    call'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xda949ef474cf73e93604a7a36d31334087289e72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda949ef474cf73e93604a7a36d31334087289e72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0xda949ef474cf73e93604a7a36d31334087289e72'
  has: 0390910190855afa
  says: the recovery's STATICCALL takes all remaining gas (GAS opcode), not a constant
  for:
  - notes
- id: approve-fn
  selector: '0xda949ef474cf73e93604a7a36d31334087289e72'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: approve-call
  call: '0xda949ef474cf73e93604a7a36d31334087289e72'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x35cfb72ae169e40a1ef93e9a7382dd01ae58cc35'
  is: true
  says: a holder's direct approve call succeeds with no signature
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
- who: r-da949ef4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0xda949ef4 is an unverified PYUSD/USDC pool built like a Uniswap V2
    pair whose permit calls ecrecover with all gas and requires a non-zero result equal to the named owner, with
    no ERC-1271 path; simulated permits with a test key pass for the signer and revert INVALID_SIGNATURE for another
    owner. A holder whose account takes real code loses permit but a direct approve still works: PQ-19, INFORMATIONAL,
    liveness. Bytecode evidence only, so it stays a candidate; who holds the LP units is an open question and whose
    is empty. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ecrecover equals the named owner (permit-ok/permit-bad), no 1271 selector, and a direct approve works (approve-call): PQ-19 holds"
  claims: "d88bbbdbb219d4b2ce1635ec80322ef48022714b525a0b1a201d76766c3fc54e"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless the signer recovers to the named owner (permit-ok, permit-bad), the code holds no isValidSignature (no-1271, no-1271-legacy), and a direct approve succeeds (approve-call)"
  claims: "d88bbbdbb219d4b2ce1635ec80322ef48022714b525a0b1a201d76766c3fc54e"
related: []
---

## What happens

This PYUSD/USDC pool lets an LP token holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xda949ef474cf73e93604a7a36d31334087289e72#code) accepts a signature only when it recovers to the holder named in the call; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xda949ef474cf73e93604a7a36d31334087289e72#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The code is unverified; it has the Uniswap V2 pair interface (factory, token0, token1, getReserves, mint, burn, swap, skim, sync, permit, nonces, DOMAIN_SEPARATOR, PERMIT_TYPEHASH 0x6e71edae...). permit (0xd505accf) builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all remaining gas (GAS then STATICCALL), and reverts with INVALID_SIGNATURE unless the recovered address is non-zero and equal to the owner argument, then sets the allowance. A call at the block with a holder-signed permit returns normally; the same signature with another owner reverts with INVALID_SIGNATURE. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it. approve(address,uint256) sets msg.sender's allowance directly and returns true at the block. The pool pairs PYUSD (token0) with USDC (token1), holds reserves of about 2 units of each, and has 1,999,939 LP units, 1,000 of them at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: the recovery's STATICCALL takes its gas from the GAS opcode (bytes 0390910190855afa), so the EIP-8151 price rise alone does not break permit.
- Ruled out: an upgrade path: the tool read the address as not upgradeable; the factory sets token0 and token1 once through initialize, which only the factory may call.

### Questions

- Who holds the 1,998,939 LP units not at the zero address? Neither the factory nor its feeToSetter holds any; reading the Transfer logs would show whether they are the team's or other users', which decides whose.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
