---
id: contract-3a254b2b-signed-shortcut-lost
format: 2
title: WAVX/USDT LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 179
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  has: 855afa1580156116c5573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  has: 6001600160a01b038116158015906116fb5750886001600160a01b0316816001600160a01b0316145b61174c57
  says: permit goes on only if the recovered address is nonzero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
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
  bytecode: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: name()(string)
  args: []
  is: WAVX LPs
  says: the LP token's name is WAVX LPs
  for:
  - what
- id: token0
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: token0()(address)
  args: []
  is: '0xd0c30a2b5fe8904d625552a49c61f14b0a2d5b6c'
  says: token0 of the pair is 0xd0c30a2b...5b6c
  for:
  - what
- id: wavx-sym
  call: '0xd0c30a2b5fe8904d625552a49c61f14b0a2d5b6c'
  fn: symbol()(string)
  args: []
  is: WAVX
  says: token0 is the WAVX token
  for:
  - what
- id: token1
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  is: '178751114'
  says: the pair holds 178.751114 USDT
  for:
  - what
- id: wavx
  call: '0xd0c30a2b5fe8904d625552a49c61f14b0a2d5b6c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  is: '690175922069925630754'
  says: the pair holds about 690.18 WAVX
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '690175922069925630754'
  - '178751114'
  - '1738761419'
  says: the reserves match the balances and last changed at timestamp 1738761419 (2025-02-05)
  for:
  - what
- id: factory
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: factory()(address)
  args: []
  is: '0x74f65899961a8ac2f14c416252318dbe447184e6'
  says: the pair's factory is 0x74f65899...84e6
  for:
  - notes
- id: getpair
  call: '0x74f65899961a8ac2f14c416252318dbe447184e6'
  fn: getPair(address,address)(address)
  args:
  - '0xd0c30a2b5fe8904d625552a49c61f14b0a2d5b6c'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  says: the factory lists this address as its WAVX/USDT pair
  for:
  - notes
- id: pairs
  call: '0x74f65899961a8ac2f14c416252318dbe447184e6'
  fn: allPairsLength()(uint256)
  args: []
  is: '1'
  says: the factory has created one pair
  for:
  - notes
- id: feeto
  call: '0x74f65899961a8ac2f14c416252318dbe447184e6'
  fn: feeTo()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the factory's fee recipient is unset
  for:
  - notes
- id: feetosetter
  call: '0x74f65899961a8ac2f14c416252318dbe447184e6'
  fn: feeToSetter()(address)
  args: []
  is: '0xc3a5bb6d07bf5b07c93bedc9ffab842e7ee115c1'
  says: the factory's feeToSetter is 0xc3a5bb6d...15c1
  for:
  - notes
- id: setter-code
  code: '0xc3a5bb6d07bf5b07c93bedc9ffab842e7ee115c1'
  is: empty
  says: the feeToSetter has no code
  for:
  - notes
- id: setter-lp
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3a5bb6d07bf5b07c93bedc9ffab842e7ee115c1'
  is: '0'
  says: the feeToSetter holds no LP units
  for:
  - notes
- id: supply
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
  fn: totalSupply()(uint256)
  args: []
  is: '351140997321588'
  says: 351,140,997,321,588 LP units exist
  for:
  - notes
- id: zero-holds
  call: '0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab'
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
- who: r-3a254b2b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WAVX/USDT pair (unverified, bytecode): permit accepts only the owner''s ECDSA signature, no ERC-1271,
    no pause or setter; approve works directly. Idle (reserves unchanged since 2025-02-05), holds 178.75 USDT and
    690.18 WAVX. Whose stays a question. Candidate. PQ-19, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WAVX/USDT pair (unverified, bytecode): permit accepts only the owner's ECDSA signature, no ERC-1271, no pause or setter; approve works directly. Idle (reserves unchanged since 2025-02-05), holds 17..."
  claims: "610bd4311123c0ce6d3a84fe3a17c78cffb47c78ebbcaf2a3f8f21b90ddf734b"
related: []
---

## What happens

This WAVX/USDT pair (178.75 USDT held, idle since 2025-02-05) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x3a254b2bc7ca35fface6e76ce9b94b28cc8385ab#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (LP name WAVX LPs, symbol WAVX-LP; token0 WAVX 0xd0c30a2b...5b6c, token1 USDT; factory 0x74f65899...84e6, which has created one pair, this one). permit (0xd505accf) builds the EIP-712 digest and recovers it with a STATICCALL to the precompile given all remaining gas (a failed call reverts); it requires the recovered address to be nonzero and equal to the owner, else 'UniswapV2: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The pair has no owner, no pause and no upgrade path; the only guards on permit are the deadline and the per-owner nonce, so the signed path is open. At the block it holds 690.18 WAVX and 178.751114 USDT, equal to its reserves, and no ETH; the reserves last changed at timestamp 1738761419 (2025-02-05). Of 351,140,997,321,588 LP units, 1,000 sit at the zero address. The factory's feeTo is unset; its feeToSetter 0xc3a5bb6d...15c1 has no code and holds no LP.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the family lists no replay.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: a guard that closes permit: the code has no pause, owner or setter on the signed path; only the deadline and per-owner nonce apply, so the path is open though the pair has been idle since 2025-02-05.
- Ruled out: an unused address: the factory lists this address as its WAVX/USDT pair (getPair) and the pair holds WAVX and USDT backing outstanding LP units.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: copies: the dossier lists no other address running this code, and the factory has created only this pair.

### Questions

- Who holds the LP units other than the 1,000 at the zero address? Reading the pair's LP Transfer logs from its creation would settle whose (users, operator or mixed); I could not scan logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
