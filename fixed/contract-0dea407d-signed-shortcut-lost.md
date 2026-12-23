---
id: contract-0dea407d-signed-shortcut-lost
format: 2
title: SafuSwap-LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  code: bytecode
  code_url: https://etherscan.io/address/0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a#code
  copies: 3
  family: c5f76be0c7b0552d378f719fa41565cb
  upgradeable: 'no'
value:
  usd: 187
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: symbol()(string)
  is: SafuSwap-LP
  says: the token's symbol is SafuSwap-LP
  for:
  - what
- id: token0
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: token1()(address)
  is: '0xc1b9c06167cdd15742df63bfd9cdda28dc52eb1f'
  says: the pool's second token is KPEPE
  for:
  - what
- id: kpepe
  call: '0xc1b9c06167cdd15742df63bfd9cdda28dc52eb1f'
  fn: symbol()(string)
  is: KPEPE
  says: the second token's symbol is KPEPE
  for:
  - what
- id: reserves
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 103901903280274340
  - 996901346900471494630410
  - 1690377107
  says: the reserves last changed at 1690377107 (2023-07-26)
  for:
  - what
- id: supply
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: totalSupply()(uint256)
  is: 321321627713444260895
  says: the pool token has a supply at this address
  for:
  - what
- id: permit-ok
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c440fde9a9ae2e9007e91fc4bebc5eceb971bbe72810396002e3ab4c6a7d75ace6edacca61344b7f68bc0cb36760c93667ab57a2f4f38918ff8082abf22d54623'
  is: 0x
  says: 'a permit signed with the owner''s ECDSA key succeeds at the block: the signed path is open'
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c440fde9a9ae2e9007e91fc4bebc5eceb971bbe72810396002e3ab4c6a7d75ace6edacca61344b7f68bc0cb36760c93667ab57a2f4f38918ff8082abf22d54623'
  reverts_with: 'SafuSwap: INVALID_SIGNATURE'
  says: the same signature for an owner it does not recover to is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: test-signer
  code: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: delegation
  says: the account whose permit succeeds holds an EIP-7702 delegation
  for:
  - what
- id: invalid-sig-text
  bytecode: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  has: 53616675537761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text SafuSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: match
  bytecode: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  has: 1615801590611d6e57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after the recovery the code requires a non-zero address equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
- id: approve-ok
  call: '0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: approve succeeds for an arbitrary caller with no signature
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
- who: r-0dea407d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SafuSwap WETH/KPEPE pool token (unverified), idle since July 2023: permit accepts only a non-zero
    recovery equal to the owner, no ERC-1271; a valid permit succeeds at the block and approve works directly. INFORMATIONAL
    PQ-19 notice; candidate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only a non-zero recovery equal to the owner, no 1271 selector in the bytecode, approve is a direct call; every check re-ran with the same result at the block"
  claims: "c6cca581b8090d9c19f2d54fb2519e9d252293a08ae58e67185f64f324860951"
related: []
---

## What happens

This SafuSwap WETH/KPEPE pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its reserves last changed in July 2023.

## Evidence

- [permit](https://etherscan.io/address/0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a#code) accepts a signature only when the recovered address equals the holder, and never asks the holder's account.
- [approve](https://etherscan.io/address/0x0dea407d1ce152edfec12b1c4bb087c8f0d4748a#code) is open to any caller and takes no signature.

## Reviewer notes

### Mechanism

Unverified code (solc 0.5 Uniswap V2 pair layout, revert texts 'SafuSwap: ...'). permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH, calls the ecrecover precompile with all remaining gas, and requires the recovered address to be non-zero and equal to the owner argument (bytecode at 0x1d35-0x1d6d), else it reverts 'SafuSwap: INVALID_SIGNATURE'. A call at the block with a valid permit signed by the key of 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf (an account that holds an EIP-7702 delegation) succeeds, and the same signature with another owner reverts with that text: the signed path is open at the block. Nothing in the code calls the holder's account: neither isValidSignature selector is present. approve (0x095ea7b3) returns true for an arbitrary caller with no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so its permits revert; approve stays. getReserves shows the last reserve update at 1690377107 (2023-07-26): no swap, mint, burn or sync since then.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and the bytecode compares the recovered address directly with the owner argument.
- Ruled out: a closed signed path: a valid permit succeeds in a call at the block; the code has no pause.
- Ruled out: an unused or implementation-only address: token0, token1 and a supply of 321.32 LP are set here, and the pool holds 0.1039 WETH as reserves.
- Ruled out: a failure with nobody migrating: permit forwards all remaining gas to the recovery (GAS before STATICCALL), so no fixed gas amount exists.
- Ruled out: the two other addresses with this code were not examined; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
