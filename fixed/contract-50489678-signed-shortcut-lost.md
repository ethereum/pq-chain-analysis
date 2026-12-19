---
id: contract-50489678-signed-shortcut-lost
format: 2
title: Pool LP holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x50489678639d4e4cc00de5049d0a3465bfc7b7b4#code
  copies: 3
  family: b409f84bfcdf505956c97bbb3ecd5a88
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve spenders by a direct approve call, not a permit, once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: name()(string)
  is: CoinSwap V1
  says: the LP token's name is CoinSwap V1
  for:
  - what
- id: t0
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: t1
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: typehash
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the LP token uses the standard EIP-2612 permit type hash
  for:
  - what
- id: cmp
  bytecode: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  has: 73ffffffffffffffffffffffffffffffffffffffff8116158015906120c457508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b61212f57
  says: after the ecrecover call, permit requires the recovered address to be non-zero and equal to the owner argument,
    else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b56ac816e00818652135209eeb69aa099ac6dba2f6ce52bddf274128aef829f9e0b65dac31d4730a47315361d0072aa1b7a601e4474ce8954f400f5f649c22bf5'
  is: ''
  says: 'a permit signed with private key 1 for its own address 0x7E5F…5Bdf succeeds: an ECDSA signature of the
    owner sets the approval'
  for:
  - evidence-1
  - what
- id: permitbad
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b56ac816e00818652135209eeb69aa099ac6dba2f6ce52bddf274128aef829f9e0b65dac31d4730a47315361d0072aa1b7a601e4474ce8954f400f5f649c22bf5'
  reverts_with: CSWP:02
  says: 'the same signature for another owner is refused: the recovered address must be the owner'
  for:
  - evidence-1
  - what
- id: noerc
  selector: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner by ERC-1271
  for:
  - evidence-1
  - what
- id: noerc2
  selector: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner by the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: approve
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  is: true
  says: a holder can set an allowance by calling approve itself, without a signature
  for:
  - action
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  is: 636940000000000
  says: the pool holds 0.00063694 WETH
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  is: 1000000
  says: the pool holds 1 USDT
  for:
  - evidence-2
- id: supply
  call: '0x50489678639d4e4cc00de5049d0a3465bfc7b7b4'
  fn: totalSupply()(uint256)
  is: 785000318470000000000
  says: 785 LP tokens are in issue
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50489678, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified CoinSwap V1 WETH/USDT pair whose permit accepts only the ECDSA-recovered named
    owner (CSWP:02 otherwise), no ERC-1271 path; direct approve still works, so this is a migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. Bytecode evidence backed by read-only calls; a candidate. The refuter agreed.
    Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp shows permit requires recovered == owner, permitok/permitbad confirm on chain, no ERC-1271 selectors, and a direct approve from the holder returns true"
  claims: "71b0e8ff8c5b0a9b2a0194ecfd0e6554e9864ee0e2598ae57b5077d64dcbaafe"
related: []
---

## What happens

This CoinSwap V1 pool of WETH and USDT has an LP token that accepts a permit: an approval signed with the holder's ECDSA key. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- The [pool code](https://etherscan.io/address/0x50489678639d4e4cc00de5049d0a3465bfc7b7b4#code) accepts a permit only when the recovered signer is the named owner; it has no ERC-1271 path.
- At the block the [pool](https://etherscan.io/address/0x50489678639d4e4cc00de5049d0a3465bfc7b7b4) holds 0.00064 WETH and 1 USDT, against 785 LP tokens in issue.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name() 'CoinSwap V1', symbol CSWPLT, token0 WETH, token1 USDT). permit (selector 0xd505accf) reverts 'CSWP:01' past the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae…26c9 and the owner's nonce (incremented in storage), calls the ecrecover precompile with STATICCALL forwarding all remaining gas (bytecode 0x2037-0x2038), then requires the recovered address to be non-zero and equal to the owner argument (0x2075-0x20c8), else reverts 'CSWP:02'; on success it calls the internal approve. At the block a permit signed by private key 1 for its own address succeeds as an eth_call, and the same signature with another owner reverts 'CSWP:02'. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; approve (0x095ea7b3) called by the holder itself still sets the allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the runtime code (noerc, noerc2).
- Ruled out: a fixed gas amount to the precompile: the ecrecover STATICCALL at 0x2038 takes GAS, all remaining gas; the other STATICCALLs in the code go to token contracts after an EXTCODESIZE check.
- Ruled out: a second signed path: the code has one call to the recovery precompile, the one in permit.
- Ruled out: a rated issue: no other party holds a permit and acts on it later; a permit is spent when it is submitted, and the holder can approve directly (approve).
- Ruled out: an unused address: the pool is initialized (token0 and token1 set) and has 785 LP tokens in issue (supply).
- Ruled out: copies: the study counts 3 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
