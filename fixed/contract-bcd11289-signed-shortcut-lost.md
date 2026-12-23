---
id: contract-bcd11289-signed-shortcut-lost
format: 2
title: NOVALP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  code: decompiled
  code_url: code/0x4022cab68bca15eb6c5bb7573e7f47d00f9418aa7034503cd63c283340c524ed.sol
  copies: 30
  family: 32a807df69a5a6776e1d459cf7eb76d1
  upgradeable: 'no'
value:
  usd: 62
  whose: users
  basis: held
activity:
  txs_90d: 1182
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  has: 855afa1580156127f1573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561286557508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6128d757
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit signed by another key reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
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
  bytecode: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: name()(string)
  args: []
  is: NOVA LP Token
  says: the LP token's name is NOVA LP Token
  for:
  - what
- id: symbol
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: symbol()(string)
  args: []
  is: NOVALP
  says: the LP token's symbol is NOVALP
  for:
  - notes
- id: token0
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: token0()(address)
  args: []
  is: '0x7503b48e95146f2decb9fa5c055737a5b02b42eb'
  says: token0 of the pair is 0x7503b48e...42eb
  for:
  - what
- id: token1
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: bcc-sym
  call: '0x7503b48e95146f2decb9fa5c055737a5b02b42eb'
  fn: symbol()(string)
  args: []
  is: BCC
  says: token0's symbol is BCC
  for:
  - what
- id: factory-pair
  call: '0xfe87e130e2b13d842c4ca99f6e6567712f97c64d'
  fn: getPair(address,address)(address)
  args:
  - '0x7503b48e95146f2decb9fa5c055737a5b02b42eb'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  says: the factory lists this address as its BCC/WETH pair
  for:
  - notes
- id: pairs
  call: '0xfe87e130e2b13d842c4ca99f6e6567712f97c64d'
  fn: allPairsLength()(uint256)
  args: []
  is: '18'
  says: the factory has created 18 pairs
  for:
  - notes
- id: feeto
  call: '0xfe87e130e2b13d842c4ca99f6e6567712f97c64d'
  fn: feeTo()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: 'the factory''s protocol fee is off: no fee recipient holds LP'
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  is: '34241962300417249'
  says: the pair holds 0.0342 WETH
  for:
  - notes
- id: bcc
  call: '0x7503b48e95146f2decb9fa5c055737a5b02b42eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  is: '5954193225851348774'
  says: the pair holds 5,954,193,225,851,348,774 BCC base units
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '5954193225851348774'
  - '34241962300417249'
  - '1794826787'
  says: the reserves last changed at timestamp 1794826787 (2026-11-16)
  for:
  - notes
- id: supply
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: totalSupply()(uint256)
  args: []
  is: '140673989506266208'
  says: the LP supply is 140,673,989,506,266,208 units
  for:
  - whose
- id: zero-holds
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: self-lp
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: main-lp
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60a518fbbc32d1bedcc02c7d6c7dff5f477e1aec'
  is: '133462886955338230'
  says: 0x60a518fb...1aec holds about 95% of the LP supply
  for:
  - what
  - whose
- id: main-nonce
  call: '0xbcd112892ba95b880f2d329ddab241e60490cde7'
  fn: nonces(address)(uint256)
  args:
  - '0x60a518fbbc32d1bedcc02c7d6c7dff5f477e1aec'
  is: '271'
  says: the main holder's permit nonce here is 271
  for:
  - what
- id: main-code
  code: '0x60a518fbbc32d1bedcc02c7d6c7dff5f477e1aec'
  is: delegation
  says: the main holder's account carries an EIP-7702 delegation
  for:
  - what
- id: main-acct-nonce
  nonce: '0x60a518fbbc32d1bedcc02c7d6c7dff5f477e1aec'
  is: 3602
  says: the main holder's account has nonce 3602
  for:
  - notes
