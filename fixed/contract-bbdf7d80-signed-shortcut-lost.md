---
id: contract-bbdf7d80-signed-shortcut-lost
format: 2
title: Miniswap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  code: decompiled
  code_url: code/0x045e1a6678713d6c65458f69638b8ef2d2e92bffb75f021fc2f598db3aabe037.sol
  copies: 19
  family: 0f44b70d8a62529bf7633dfc8edf591e
  upgradeable: 'no'
value:
  usd: 16247
  whose: users
  basis: held
activity:
  txs_90d: 718
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  has: 855afa158015611b8d573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  has: 6001600160a01b03811615801590611bc35750886001600160a01b0316816001600160a01b0316145b611c1457
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Miniswap: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with Miniswap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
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
  bytecode: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: name()(string)
  args: []
  is: Miniswap
  says: the token's name is Miniswap
  for:
  - what
- id: token0
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: token1
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: factory-pair
  call: '0x2294577031f113df4782b881cf0b140e94209a6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  says: the factory lists this address as its WETH/USDT pair
  for:
  - notes
- id: pairs
  call: '0x2294577031f113df4782b881cf0b140e94209a6f'
  fn: allPairsLength()(uint256)
  args: []
  is: '19'
  says: the factory has created 19 pairs
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  is: '4496948614791481370'
  says: the pair holds 4.4969 WETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  is: '8140192384'
  says: the pair holds 8,140.192384 USDT
  for:
  - what
- id: reserves
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '4496948614791481370'
  - '8140192384'
  - '1794967151'
  says: the reserves last changed at timestamp 1794967151 (2026-11-18)
  for:
  - what
- id: supply
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: totalSupply()(uint256)
  args: []
  is: '191205997654647'
  says: the LP token supply is 191,205,997,654,647 base units
  for:
  - whose
- id: zero-holds
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0x2294577031f113df4782b881cf0b140e94209a6f'
  fn: feeTo()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the factory has no fee recipient set
  for:
  - whose
- id: self-lp
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: miner-lp
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdd8dec17622468a1775d18bb4fcfe8be8ba8b68'
  is: '0'
  says: the pair's miner address holds none of its LP tokens
  for:
  - whose
- id: feetemp-lp
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd357019942d3bcc54f4b1ad894db2d2bb99d34d0'
  is: '0'
  says: the pair's feeTemp address holds none of its LP tokens
  for:
  - whose
- id: allowance
  call: '0xbbdf7d806a54fe1f563a3de662543afce613d0a4'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x3333333333333333333333333333333333333333'
  - '1'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: ds-math-sub-underflow
  says: transferFrom without an allowance reverts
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
- who: r-bbdf7d80, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Miniswap pair WETH/USDT (19 addresses; richest of factory 0x2294...209a6): permit
    requires a nonzero recovery equal to the named owner (no ERC-1271) beside approve. 4.4969 WETH and 8,140.19
    USDT; reserves last changed 2026-11-18; LP mostly in a staking contract and with six accounts without code (users).
    LOW -> INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter agreed with no objection.'
related: []
---

## What happens

This Miniswap LP pair (WETH/USDT, 4.4969 WETH and 8,140.19 USDT held) accepts a permit only on an ECDSA signature recovering to the owner it names. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Reserves last changed on 2026-11-18.

## Evidence

- [Runtime code](https://etherscan.io/address/0xbbdf7d806a54fe1f563a3de662543afce613d0a4#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name Miniswap, symbol MINI; token0 WETH, token1 USDT; factory 0x2294577031f113df4782b881cf0b140e94209a6f, which lists it as its WETH/USDT pair), read from the runtime code with the decompiler as a lead. permit (0xd505accf) builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all gas but 1/64 (a failed call reverts), and requires recovered != 0 and recovered == owner, else 'Miniswap: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair's code has no owner or upgrade path. It holds 4.496948614791481370 WETH and 8,140.192384 USDT; its LP supply is 191,205,997,654,647 base units, of which 1,000 sit at the zero address, none at the pair, its miner 0xcdd8dec17622468a1775d18bb4fcfe8be8ba8b68 or its feeTemp 0xd357019942d3bcc54f4b1ad894db2d2bb99d34d0, and the factory's feeTo is zero. Reserves last updated at timestamp 1794967151 (2026-11-18).

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: An unused address: it holds 4.4969 WETH and 8,140.19 USDT, its LP supply sits with holders other than the zero address and the pair, and its reserves changed on 2026-11-18.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; the dossier lists no replay.
- Ruled out: Copies: 19 addresses run this code and the factory has created 19 pairs; this pair is the family's richest; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: transferFrom without allowance, as the decompiler suggests: a transferFrom of the zero address's LP by another caller reverts ds-math-sub-underflow, so the allowance is enforced.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Verified source: none on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
