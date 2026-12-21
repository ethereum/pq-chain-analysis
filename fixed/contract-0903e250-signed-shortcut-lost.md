---
id: contract-0903e250-signed-shortcut-lost
format: 2
title: Suniswap LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  code: bytecode
  code_url: https://etherscan.io/address/0x0903e250ebc67853c6d824806d474ff72bb2dce0#code
  copies: 9
  family: a0b57b445cae2616614a71e616b86cab
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: name()(string)
  is: Suniswap LP Token
  says: the token calls itself the Suniswap LP Token
  for:
  - what
- id: permit-sel
  selector: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  has: 5afa158015611810573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906118465750886001600160a01b0316816001600160a01b0316145b611897
  says: the recovery gets all remaining gas, and the recovered address must be non-zero and equal to the owner argument,
    else it jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: permit-str
  bytecode: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  has: 53756e69737761703a20494e56414c49445f5349474e4154555245
  says: 'the revert reason after the comparison is ''Suniswap: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Suniswap: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the holder is refused with the signature error
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any address can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token0
  call: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: token0()(address)
  is: '0x3a49360098cf9061630211874398ec75704c0595'
  says: the pool's first token is SUEX
  for:
  - evidence-3
- id: token1
  call: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: token1()(address)
  is: '0x4a22a69e45ab29f9f7276b0267797474daf1f27c'
  says: the pool's second token is SUNI
  for:
  - evidence-3
- id: suex-held
  call: '0x3a49360098cf9061630211874398ec75704c0595'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  is: '3082331121763139805780'
  says: the SUEX the pool holds, equal to its reserve
  for:
  - evidence-3
  - whose
- id: suni-held
  call: '0x4a22a69e45ab29f9f7276b0267797474daf1f27c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  is: '255358791437563957'
  says: the SUNI the pool holds, equal to its reserve
  for:
  - evidence-3
  - whose
- id: reserves
  storage: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  slot: '8'
  is: '0x612007c8000000000000038b3777c5e8b8350000000000a717eff05a77416254'
  says: the stored reserves match the balances held, and their last update is timestamp 0x612007c8 (2021-08-20)
  for:
  - evidence-3
  - what
  - whose
- id: supply
  call: '0x0903e250ebc67853c6d824806d474ff72bb2dce0'
  fn: totalSupply()(uint256)
  is: '23066856877842659000'
  says: LP tokens in circulation, which claim the reserves
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0903e250, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Suniswap SUEX-SUNI pool (unverified code, a Uniswap V2 copy, read from the bytecode): its LP
    token''s permit reverts unless ECDSA recovers the holder (no ERC-1271), and approve is a direct call. A holder
    whose account takes real code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL.
    Dormant: reserves last changed in August 2021 (storage slot 8), but any holder can still act. The richest of
    the 8 other pools on this code, 0xae4b0247, gets a row added from this one. A candidate: unverified code. The
    refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal owner (bytecode check, bad-signature revert) while approve works by direct call (approve-call true); reserves match balances"
  claims: "6ed0768e98dd77b34f39ce73142da6c029bbafe35aa46b0211ece208e76767bb"
related: []
---

## What happens

This pool's LP token lets a holder approve a spender by signing a permit, checked with ECDSA against the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still call approve directly. Reserves last changed in Aug 2021.

## Evidence

- [permit](https://etherscan.io/address/0x0903e250ebc67853c6d824806d474ff72bb2dce0#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x0903e250ebc67853c6d824806d474ff72bb2dce0#code) is a direct call any holder can make without a signature.
- The pool holds [SUEX](https://etherscan.io/token/0x3a49360098cf9061630211874398ec75704c0595?a=0x0903e250ebc67853c6d824806d474ff72bb2dce0) and SUNI equal to its reserves, which back its LP holders' tokens.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode: a Uniswap V2 style pair (name 'Suniswap LP Token', symbol SEG; selectors swap, mint, burn, skim, sync, permit). permit (0xd505accf) builds the EIP-2612 digest with PERMIT_TYPEHASH 0x6e71edae... and DOMAIN_SEPARATOR, calls the ecrecover precompile with all remaining gas (GAS then STATICCALL at offset 0x17fe), then requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'Suniswap: INVALID_SIGNATURE'; on success it sets the allowance. It is the code's only recovery; every other STATICCALL is a balanceOf or a factory read. approve (0x095ea7b3) sets the caller's allowance with no signature. The pair holds SUEX (token0) and SUNI (token1) equal to its stored reserves; storage slot 8 packs the reserves with blockTimestampLast 1629489096 (2021-08-20), so no swap, mint, burn or sync has run since. LP supply is about 23.07 tokens, 1000 wei of it locked at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has one recovery and no isValidSignature selector (0x1626ba7e absent from the bytecode).
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), no constant.
- Ruled out: a closed path: permit runs at the block (a bad signature reverts with the signature error, no pause or owner gate); the pool is idle (reserves unchanged since August 2021, no calls in the 90 days to the block per the study's data), but any holder can still permit, transfer or burn.
- Ruled out: another signed act: swap, mint, burn, skim and sync are direct calls with no signature.
- Ruled out: PQ-15: a permit is checked in the same call that uses it; nobody acts on it beforehand.
- Ruled out: copies: the study counts 8 more addresses running this code (the richest holds about $295, 0xae4b02471081b395a4623766056a759ef2323047); the dossier lists none by address, and their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
