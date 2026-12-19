---
id: contract-35910dd7-signed-shortcut-lost
format: 2
title: FFFSwap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  code: decompiled
  code_url: code/0x9da1a395afeea0d84f071f994a4b60e566feb87373a431d163fa87274b02be25.sol
  copies: 10
  family: da93f260a811878a1dad70349d4b6ffe
  upgradeable: 'no'
value:
  usd: 772
  whose: users
  basis: held
activity:
  txs_90d: 68
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  has: 855afa1580156116c6573d
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  has: 6001600160a01b038116158015906116fc5750886001600160a01b0316816001600160a01b0316145b61174d57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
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
  bytecode: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: name()(string)
  args: []
  is: FFFSwap LP
  says: the token's name is FFFSwap LP
  for:
  - what
- id: token0
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: token0()(address)
  args: []
  is: '0x5a39d7c23caca089b1bd399fe8878c7fc2090699'
  says: token0 of the pair is 0x5a39d7c2...0699
  for:
  - what
- id: token1
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: ffs-sym
  call: '0x5a39d7c23caca089b1bd399fe8878c7fc2090699'
  fn: symbol()(string)
  args: []
  is: FFS
  says: token0's symbol is FFS
  for:
  - what
- id: factory-pair
  call: '0x41060a0d3b9a15a4d01343f4e07360505912dbe8'
  fn: getPair(address,address)(address)
  args:
  - '0x5a39d7c23caca089b1bd399fe8878c7fc2090699'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  says: the factory lists this address as its FFS/WETH pair
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  is: '427627477757284314'
  says: the pair holds 0.427627477757284314 WETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '167853764527298394232194888'
  - '427627477757284314'
  - '1794712571'
  says: the reserves last changed at timestamp 1794712571 (2026-11-15)
  for:
  - evidence-2
- id: supply
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: totalSupply()(uint256)
  args: []
  is: '8237899344958480068537'
  says: the LP token supply is 8,237.899344958480068537 tokens
  for:
  - evidence-2
  - whose
- id: zero-holds
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP base units sit at the zero address
  for:
  - evidence-2
  - whose
- id: feeto
  call: '0x41060a0d3b9a15a4d01343f4e07360505912dbe8'
  fn: feeTo()(address)
  args: []
  is: '0xb2165ae3f8f2d2c753ada48f936bc921e91a8ae2'
  says: the factory's fee recipient is 0xb2165ae3...8ae2
  for:
  - whose
- id: feeto-lp
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb2165ae3f8f2d2c753ada48f936bc921e91a8ae2'
  is: '42305762502164673801'
  says: the fee recipient holds 42.305762502164673801 of the LP tokens
  for:
  - whose
- id: self-lp
  call: '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35910dd7ff9b93ad2f382455bcf99dcb77184c98'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: copy-name
  call: '0x06ecbe5aefc6eb2563ad71f534e6b88123bf91f7'
  fn: name()(string)
  args: []
  is: FFFSwap LP
  says: the copy 0x06ecbe5a...91f7 is also named FFFSwap LP
  for:
  - notes
- id: copy-factory
  call: '0x06ecbe5aefc6eb2563ad71f534e6b88123bf91f7'
  fn: factory()(address)
  args: []
  is: '0x41060a0d3b9a15a4d01343f4e07360505912dbe8'
  says: the copy 0x06ecbe5a...91f7 comes from the same factory
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-35910dd7, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniV2-fork pair FFFSwap LP (FFS/WETH; 10 addresses): permit requires a nonzero recovery
    equal to the named owner (no ERC-1271) beside approve. 0.4276 WETH, reserves last changed 2026-11-15, LP mostly
    with providers (users). LOW -> INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter agreed with no
    objection.'
related: []
---

## What happens

This FFFSwap LP pair (FFS/WETH, 0.427627477757284314 WETH held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x35910dd7ff9b93ad2f382455bcf99dcb77184c98#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.
- [The pair](https://etherscan.io/address/0x35910dd7ff9b93ad2f382455bcf99dcb77184c98#code) last changed its reserves on 2026-11-15; its LP supply sits with holders other than the zero address.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name FFFSwap LP, symbol FFS-LP; token0 FFS 0x5a39d7c23caca089b1bd399fe8878c7fc2090699, token1 WETH; factory 0x41060a0d3b9a15a4d01343f4e07360505912dbe8, which lists it as the FFS/WETH pair), read from the runtime code with the decompiler as a lead. permit (0xd505accf) builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all gas but 1/64 (a failed call reverts), and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner and no upgrade path; nothing can change the check. It holds 0.427627477757284314 WETH and no ETH; its LP supply is 8,237.899344958480068537 tokens, of which the zero address holds 1,000 base units and the factory's fee recipient 42.305762502164673801.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: An unused or retired pair: its reserves last changed on 2026-11-15, its LP supply sits with holders other than the zero address, and the dossier counts 68 transactions to it in the 90 days to the block.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; the dossier lists no replay.
- Ruled out: Copies: 10 addresses run this code; the richest in the study's data, 0x06ecbe5aefc6eb2563ad71f534e6b88123bf91f7, is another FFFSwap LP pair of the same factory; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Verified source: none; the tool found none for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
