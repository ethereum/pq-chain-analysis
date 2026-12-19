---
id: curvetwocryptooptimized-6b7127a6-signed-shortcut-lost
format: 2
title: Curve MAHA/ETH LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: author
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: erc20
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: AMM contract is also the LP token
  says: the AMM contract is also its ERC20 LP token
  for:
  - evidence-3
  - what
- id: permit
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined in this source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  has: 60015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas, not a fixed amount
  for:
  - what
- id: supply
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token's total supply is zero, so no holder exists at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: name()(string)
  is: MAHA/ETH
  says: this pool is the MAHA/ETH pool
  for:
  - what
- id: permit-eoa
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 2000000000
  - 28
  - '0xf8738af159ca319d5750167dd50fdeaf07fb2e58d0834176a4fb684699fe024f'
  - '0x075c9b7eb4df6f02067b3a4b9e11f171ba419415d083e1efc18e4baa65ce838e'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: 'a valid EOA signature sets an allowance at the block: permit is live'
  for:
  - what
- id: direct-approve
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a direct approve call from the holder returns success at the block
  for:
  - action
  - evidence-2
  - what
- id: not-a-proxy
  storage: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: version
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: version()(string)
  is: v2.1.0
  says: the code that runs reports the verified source's version v2.1.0
  for:
  - notes
- id: factory
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: factory()(address)
  is: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  says: the pool records the Curve factory 0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f
  for:
  - notes
- id: coins-0
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the first pool coin is WETH
  for:
  - notes
- id: coins-1
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0x745407c86df8db893011912d3ab28e68b62e49b0'
  says: the second pool coin is MAHA
  for:
  - notes
- id: coin0-symbol
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first coin's symbol is WETH
  for:
  - notes
- id: coin1-symbol
  call: '0x745407c86df8db893011912d3ab28e68b62e49b0'
  fn: symbol()(string)
  is: MAHA
  says: the second coin's symbol is MAHA
  for:
  - notes
- id: balances-0
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the recorded balance of the first coin is zero
  for:
  - notes
- id: balances-1
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the recorded balance of the second coin is zero
  for:
  - notes
- id: d
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: D()(uint256)
  is: 0
  says: the pool's invariant D is zero
  for:
  - notes
- id: virtual-price
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: virtual_price()(uint256)
  is: 1000535852403466658
  says: the pool's cached virtual price is 1000535852403466658
  for:
  - notes
- id: last-timestamp
  call: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  fn: last_timestamp()(uint256)
  is: 1723273211
  says: the pool's last timestamp is 1723273211, on 2024-08-10
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  is: 0
  says: the pool holds no WETH
  for:
  - notes
- id: maha-bal
  call: '0x745407c86df8db893011912d3ab28e68b62e49b0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  is: 0
  says: the pool holds no MAHA
  for:
  - notes
- id: add-liquidity
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is defined here
  for:
  - notes
- id: empty-pool
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: add_liquidity has a branch that reinstates an empty pool
  for:
  - notes
- id: ctor-factory
  source: '0x6b7127a638edc7db04bede220c7c49930fdb4160'
  file: CurveTwocryptoOptimized.vy
  line: 227
  has: factory = Factory(msg.sender)
  says: the constructor records the deploying contract as the factory
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6b7127a6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve MAHA/ETH twocrypto pool at 0x6b7127a6 is a directly deployed CurveTwocryptoOptimized (no proxy):
    its LP token permit asserts ecrecover(digest) == _owner with no ERC-1271 branch, beside direct approve that
    sets the caller''s allowance. A holder whose account takes real code loses permit only; approve stays and an
    EIP-7702 delegation keeps permit. LP total supply is 0 at the block and the pool holds nothing; add_liquidity
    is external so the path is not closed. Project curve from the source author line. Migration notice PQ-19 INFORMATIONAL,
    liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CurveTwocryptoOptimized pool: permit asserts ecrecover == _owner, no ERC-1271, beside direct approve; LP supply 0 at the block and the path stays open."
  claims: "3a88b3072c66a2a8f779262b175d18ea7d9aeda60a6a0d7eca685b90ec4fb9df"
related: []
---

## What happens

This Curve MAHA/ETH pool's LP token accepts an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Direct approve sets the same allowance without a signature, and the pool has no LP tokens at the block.

## Evidence

- [permit](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) sets the caller's own allowance without a signature.
- The [LP token](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) has zero total supply at the block, so no LP holder exists.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy line 1366) asserts a non-zero owner argument (line 1391) and an unexpired deadline (line 1392), builds the EIP-712 digest from the pool's domain separator and the owner's nonce, and on line 1406 requires ecrecover(digest, v, r, s) to equal _owner before bumping the nonce (line 1408) and setting allowance[_owner][_spender] (line 1409, via _approve at line 1289). No pause flag, cap or other guard sits on this path, and there is no ERC-1271 call. approve (line 1352) sets allowance[msg.sender][_spender] on line 1361 without a signature, so the same act stays open by a direct call. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so line 1406 fails for it; an EIP-7702 delegation still recovers. ecrecover appears once in the source and compiles to STATICCALL to address 1 with all remaining gas (bytecode 60015afa, once). At block 26,438,999: name MAHA/ETH, coins WETH and MAHA, totalSupply 0, balances 0, D 0, virtual_price 1000535852403466658, last_timestamp 1723273211 (2024-08-10), version v2.1.0, not a proxy; a valid EOA permit call and a direct approve call succeed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the verified source contains no isValidSignature and permit has no other branch; the runtime code holds neither selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: a fixed gas amount: the recovery is the Vyper builtin, compiled to STATICCALL to address 1 with all remaining gas (bytecode 60015afa, once).
- Ruled out: a rated issue: permit is checked in the same call that sets the allowance, and approve does the same act by a direct call, so nothing is locked.
- Ruled out: a closed path: permit has no pause or kill flag besides the owner, deadline and nonce checks; add_liquidity has no kill flag and a branch that reinstates an empty pool (line 549).
- Ruled out: a proxy or an unused implementation: the EIP-1967 implementation slot is empty, and the constructor set this pool's name MAHA/ETH, coins WETH and MAHA, and version v2.1.0; it is a standalone pool with its own state, not implementation code.
- Ruled out: a wrong-code read: version() reads v2.1.0 and name() reads MAHA/ETH on chain, matching the verified source.
- Ruled out: a pool with holders today: totalSupply, both balances, D, and the WETH and MAHA balances are zero at the block; last_timestamp is 1723273211 (2024-08-10).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
