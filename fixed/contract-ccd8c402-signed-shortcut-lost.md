---
id: contract-ccd8c402-signed-shortcut-lost
format: 2
title: Bitberry LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  code: decompiled
  code_url: code/0xd8fc4ae7559039dfc5dab2508df15d5b895e60b5ef22d4162c0bd49521568b75.sol
  copies: 18
  family: f1e52438933abe07578b4d01e78b7326
  upgradeable: 'no'
value:
  usd: 4337
  whose: users
  basis: held
activity:
  txs_90d: 1751
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  has: 855afa1580156116ca573d
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  has: 6001600160a01b038116158015906117005750886001600160a01b0316816001600160a01b0316145b61175157
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  fn: name()(string)
  args: []
  is: Bitberry LP Token
  says: the token's name is Bitberry LP Token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  is: '0'
  says: the pair holds no ETH
  for:
  - what
- id: zero-holds
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP base units sit at the zero address; holders own the rest
  for:
  - what
  - whose
- id: factory
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  fn: factory()(address)
  args: []
  is: '0x5d8d3bbe66076e844c82b989f8430fa92cf67dba'
  says: the pair's factory is 0x5d8d3bbe66076e844c82b989f8430fa92cf67dba
  for:
  - notes
- id: getpair
  call: '0x5d8d3bbe66076e844c82b989f8430fa92cf67dba'
  fn: getPair(address,address)(address)
  args:
  - '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  says: the factory lists this address as its UNI/WETH pair
  for:
  - what
- id: reserves
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  data: '0x0902f1ac'
  is: '0x00000000000000000000000000000000000000000000001694a5d01c1746df1900000000000000000000000000000000000000000000000010ad2e17c3c06810000000000000000000000000000000000000000000000000000000006afcfdb7'
  says: 'getReserves: the reserves were last updated at timestamp 1794964919, 2026-11-18'
  for:
  - notes
- id: supply
  call: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  fn: totalSupply()(uint256)
  args: []
  is: '21401265040612996416'
  says: the LP token supply is 21.401265040612996416 tokens
  for:
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  is: '1201667355181082640'
  says: the pair holds 1.20166735518108264 WETH
  for:
  - what
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  is: '416539565729448910617'
  says: the pair holds 416.539565729448910617 UNI
  for:
  - what
- id: router
  call: '0xf18d3bb8ea8612fe9289921fcd0f14c8d3e39d05'
  fn: factory()(address)
  args: []
  is: '0x5d8d3bbe66076e844c82b989f8430fa92cf67dba'
  says: router 0xf18d3bb8ea8612fe9289921fcd0f14c8d3e39d05 serves this pair's factory
  for:
  - evidence-2
- id: tx-permit
  tx: '0x05a3cfe29978cca856a06bdcb6a5b6182729a9019d991862989c046a56890abf'
  to: '0xf18d3bb8ea8612fe9289921fcd0f14c8d3e39d05'
  ok: true
  says: a removeLiquidityETHWithPermit call to the router on 2021-03-05 succeeded
  for:
  - evidence-2
- id: log-permit
  logs: '0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 11980458
  to: 11980458
  topics:
  - '0x00000000000000000000000038b31011c1659798d3c5f1572a253c29068cdbee'
  - '0x000000000000000000000000f18d3bb8ea8612fe9289921fcd0f14c8d3e39d05'
  count: 1
  says: in that block the pair logged an Approval from 0x38b31011c1659798d3c5f1572a253c29068cdbee to the router
  for:
  - evidence-2
- id: copy-code
  code: '0xfaae527d5497d24f78f11097e45b90406567d81e'
  is: contract
  bytes: 8837
  says: copy 0xfaae527d5497d24f78f11097e45b90406567d81e has code of the same length
  for:
  - notes
- id: copy-reserves
  call: '0xfaae527d5497d24f78f11097e45b90406567d81e'
  is: '0x0000000000000000000000000000000000000000000000cc3d3b1532b88a51c10000000000000000000000000000000000000000000000001d0243d5d1a6c3d4000000000000000000000000000000000000000000000000000000006afd076b'
  says: copy 0xfaae527d...d81e last updated its reserves at timestamp 1794967403 (November 2026)
  data: '0x0902f1ac'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ccd8c402, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniV2-fork pair ''Bitberry LP Token'' (UNI/WETH; 18 copies, richest 0xfaae...e81e
    left to the family card): permit requires a nonzero ecrecover == owner, no ERC-1271; approve does the same act.
    In use (reserves updated 2026-11-18); holds 416.54 UNI and 1.2017 WETH for LP holders. Re-rated LOW -> INFORMATIONAL
    PQ-19, liveness, candidate. Refuter agreed with no objection.'
related: []
---

## What happens

This Bitberry LP Token pair (UNI/WETH) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. It holds 416.54 UNI and 1.2017 WETH for its LP holders.

## Evidence

- [Runtime code](https://etherscan.io/address/0xccd8c402a4b91ab59a50d30dbbdb29f1faec411d#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.
- [A remove-liquidity-with-permit call on 2021-03-05](https://etherscan.io/tx/0x05a3cfe29978cca856a06bdcb6a5b6182729a9019d991862989c046a56890abf) through the router logged the owner's Approval on this pair.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (name Bitberry LP Token, symbol BLP; token0 UNI, token1 WETH; factory 0x5d8d3bbe...7dba); read from my own disassembly, the decompiler as a lead. permit (0xd505accf) builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all remaining gas, and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance with no signature. The router's remove-liquidity-with-permit functions call this permit; a holder can approve the router and call the plain remove-liquidity function instead. No ERC-1271 path. The pair has no owner and no setter; nothing can change the check. Its 27 selectors are the standard Uniswap V2 pair interface.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: Unused address: its reserves were last updated on 2026-11-18 and it holds 416.54 UNI and 1.2017 WETH; its LP supply sits with holders other than the zero address.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount.
- Ruled out: Copies: 18 addresses run this code; the richest, 0xfaae527d5497d24f78f11097e45b90406567d81e, updated its reserves in November 2026; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: No verified source on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
