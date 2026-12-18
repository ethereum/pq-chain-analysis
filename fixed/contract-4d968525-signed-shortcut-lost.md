---
id: contract-4d968525-signed-shortcut-lost
format: 2
title: WIZSWAP pair LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  code: bytecode
  code_url: https://etherscan.io/address/0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c#code
  copies: 3
  family: 698540ec3e21777a8a10829894d2eff0
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders of the LP token by a direct call, not a signed permit, once the holder's account takes
  real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  has: 855afa1580156116d4573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  has: 6001600160a01b0381161580159061170a5750886001600160a01b0316816001600160a01b0316145b61175457
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Dex: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with Dex: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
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
  bytecode: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: name()(string)
  args: []
  is: WIZSWAP
  says: the LP token's name is WIZSWAP
  for:
  - what
- id: token0
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: token0()(address)
  args: []
  is: '0x94d679be0d572e90495be38b4c7e4bedf7e986b0'
  says: token0 of the pair is 0x94d679be...86b0
  for:
  - what
- id: token1
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: wiz-name
  call: '0x94d679be0d572e90495be38b4c7e4bedf7e986b0'
  fn: name()(string)
  args: []
  is: WIZ PROTOCOL
  says: token0 is named WIZ PROTOCOL
  for:
  - what
- id: wiz-bal
  call: '0x94d679be0d572e90495be38b4c7e4bedf7e986b0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  is: '25000000000000000000'
  says: the pair holds 25 WIZ
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  is: '1000000000000000'
  says: the pair holds 0.001 WETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '25000000000000000000'
  - '1000000000000000'
  - '1689128387'
  says: the reserves match the balances and last changed at timestamp 1689128387 (2023-07-12)
  for:
  - what
- id: factory
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: factory()(address)
  args: []
  is: '0x3c9d368510b7517ad4b93e0f3be5e5820032ccf6'
  says: the pair's factory is 0x3c9d3685...ccf6
  for:
  - notes
- id: getpair
  call: '0x3c9d368510b7517ad4b93e0f3be5e5820032ccf6'
  fn: getPair(address,address)(address)
  args:
  - '0x94d679be0d572e90495be38b4c7e4bedf7e986b0'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  says: the factory lists this address as its WIZ/WETH pair
  for:
  - notes
- id: pairs
  call: '0x3c9d368510b7517ad4b93e0f3be5e5820032ccf6'
  fn: allPairsLength()(uint256)
  args: []
  is: '3'
  says: the factory has created 3 pairs
  for:
  - notes
- id: setter
  call: '0x3c9d368510b7517ad4b93e0f3be5e5820032ccf6'
  fn: feeToSetter()(address)
  args: []
  is: '0x5cc8c164f0cb14bf72e15c8021c27fdeb3313c8a'
  says: the factory's feeToSetter is 0x5cc8c164...3c8a
  for:
  - whose
- id: wiz-owner
  call: '0x94d679be0d572e90495be38b4c7e4bedf7e986b0'
  fn: owner()(address)
  args: []
  is: '0x5cc8c164f0cb14bf72e15c8021c27fdeb3313c8a'
  says: the same address owns the WIZ token
  for:
  - whose
- id: setter-code
  code: '0x5cc8c164f0cb14bf72e15c8021c27fdeb3313c8a'
  is: empty
  says: that address has no code
  for:
  - whose
- id: supply
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: totalSupply()(uint256)
  args: []
  is: '158113883008418966'
  says: 158,113,883,008,418,966 LP units exist
  for:
  - whose
- id: lp-setter
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5cc8c164f0cb14bf72e15c8021c27fdeb3313c8a'
  is: '158113883008417966'
  says: the factory's feeToSetter holds all LP units but the 1,000 at the zero address
  for:
  - whose
- id: zero-holds
  call: '0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 LP units sit at the zero address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d968525, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WIZSWAP pair (unverified Uniswap V2 fork, WIZ/WETH): permit accepts only an ECDSA signature recovering
    to the owner, no ERC-1271; approve stays open. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode;
    whose = operator (feeToSetter holds all LP but the 1,000 burned). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires a nonzero recovered owner (cmp, permit-revert), approve works by direct call (approve), no ERC-1271 selector; pair facts all match the node"
  claims: "0bd1d34bf7fb3df795b76d0713d930e6b9182bf264aef141468a0f19fdaa14a2"
related: []
---

## What happens

This WIZSWAP pair (WIZ PROTOCOL/WETH, 25 WIZ, 0.001 WETH) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2023-07-12.

## Evidence

- [Runtime code](https://etherscan.io/address/0x4d968525775d7799b9b6858fbe97c1aa5fb6d81c#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (LP name WIZSWAP, symbol WZSW; token0 WIZ PROTOCOL 0x94d679be...86b0, token1 WETH; factory 0x3c9d3685...ccf6, which lists it as its WIZ/WETH pair and has created 3 pairs). permit (0xd505accf) builds the EIP-712 digest and recovers it with a STATICCALL to the precompile given all remaining gas (a failed call reverts); it then requires the recovered address to be nonzero and equal to the owner named in the call, else 'Dex: INVALID_SIGNATURE', and sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The pair has no owner, no delegate-call and no upgrade path. At the block it holds 25 WIZ and 0.001 WETH, equal to its reserves, which last changed at timestamp 1689128387 (2023-07-12); totalSupply 158,113,883,008,418,966 equals the square root of the reserves' product, so only the first mint ever happened. 1,000 LP units sit at the zero address and the other 158,113,883,008,417,966 with 0x5cc8c164...3c8a, an account without code that is the factory's feeToSetter and the WIZ token's owner: the operator.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the family lists no replay.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: An unused address: the factory lists this pair as its WIZ/WETH pair and it holds its reserves and LP held by the operator; it is dormant (no call in 90 days, reserves unchanged since 2023-07-12), not retired, and permit has no pause or owner guard, only the deadline and nonce.
- Ruled out: Copies: two other addresses run this code; each is its own card and none was read here.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
