---
id: btswappairtoken-a3c849d1-signed-shortcut-lost
format: 2
title: BPT holders of this Btswap pair whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  name: BtswapPairToken
  code: verified
  code_url: https://etherscan.io/address/0xa3c849d1babe185683724d38aceaeae0fe49bfe9#code
  copies: 1
value:
  usd: 8198
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: name
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: name()(string)
  args: []
  is: Btswap Pair Token
  says: the LP token's name is Btswap Pair Token
  for:
  - what
- id: symbol
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: symbol()(string)
  args: []
  is: BPT
  says: the LP token's symbol is BPT
  for:
  - notes
- id: t0
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: token0()(address)
  args: []
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: token0 of the pair is DAI
  for:
  - what
- id: t1
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: factory
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: factory()(address)
  args: []
  is: '0x1fed2e360a5afb2ac4b047102a7012a57f3c8cab'
  says: the pair's factory is 0x1fed2e36...8cab
  for:
  - notes
- id: router
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: router()(address)
  args: []
  is: '0xa4dc97a565e2364cdeb4efe38c0f153bccb62b01'
  says: the pair's router is 0xa4dc97a5...2b01
  for:
  - notes
- id: factory-pair
  call: '0x1fed2e360a5afb2ac4b047102a7012a57f3c8cab'
  fn: getPair(address,address)(address)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  says: the factory lists this address as its DAI/WETH pair
  for:
  - notes
- id: pairs
  call: '0x1fed2e360a5afb2ac4b047102a7012a57f3c8cab'
  fn: allPairsLength()(uint256)
  args: []
  is: '20'
  says: the factory has created 20 pairs
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  is: '4097553985918555978658'
  says: the pair holds 4,097.55 DAI
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  is: '2273407507052026464'
  says: the pair holds 2.27 WETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '4097553985918555978658'
  - '2273407507052026464'
  - '1794968303'
  says: the reserves last changed at timestamp 1794968303 (2026-11-18)
  for:
  - what
- id: supply
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: totalSupply()(uint256)
  args: []
  is: '94106010974638798067'
  says: the LP supply is about 94.11 tokens
  for:
  - whose
- id: zero-holds
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0x1fed2e360a5afb2ac4b047102a7012a57f3c8cab'
  fn: feeTo()(address)
  args: []
  is: '0x922897fbeb17387c728bbf5165a567a5fc13201d'
  says: the factory's fee recipient is 0x922897fb...201d
  for:
  - whose
- id: feeto-lp
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x922897fbeb17387c728bbf5165a567a5fc13201d'
  is: '104270147143570652'
  says: the fee recipient holds about 0.10 LP tokens
  for:
  - whose
- id: self-lp
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: router-lp
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4dc97a565e2364cdeb4efe38c0f153bccb62b01'
  is: '0'
  says: the router holds none of the LP tokens
  for:
  - whose
- id: recover
  source: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  file: BtswapPairToken.sol
  line: 540
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  file: BtswapPairToken.sol
  line: 541
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "BtswapPairToken: INVALID_SIGNATURE");'
  says: the recovered address must be nonzero and equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  file: BtswapPairToken.sol
  lines:
  - 513
  - 515
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: permit-revert
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'BtswapPairToken: INVALID_SIGNATURE'
  says: a permit whose signature does not recover to the owner reverts
  for:
  - what
- id: approve
  call: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lib
  bytecode: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  has: 7340b45fcc6c694fd9ecf8cb0041ff3f28164dbc9f
  says: the linked library's address is pushed as a constant in the code
  for:
  - notes
- id: no-1271
  bytecode: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa3c849d1babe185683724d38aceaeae0fe49bfe9'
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
- who: r-a3c849d1, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (BtswapPairToken DAI/WETH, richest copy in use of the retired Btswap pair).
    permit requires ecrecover == owner (no ERC-1271) beside approve; 4,097.55 DAI and 2.27 WETH; swap on 2026-11-18;
    LP with two accounts without code since 2020 (users). INFORMATIONAL PQ-19, liveness. Refuter agreed with no
    objection.'
related: []
---

## What happens

This Btswap pair (DAI/WETH, 4,097.55 DAI and 2.27 WETH held) accepts a permit only when an ECDSA signature recovers to the named owner. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-11-18.

## Evidence

- [permit](https://etherscan.io/address/0xa3c849d1babe185683724d38aceaeae0fe49bfe9#code) recovers the signer with ecrecover and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xa3c849d1babe185683724d38aceaeae0fe49bfe9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Verified BtswapPairToken, a Uniswap V2-fork pair whose mint, burn and swap only its router 0xa4dc97a565e2364cdeb4efe38c0f153bccb62b01 may call; LP token name Btswap Pair Token, symbol BPT, token0 DAI, token1 WETH; its factory 0x1fed2e360a5afb2ac4b047102a7012a57f3c8cab lists it as its DAI/WETH pair (20 pairs). permit (BtswapERC20, line 531) checks the deadline, builds the EIP-712 digest with nonces[owner]++, recovers with ecrecover (line 540) and requires a nonzero result equal to the owner named in the call (line 541) before setting the allowance. approve (line 513) sets the caller's own allowance with no signature. Nothing calls the owner's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so that owner's permits revert with 'BtswapPairToken: INVALID_SIGNATURE'; a delegated account still recovers. The pair has no owner and no upgrade path; its delegate-calls go to the linked library 0x40b45fcc6c694fd9ecf8cb0041ff3f28164dbc9f, a constant in the code. LP supply 94,106,010,974,638,798,067 units: 1,000 at the zero address, 104,270,147,143,570,652 with the factory's fee recipient, none at the pair or the router, the rest with other holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An unused or retired address: it holds 4,097.55 DAI and 2.27 WETH, its reserves changed on 2026-11-18, and almost all of its LP supply sits with holders other than the zero address, the fee recipient, the router and the pair.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit has no such branch.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery is a plain ecrecover given all gas but 1/64, not a fixed amount.
- Ruled out: The delegate-call in the code: it goes to the linked library 0x40b45fcc6c694fd9ecf8cb0041ff3f28164dbc9f, pushed as a constant, not to an upgradeable target or a signature check.
- Ruled out: The family's card: the retired pair 0xb641745f464dff331b33d2ea3ccccc1f20b01fd2, which carried it, was removed in this review; this pair, its richest copy in use, carries the card. Pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The filed card btswap-cc3f2661-signed-shortcut-lost is about another contract (BTswap at 0xcc3f2661a91e0f518928b33a0a7a403e9ea6404f) and does not conflict.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
