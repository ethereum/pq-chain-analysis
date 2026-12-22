---
id: uniswapv2pair-22bd1ad7-signed-shortcut-lost
format: 2
title: UNI-V2 holders of this pair whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x22bd1ad7d4981b979bb544d84de86432447d9050#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5732
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: name
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the LP token's name is Uniswap V2
  for:
  - what
- id: symbol
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: symbol()(string)
  args: []
  is: UNI-V2
  says: the LP token's symbol is UNI-V2
  for:
  - notes
- id: t0
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: t1
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: factory
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: factory()(address)
  args: []
  is: '0xbb50d3e3ca285d5b521eb32ce2a53ad1e6c7d17b'
  says: the pair's factory is 0xbb50d3e3...d17b
  for:
  - notes
- id: factory-pair
  call: '0xbb50d3e3ca285d5b521eb32ce2a53ad1e6c7d17b'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  says: the factory lists this address as its WETH/USDT pair
  for:
  - notes
- id: pairs
  call: '0xbb50d3e3ca285d5b521eb32ce2a53ad1e6c7d17b'
  fn: allPairsLength()(uint256)
  args: []
  is: '12'
  says: the factory has created 12 pairs
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  is: '1588841955685740672'
  says: the pair holds 1.59 WETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  is: '2867904568'
  says: the pair holds 2,867.904568 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1588841955685740672'
  - '2867904568'
  - '1794967247'
  says: the reserves last changed at timestamp 1794967247 (2026-11-18)
  for:
  - what
- id: supply
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: totalSupply()(uint256)
  args: []
  is: '63664986731219'
  says: the LP supply is 63,664,986,731,219 units
  for:
  - whose
- id: zero-holds
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0xbb50d3e3ca285d5b521eb32ce2a53ad1e6c7d17b'
  fn: feeTo()(address)
  args: []
  is: '0xe04d39bb1477032c0c727523618d39c33bd5307c'
  says: the factory's fee recipient is 0xe04d39bb...307c
  for:
  - whose
- id: feeto-lp
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe04d39bb1477032c0c727523618d39c33bd5307c'
  is: '742795378239'
  says: the fee recipient holds 742,795,378,239 LP units, about 1% of supply
  for:
  - whose
- id: self-lp
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: recover
  source: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  file: 'null'
  line: 200
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  file: 'null'
  line: 201
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''UniswapV2: INVALID_SIGNATURE'');'
  says: the recovered address must be nonzero and equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  file: 'null'
  lines:
  - 173
  - 175
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: permit-revert
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover to the owner reverts
  for:
  - what
- id: approve
  call: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x22bd1ad7d4981b979bb544d84de86432447d9050'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22bd1ad7, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (verified UniswapV2Pair-fork WETH/USDT, richest copy in use of the removed
    never-used pair). permit requires ecrecover == owner (no ERC-1271) beside approve; 1.59 WETH and 2,867.90 USDT;
    swaps up to the block; LP ~91% in a farm for its stakers (users). INFORMATIONAL PQ-19, liveness. Refuter agreed
    with no objection.'
related: []
---

## What happens

This Uniswap V2-fork pair (WETH/USDT, 1.59 WETH and 2,867.90 USDT held) accepts a permit only when an ECDSA signature recovers to the named owner. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-11-18.

## Evidence

- [permit](https://etherscan.io/address/0x22bd1ad7d4981b979bb544d84de86432447d9050#code) recovers the signer with ecrecover and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x22bd1ad7d4981b979bb544d84de86432447d9050#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Verified UniswapV2Pair (Solidity 0.5.16), LP token name Uniswap V2, symbol UNI-V2, token0 WETH, token1 USDT, created by the fork factory 0xbb50d3e3ca285d5b521eb32ce2a53ad1e6c7d17b, which lists it as its WETH/USDT pair (12 pairs). permit (UniswapV2ERC20, line 191) checks the deadline, builds the EIP-712 digest with nonces[owner]++, recovers with ecrecover (line 200) and requires a nonzero result equal to the owner named in the call (line 201) before setting the allowance. approve (line 173) sets the caller's own allowance with no signature. Nothing calls the owner's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so that owner's permits revert with 'UniswapV2: INVALID_SIGNATURE'; a delegated account still recovers. The pair has no owner and no upgrade path. LP supply 63,664,986,731,219 units: 1,000 at the zero address, 742,795,378,239 with the factory's fee recipient, none at the pair, the rest with other holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An unused or retired address: it holds 1.59 WETH and 2,867.90 USDT, its reserves changed on 2026-11-18, and most of its LP supply sits with holders other than the zero address, the fee recipient and the pair.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit has no such branch.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery is a plain ecrecover given all gas but 1/64, not a fixed amount.
- Ruled out: The family's card: the never-used pair 0xcb9aef31e7b2359b769a735f485bc7040ede25ec, which carried it, was removed in this review; this pair, its richest copy in use, carries the card. Pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
