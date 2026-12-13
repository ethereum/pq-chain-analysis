---
id: contract-2583c6ad-signed-shortcut-lost
format: 2
title: KFCSwap pool token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; approve by a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  code: bytecode
  code_url: https://etherscan.io/address/0x2583c6ad7582498064c1b7682f7065518fd80cc3#code
  copies: 3
  family: 6cbd52a9cc3c1cc5db62a344d203b438
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  fn: name()(string)
  is: KFCSwap Pool Token
  says: the token calls itself KFCSwap Pool Token
  for:
  - what
- id: token0
  call: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0xe63684bcf2987892cefb4caa79bd21b34e98a291'
  fn: symbol()(string)
  is: KFC
  says: the pool's second token (token1 of the pair) is KFC
  for:
  - what
- id: token1addr
  call: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  fn: token1()(address)
  is: '0xE63684BcF2987892CEfB4caA79BD21b34e98A291'
  says: token1 of the pair is the KFC token
  for:
  - notes
- id: recover
  bytecode: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  has: 6101e280820193601f1981019281900390910190855afa
  says: permit recovers the signer with a STATICCALL that passes all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  has: 6001600160a01b038116158015906117075750886001600160a01b0316816001600160a01b0316145b611758576040805162461bcd60e51b815260206004820152601a60248201527f4b4643537761703a20494e56414c49445f5349474e4154555245
  says: 'the recovered address must be non-zero and equal the owner argument, else permit reverts with ''KFCSwap:
    INVALID_SIGNATURE'''
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitapprove
  bytecode: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  has: 5b611763898989611cfb56
  says: after the signature check permit calls the allowance routine 0x1cfb with owner, spender and value
  for:
  - justification
  - what
- id: approve
  bytecode: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  has: 5b6000610b73338484611cfb56
  says: approve calls the same allowance routine 0x1cfb with the caller as owner and no signature
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so an owner with code is never asked
  for:
  - what
- id: tx
  tx: '0xa40983cc09c89513cbe31ed501774c2e993bc0d80a9f34db132ec471cb334876'
  to: '0x71e0a6b4472a433cad1fa2ce880ecb78c1f94a7c'
  ok: true
  says: a holder's router call that carried a permit for this pool succeeded
  for:
  - evidence-2
- id: nonce8258
  call: '0x2583c6ad7582498064c1b7682f7065518fd80cc3'
  fn: nonces(address)(uint256)
  args:
  - '0x8258aa5297bec728d29ca6db4b7f5395ec8c7465'
  is: '2'
  says: the holder who sent that transaction has used two permits here
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2583c6ad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x2583c6ad is an unverified KFCSwap WETH/KFC pool token copied from
    a Uniswap V2 pair whose permit sends all gas to the recovery and requires a non-zero result equal to the named
    owner or reverts ''KFCSwap: INVALID_SIGNATURE'', with no ERC-1271 path; approve sets the same allowance directly.
    A holder whose account takes real code loses permit only: PQ-19, INFORMATIONAL, liveness. Holder 0x8258.. used
    it twice in 2020 through the router''s removeLiquidityETHWithPermit. Bytecode evidence only, so it stays a candidate;
    whose is empty. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (compare bytecode, no 1271), approve sets same allowance via caller; tx 0xa409\u2026 is 0x8258's removeLiquidityETHWithPermit emitting Approval here"
  claims: "619c15131f114cbe85e6f87d3c550bb1101bb12344384d40b3dcace0dc915d78"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered signer to be the named owner (compare), approve calls the same allowance routine with no signature (approve), no ERC-1271 selector (no1271), and a real permit call is on record (tx, nonce8258)"
  claims: "619c15131f114cbe85e6f87d3c550bb1101bb12344384d40b3dcace0dc915d78"
related: []
---

## What happens

This KFCSwap WETH/KFC pool token lets a holder approve a spender by ECDSA permit or by calling approve directly. The permit signature must recover to the holder named in the call. A holder whose account takes real code loses permit (an EIP-7702 delegation still works) and keeps approve.

## Evidence

- [Code](https://etherscan.io/address/0x2583c6ad7582498064c1b7682f7065518fd80cc3#code): permit reverts with "KFCSwap: INVALID_SIGNATURE" unless the recovered address is the named owner.
- A holder used permit here through a router in this [transaction](https://etherscan.io/tx/0xa40983cc09c89513cbe31ed501774c2e993bc0d80a9f34db132ec471cb334876); its permit counter is 2.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair fork named KFCSwap Pool Token (token0 WETH, token1 KFC). permit (0xd505accf) jumps to 0x156e: it checks the deadline against block.timestamp, increments nonces[owner], builds the EIP-712 digest with the standard permit typehash, recovers it with a STATICCALL that passes all remaining gas (GAS at 0x16bf), and requires the result to be non-zero and equal to the owner argument, else reverts with 'KFCSwap: INVALID_SIGNATURE'; it then calls the allowance routine 0x1cfb(owner, spender, value). approve (0x095ea7b3, 0x0b66) calls the same routine 0x1cfb with CALLER as owner, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the selector 1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL passes all remaining gas (GAS then STATICCALL at 0x16bf).
- Ruled out: anything locked: approve gives the same allowance by a direct call, so a holder with real code loses only the signed approval.
- Ruled out: the two other addresses said to run this code were not examined; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
