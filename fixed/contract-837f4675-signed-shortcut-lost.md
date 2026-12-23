---
id: contract-837f4675-signed-shortcut-lost
format: 2
title: YOSHI LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x837f46759cebacee7987632b322262693860c5fb'
  code: bytecode
  code_url: https://etherscan.io/address/0x837f46759cebacee7987632b322262693860c5fb#code
  copies: 5
  family: f9327e94611cd26e1b7862141c049b3b
  upgradeable: 'no'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x837f46759cebacee7987632b322262693860c5fb'
  has: 5afa158015611800573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x837f46759cebacee7987632b322262693860c5fb'
  has: 6001600160a01b038116158015906118365750886001600160a01b0316816001600160a01b0316145b61188757
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x837f46759cebacee7987632b322262693860c5fb'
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
  bytecode: '0x837f46759cebacee7987632b322262693860c5fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x837f46759cebacee7987632b322262693860c5fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: name()(string)
  args: []
  is: YOSHI LP Token
  says: the LP token's name is YOSHI LP Token
  for:
  - what
- id: token0
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: token0()(address)
  args: []
  is: '0x4374f26f0148a6331905edf4cd33b89d8eed78d1'
  says: token0 of the pair is 0x4374f26f...78d1
  for:
  - what
- id: token0-symbol
  call: '0x4374f26f0148a6331905edf4cd33b89d8eed78d1'
  fn: symbol()(string)
  args: []
  is: YOSHI
  says: token0's symbol is YOSHI
  for:
  - notes
- id: token1
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: yoshi
  call: '0x4374f26f0148a6331905edf4cd33b89d8eed78d1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x837f46759cebacee7987632b322262693860c5fb'
  is: '47641404565841557119'
  says: the pair holds about 47.64 YOSHI
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x837f46759cebacee7987632b322262693860c5fb'
  is: '4689910029844249'
  says: the pair holds about 0.0047 WETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x837f46759cebacee7987632b322262693860c5fb'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '47641404565841557119'
  - '4689910029844249'
  - '1792536227'
  says: the reserves match the balances and last changed at timestamp 1792536227 (2026-10-20)
  for:
  - notes
- id: factory
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: factory()(address)
  args: []
  is: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  says: the pair's factory is 0x773cadc1...fa58
  for:
  - notes
- id: getpair
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: getPair(address,address)(address)
  args:
  - '0x4374f26f0148a6331905edf4cd33b89d8eed78d1'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x837f46759cebacee7987632b322262693860c5fb'
  says: the factory lists this address as its YOSHI/WETH pair
  for:
  - notes
- id: pairs
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: allPairsLength()(uint256)
  args: []
  is: '5'
  says: the factory has created 5 pairs
  for:
  - notes
- id: pair1
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: allPairs(uint256)(address)
  args:
  - '1'
  is: '0x8da7340c6104f8d27f6b136d1836a08e01d472d6'
  says: the factory's second pair
  for:
  - notes
- id: pair2
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: allPairs(uint256)(address)
  args:
  - '2'
  is: '0x96eca47924635ccc95dc7bf17d08a10dfc1c54c2'
  says: the factory's third pair
  for:
  - notes
- id: pair3
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: allPairs(uint256)(address)
  args:
  - '3'
  is: '0xbacfd287244910cd62f4a1aee8074e95ce48f277'
  says: the factory's fourth pair
  for:
  - notes
- id: pair4
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: allPairs(uint256)(address)
  args:
  - '4'
  is: '0xc7e33b80c574a90c2974dc64322431d53808fcc3'
  says: the factory's fifth pair
  for:
  - notes
- id: feeto
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: feeTo()(address)
  args: []
  is: '0xe3692acfb9102f2798f2af096a7331c5c52bb61b'
  says: the factory's fee recipient is 0xe3692acf...b61b
  for:
  - notes
- id: feetosetter
  call: '0x773cadc167deafa46f603d96172fa45686c4fa58'
  fn: feeToSetter()(address)
  args: []
  is: '0xe3692acfb9102f2798f2af096a7331c5c52bb61b'
  says: the same address sets the fee recipient
  for:
  - notes
- id: supply
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: totalSupply()(uint256)
  args: []
  is: '462358697277669607'
  says: 0.4624 LP exist
  for:
  - notes
- id: lp-feeto
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3692acfb9102f2798f2af096a7331c5c52bb61b'
  is: '448847565336241689'
  says: the fee recipient holds about 97% of the LP
  for:
  - notes
- id: feeto-code
  code: '0xe3692acfb9102f2798f2af096a7331c5c52bb61b'
  is: empty
  says: the fee recipient has no code
  for:
  - notes
- id: zero-holds
  call: '0x837f46759cebacee7987632b322262693860c5fb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 LP units sit at the zero address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-837f4675, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Yoshi.exchange YOSHI/WETH pair (unverified, bytecode): permit accepts only the owner''s ECDSA signature,
    no ERC-1271, no flag or setter; approve needs no signature. In use (reserves updated 2026-10-20). Whose stays
    a question (the fee recipient holds about 97% of LP). Candidate. PQ-19, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Yoshi.exchange YOSHI/WETH pair (unverified, bytecode): permit accepts only the owner's ECDSA signature, no ERC-1271, no flag or setter; approve needs no signature. In use (reserves updated 2026-10-..."
  claims: "a0fc511ba04d2d75336d4db8cd729fd06a70d42910a752182f7747a5d658cead"
related: []
---

## What happens

This YOSHI LP pair (YOSHI/WETH, about 47.6 YOSHI and 0.0047 WETH held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x837f46759cebacee7987632b322262693860c5fb#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (LP name YOSHI LP Token, symbol YLP; token0 0x4374f26f...78d1, named Yoshi.exchange / YOSHI; token1 WETH; factory 0x773cadc1...fa58, 5 pairs). permit (0xd505accf) checks the deadline against the block timestamp, builds the EIP-712 digest and recovers it with a STATICCALL given all remaining gas (a failed call reverts); it requires the recovered address to be nonzero and equal to the owner, else 'UniswapV2: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The pair has no owner and no upgrade path. At the block it holds 47.641404565841557119 YOSHI and 0.004689910029844249 WETH, equal to its reserves, and no ETH; its reserves last changed at timestamp 1792536227 (2026-10-20). Of 0.462358697277669607 LP, 0.448847565336241689 (about 97%) sit with the factory's fee recipient 0xe3692acf...b61b, which is also its feeToSetter and has no code, and 1,000 units at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the family lists no replay.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: an unused address: the pair holds YOSHI and WETH equal to its reserves, its reserves changed on 2026-10-20, and the factory lists it as its YOSHI/WETH pair (getPair, allPairs index 0).
- Ruled out: a guard that closes permit: the code has no pause, owner or setter on the signed path; only the deadline and per-owner nonce apply, so the path is open.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: a team name: only the token0 name Yoshi.exchange names anything, which is a token name, not the team; project is left empty.
- Ruled out: copies: the factory's other four pairs run the same code (0x8da7340c6104f8d27f6b136d1836a08e01d472d6, 0x96eca47924635ccc95dc7bf17d08a10dfc1c54c2, 0xbacfd287244910cd62f4a1aee8074e95ce48f277, 0xc7e33b80c574a90c2974dc64322431d53808fcc3); each is its own card and their state was not read here.

### Questions

- Who holds the 0.013511131941426918 LP (about 3%) that is neither with the fee recipient 0xe3692acf...b61b nor at the zero address? Reading the pair's LP Transfer logs would settle whose (operator or mixed); I could not scan logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