- id: copy-code
  code: '0xa5dd3190b8f994ccd4dba70b222c06b5f8d070f7'
  is: contract
  bytes: 15136
  says: the copy 0xa5dd3190...70f7 has runtime code of the same size
  for:
  - notes
- id: copy-name
  call: '0xa5dd3190b8f994ccd4dba70b222c06b5f8d070f7'
  fn: name()(string)
  args: []
  is: NOVA LP Token
  says: the copy 0xa5dd3190...70f7 is also named NOVA LP Token
  for:
  - notes
- id: copy-factory
  call: '0xa5dd3190b8f994ccd4dba70b222c06b5f8d070f7'
  fn: factory()(address)
  args: []
  is: '0xfe87e130e2b13d842c4ca99f6e6567712f97c64d'
  says: the copy was made by the same factory
  for:
  - notes
- id: copy-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5dd3190b8f994ccd4dba70b222c06b5f8d070f7'
  is: '7104370694746627976'
  says: the copy holds 7.10 WETH
  for:
  - notes
- id: copy-reserves
  call: '0xa5dd3190b8f994ccd4dba70b222c06b5f8d070f7'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1237777094471602668161'
  - '7104370694746627976'
  - '1794969335'
  says: the copy last updated its reserves at timestamp 1794969335 (2026-11-18)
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
- who: r-bcd11289, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NOVA LP pair BCC/WETH (30 addresses): permit requires a nonzero recovery equal to
    the named owner (no ERC-1271) beside approve. 0.0342 WETH; reserves changed 2026-11-16; 95% of LP with one EIP-7702
    account that still signs permits (users). Richest copy 0xa5dd...70f7 named in notes (pairs get no copy rows).
    LOW -> INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter agreed with no objection.'
related: []
---

## What happens

This NOVA LP Token pair (BCC/WETH) accepts a permit only when an ECDSA signature recovers to the named owner. Its main LP holder, an EIP-7702-delegated account, has used permit 271 times; the delegation keeps working. An owner whose account takes real code loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0xbcd112892ba95b880f2d329ddab241e60490cde7#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code with a migrator check in mint (name NOVA LP Token, symbol NOVALP; token0 BCC 0x7503b48e95146f2decb9fa5c055737a5b02b42eb, token1 WETH; factory 0xfe87e130e2b13d842c4ca99f6e6567712f97c64d, which lists it as its BCC/WETH pair, 18 pairs), read from the bytecode with the decompiler as a lead. permit (0xd505accf) checks the deadline, builds the EIP-712 digest, recovers with the precompile given all gas but 1/64 (a failed call reverts) and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. Neither isValidSignature selector is in the code. The pair has no owner and no upgrade path. LP supply 140,673,989,506,266,208 units: 1,000 at the zero address, none at the pair, 133,462,886,955,338,230 (about 95%) with 0x60a518fbbc32d1bedcc02c7d6c7dff5f477e1aec, an account delegated by EIP-7702 (nonce 3602) whose permit nonce here is 271; the dossier's two-week trace window shows its permits recovered through the router 0x7156b23feaf295e109d69148665bff737809cea4. Under EIP-8151 a delegated account still recovers, so this holder keeps permit unless it moves to real code. Reserves last changed on 2026-11-16; the pair holds 0.0342 WETH and 5,954,193,225,851,348,774 BCC base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: An unused or retired address: it holds 0.0342 WETH, its reserves changed on 2026-11-16, and about 95% of its LP supply sits with one holder whose permit nonce here is 271.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount, and the main holder's account is delegated, which still recovers.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: Copies: 30 addresses run this code; the richest in use is 0xa5dd3190b8f994ccd4dba70b222c06b5f8d070f7 (also NOVA LP Token, DTS/WETH, byte-identical code, 7.10 WETH, reserves updated 2026-11-18, same factory). Pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The old LOW rating and family-wide value ($13,534) and activity: a holder must move its own account to real code first, so this is a migration notice; this address holds about $62.
- Ruled out: Verified source: none on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
