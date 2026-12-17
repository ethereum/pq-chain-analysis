---
id: curvetwocryptooptimized-b38a31f1-signed-shortcut-lost
format: 2
title: Curve pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd#code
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
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - what
- id: erc20
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: AMM contract is also the LP token
  says: the AMM contract is also its ERC20 LP token
  for:
  - what
- id: permit-fn
  selector: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-body
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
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
  bytecode: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token has zero total supply at the block
  for:
  - evidence-3
  - what
- id: permit-guards
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert _owner != empty(address)
  says: permit requires a non-zero owner and an unexpired deadline
  for:
  - notes
- id: permit-tail
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1408
  - 1409
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: permit bumps the nonce and sets the allowance after the check
  for:
  - notes
- id: add-liquidity
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is defined here
  for:
  - notes
- id: empty-pool
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: add_liquidity has a branch that reinstates an empty pool
  for:
  - notes
- id: gas-forward
  bytecode: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  has: 60015afa
  says: the runtime code contains PUSH1 1, GAS, STATICCALL
  for:
  - notes
- id: factory
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: factory()(address)
  is: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  says: the pool records factory 0x98ee851a00abeE0d95D08cF4CA2BdCE32aeaAF7F
  for:
  - notes
- id: ctor-factory
  source: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  file: CurveTwocryptoOptimized.vy
  line: 227
  has: factory = Factory(msg.sender)
  says: the constructor records the deploying contract as the factory
  for:
  - notes
- id: token-name
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: name()(string)
  is: Napier uniETH-PT@30 Dec 2024
  says: the LP token is named Napier uniETH-PT@30 Dec 2024
  for:
  - notes
- id: token-symbol
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: symbol()(string)
  is: uniETH-PT@30 Dec 2024
  says: the LP token symbol is uniETH-PT@30 Dec 2024
  for:
  - notes
- id: coins-0
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0x1e5beb0240bb647f16fdf9e5c745df72eeb96e58'
  says: the first pool coin is 0x1e5beb0240bb647f16fdf9e5c745df72eeb96e58
  for:
  - notes
- id: coins-1
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0xf7e009b8111c09a906d1d84938745b9edeedfdde'
  says: the second pool coin is 0xf7e009b8111c09a906d1d84938745b9edeedfdde
  for:
  - notes
- id: coin0-symbol
  call: '0x1e5beb0240bb647f16fdf9e5c745df72eeb96e58'
  fn: symbol()(string)
  is: PT-euniETH@30-12-2024
  says: the first coin's symbol is PT-euniETH@30-12-2024
  for:
  - notes
- id: coin1-symbol
  call: '0xf7e009b8111c09a906d1d84938745b9edeedfdde'
  fn: symbol()(string)
  is: TriLST-PT
  says: the second coin's symbol is TriLST-PT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: coin0-balance
  call: '0x1e5beb0240bb647f16fdf9e5c745df72eeb96e58'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  is: 0
  says: the pool holds no PT-euniETH@30-12-2024
  for:
  - notes
- id: coin1-balance
  call: '0xf7e009b8111c09a906d1d84938745b9edeedfdde'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  is: 0
  says: the pool holds no TriLST-PT
  for:
  - notes
- id: balances-0
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the recorded balance of the first coin is zero
  for:
  - notes
- id: balances-1
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the recorded balance of the second coin is zero
  for:
  - notes
- id: d
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: D()(uint256)
  is: 0
  says: the pool's invariant D is zero
  for:
  - notes
- id: virtual-price
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: virtual_price()(uint256)
  is: 0
  says: the pool's cached virtual price is zero
  for:
  - notes
- id: xcp-profit
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: xcp_profit()(uint256)
  is: 0
  says: the pool's profit counter is zero
  for:
  - notes
- id: last-timestamp
  call: '0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd'
  fn: last_timestamp()(uint256)
  is: 1722929591
  says: the pool's last timestamp is 1722929591, on 2024-08-06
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
- who: r-b38a31f1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CurveTwocryptoOptimized pool (verified Vyper source; its AMM contract is also the LP token): permit
    builds the EIP-712 digest, requires ecrecover to equal the owner and sets the allowance, while approve sets
    the caller''s own allowance directly; under EIP-8151 permit stops for holders whose accounts take real code
    (an EIP-7702 delegation keeps working). PQ-19 INFORMATIONAL migration notice: nothing is locked. At the block
    the LP token has zero total supply, the pool holds no ETH or coins and its balances, D, virtual price and profit
    counter are zero, so no holder exists today; add_liquidity can reinstate the pool. Neither ERC-1271 selector
    is in the code, ecrecover is called once with all gas, and there is no pause guard on permit. Refuter agreed;
    no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Curve pool's permit requires ecrecover to equal the owner, with direct approve beside it and no ERC-1271 selector; the pool is empty at the block and can be reinstated."
  claims: "56a7a023a5eecee7dc6fcd6a217be98608a0d8997437f7c0d73924fdbd4f715d"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The pool has no LP tokens, so no holder has a permit to lose today. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd#code) sets the caller's own allowance without a signature.
- The [LP token](https://etherscan.io/address/0xb38a31f12b9ad682c92441faeaa1fd8e33f4f6bd#code) has zero total supply at the block, so no LP holder exists.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) asserts a non-zero owner (line 1391) and an unexpired deadline (line 1392), builds the EIP-712 digest with the owner's nonce, and on line 1406 requires ecrecover(digest, v, r, s) to equal the owner before bumping the nonce (line 1408) and setting the allowance (line 1409). approve (line 1352) sets the caller's own allowance on line 1361 without a signature, so the same act stays open by a direct call. No pause flag or other guard sits on the permit path. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so line 1406 fails for it; an EIP-7702 delegation still recovers. The verified source contains ecrecover once (line 1406), and the bytecode holds neither ERC-1271 selector. At the block the LP token's total supply is zero; the pool holds no ETH, PT-euniETH@30-12-2024 or TriLST-PT, and its balances, D, cached virtual price and profit counter are zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch.
- Ruled out: another signed function left out of this card: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: a rated issue: the bytecode calls precompile 0x01 with GAS (PUSH1 0x01 GAS STATICCALL), so no gas amount is fixed in code, and the dossier lists no replay for this code.
- Ruled out: a closed path: permit has no pause or other guard besides the owner, deadline and nonce; add_liquidity has no kill flag and has a branch that reinstates an empty pool, so the pool can be used again.
- Ruled out: a pool in use with LP holders: at the block totalSupply, balances, D, virtual_price and xcp_profit are all zero, and the pool holds no ETH, PT-euniETH@30-12-2024 or TriLST-PT; the pool has its own name Napier uniETH-PT@30 Dec 2024, symbol uniETH-PT@30 Dec 2024 and two coins, so it is a deployed pool with its own state, not an implementation, and the dossier lists no copies of its code.
- Ruled out: project: the source's author line names Curve.Fi as code author, but the pool was created by factory 0x98ee851a00abeE0d95D08cF4CA2BdCE32aeaAF7F and no check names the team that must act, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
