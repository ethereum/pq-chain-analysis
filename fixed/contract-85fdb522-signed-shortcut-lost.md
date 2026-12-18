---
id: contract-85fdb522-signed-shortcut-lost
format: 2
title: WereWolf Pair LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  code: bytecode
  code_url: https://etherscan.io/address/0x85fdb522454aec3d7e56f5f9ec114a22933904a6#code
  copies: 2
  family: 1162d1c21a410682e7a7875fe7334ce0
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  has: 6001600160a01b0381161580159061170a5750886001600160a01b0316816001600160a01b0316145b61175b57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  has: 855afa1580156116d457
  says: permit's recovery is a STATICCALL given all remaining gas, and a failed call reverts
  for:
  - notes
- id: permit-revert
  call: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'WereWolf: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with WereWolf: INVALID_SIGNATURE'
  for:
  - what
- id: approve
  call: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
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
  bytecode: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  fn: name()(string)
  args: []
  is: WereWolf Pair
  says: the LP token's name is WereWolf Pair
  for:
  - notes
- id: token0
  call: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  fn: token0()(address)
  args: []
  is: '0x38118bdb3b480f570837a4c2e88fac6e83be6689'
  says: token0 of the pair is 0x38118bdb...6689
  for:
  - what
- id: wwc
  call: '0x38118bdb3b480f570837a4c2e88fac6e83be6689'
  fn: symbol()(string)
  args: []
  is: WWC
  says: token0's symbol is WWC
  for:
  - what
- id: token1
  call: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: factory-pair
  call: '0x7a80ab1235ec471bad9d9df610964555d8d27ef6'
  fn: getPair(address,address)(address)
  args:
  - '0x38118bdb3b480f570837a4c2e88fac6e83be6689'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  says: the pair's factory lists this address as its WWC/WETH pair
  for:
  - what
- id: copy
  call: '0x7a80ab1235ec471bad9d9df610964555d8d27ef6'
  fn: allPairs(uint256)(address)
  args:
  - '1'
  is: '0xcc9d2a62042a02a29b4ded86d15b70555c7c3bc7'
  says: the factory's other pair is 0xcc9d2a62...3bc7
  for:
  - notes
- id: reserves
  call: '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '16094060027733919155658'
  - '832240260511872'
  - '1776252983'
  says: the reserves last changed at timestamp 1776252983 (2026-04-15)
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85fdb522454aec3d7e56f5f9ec114a22933904a6'
  is: '832240260511872'
  says: the pair holds about 0.00083 WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85fdb522, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified WereWolf WWC/WETH pair: permit accepts only an ECDSA signature recovering the named
    owner; approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode; dormant (the row''s
    257 txs not borne out). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime code requires recovered address nonzero and equal to the named owner with no 1626ba7e/20c13b0b; approve(0x095ea7b3) succeeds by direct call; pair facts read on node"
  claims: "70c10a488026b93a531d6a363a734262a2f3ceaf5cd9e70471a18c6733f0201e"
related: []
---

## What happens

This Uniswap V2-style pair (WWC/WETH) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-04-15.

## Evidence

- [Runtime code](https://etherscan.io/address/0x85fdb522454aec3d7e56f5f9ec114a22933904a6#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (LP token name WereWolf Pair, symbol WWP; token0 Werewolf Coin (WWC) 0x38118bdb3b480f570837a4c2e88fac6e83be6689, token1 WETH; factory 0x7a80ab1235ec471bad9d9df610964555d8d27ef6 lists it as its WWC/WETH pair), read from the runtime code; no source is published. permit (0xd505accf) builds the EIP-712 digest with the owner's nonce, calls the precompile with all remaining gas (a failed call reverts), and requires the recovered address to be nonzero and equal to the owner named in the call, else 'WereWolf: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code. The pair is dormant: its reserves last changed 2026-04-15, and the dossier's trace data counts no call in the 90 days to the block; anyone can still swap or add liquidity, so the path is not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery is a STATICCALL given all remaining gas (GAS before STATICCALL), not a fixed amount; the dossier lists no replay.
- Ruled out: Whose money: the pair holds about 0.00083 WETH and 16,094 WWC for its LP holders; I did not establish who holds the LP supply, so whose is left empty.
- Ruled out: Copies: the factory's other pair, 0xcc9d2a62042a02a29b4ded86d15b70555c7c3bc7, runs the same code with its own state and is not part of this card.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice (INFORMATIONAL).
- Ruled out: Activity: the row's earlier count of 257 transactions in 90 days is not supported by the dossier's use data (0 calls) or the reserves timestamp (2026-04-15); the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
