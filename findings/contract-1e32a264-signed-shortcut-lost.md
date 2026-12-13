---
id: contract-1e32a264-signed-shortcut-lost
format: 2
title: CynSwap WETH/AMPL LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e32a2649deb2d809c38abdd19d633b4dd60c18b#code
  copies: 13
  family: b3afffc78e1f5a6a75292afbe9d9bc29
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: name()(string)
  args: []
  is: CynSwap LP Token
  says: the LP token's name is CynSwap LP Token
  for:
  - what
- id: t0
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: t1
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: token1()(address)
  args: []
  is: '0xd46ba6d942050d489dbd938a2c909a5d5039a161'
  says: token1 of the pair is AMPL
  for:
  - what
- id: factory-pair
  call: '0xad34ae6aea4f8fcf5d28de7c3924af6ee0d8ada1'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xd46ba6d942050d489dbd938a2c909a5d5039a161'
  is: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  says: the factory lists this address as its WETH/AMPL pair
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  is: '462863505959485'
  says: the pair holds 0.000462863505959485 WETH
  for:
  - what
- id: ampl
  call: '0xd46ba6d942050d489dbd938a2c909a5d5039a161'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  is: '677362589'
  says: the pair holds 0.677362589 AMPL (9 decimals)
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '462863505959485'
  - '769969713'
  - '1794400151'
  says: the reserves last changed at timestamp 1794400151 (2026-11-11)
  for:
  - notes
- id: supply
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: totalSupply()(uint256)
  args: []
  is: '6800606625312'
  says: the LP supply is 6,800,606,625,312 units
  for:
  - whose
- id: zero-holds
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 LP units sit at the zero address
  for:
  - whose
- id: lp-holder
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc78e6514c8e10d0d5c3344316b69e6f0e5a85bd0'
  is: '6800606624312'
  says: one account holds all other LP units
  for:
  - whose
- id: creator
  tx: '0x9392d1a3c92659fc2015b2c698b70a71172d300c398ea586d61d90db991830f5'
  ok: true
  says: the transaction that created the pair and minted its LP to 0xc78e6514...5bd0 succeeded
  for:
  - whose
- id: permit-ok
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000001c71ce93bb2faa8de153a9ed73c7891bc7f24dd4af05372b8dd1b4aa622375e2557b8a961fd230ebca28023e44607634778fa7136d1cc78502ef9f8ef0966d3fd1'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: a permit signed with ECDSA by the owner's own key is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000001c71ce93bb2faa8de153a9ed73c7891bc7f24dd4af05372b8dd1b4aa622375e2557b8a961fd230ebca28023e44607634778fa7136d1cc78502ef9f8ef0966d3fd1'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature for an owner it does not recover to reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-revert
  bytecode: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  has: 855afa158015611801
  says: the recovery is a STATICCALL that forwards all gas (GAS), with no fixed amount
  for:
  - evidence-1
  - what
- id: approve
  call: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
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
  bytecode: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-owner
  selector: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: owner()
  absent: true
  says: the code has no owner()
  for:
  - what
- id: no-paused
  selector: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: paused()
  absent: true
  says: the code has no paused()
  for:
  - what
- id: no-pause
  selector: '0x1e32a2649deb2d809c38abdd19d633b4dd60c18b'
  fn: pause()
  absent: true
  says: the code has no pause()
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e32a264, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-19; permit live beside approve, LP is a
    user''s.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show ECDSA-only permit live (no 1271, owner or pause selectors) and the approve call shows the direct path; no other card for this address"
  claims: "9898ad2c5cdb446cc10a9123c22a1820fc24099bdd18957dc4fdfed93207866b"
related: []
---

## What happens

This CynSwap WETH/AMPL pair (0.00046 WETH, 0.68 AMPL) lets an LP holder approve a spender by a permit signed by that holder. Permit is live: no pause, no owner. A holder whose account takes real code loses permit but can still approve directly; EIP-7702 delegation keeps working.

## Evidence

- permit in the [pair's bytecode](https://etherscan.io/address/0x1e32a2649deb2d809c38abdd19d633b4dd60c18b#code) recovers the signer with ecrecover and reverts unless it equals the owner.
- approve in the [same bytecode](https://etherscan.io/address/0x1e32a2649deb2d809c38abdd19d633b4dd60c18b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair: LP token name CynSwap LP Token, symbol CYN, token0 WETH, token1 AMPL, factory 0xad34ae6a...ada1, which lists it as its WETH/AMPL pair (13 pairs). permit (0xd505accf) builds the EIP-712 digest with the owner's nonce, recovers it through the precompile with all gas (GAS STATICCALL at 0x17ef), and requires a nonzero result equal to the owner named in the call, else it reverts 'UniswapV2: INVALID_SIGNATURE'. A permit signed by private key 1 for its own address succeeds at the block; the same signature with another owner reverts. approve (0x095ea7b3) sets the caller's allowance with no signature. Neither ERC-1271 selector is in the code. Under EIP-8151 an owner whose account has real code recovers to nothing, so its permit reverts; a delegated account still recovers. The code has no owner, pause or upgrade path. LP supply 6,800,606,625,312 units: 1,000 at the zero address and 6,800,606,624,312 with 0xc78e6514...5bd0, the account that created the pair and added its liquidity. The reserves last changed on 2026-11-11 (getReserves timestamp).

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: An ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A fixed gas amount: the only recovery forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: A proxy or admin: the tool read no proxy and upgradeable no; owner(), paused() and pause() selectors are absent.
- Ruled out: An unused address: it holds 0.000462863505959485 WETH and 0.677362589 AMPL, and its reserves changed on 2026-11-11.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: The 12 other addresses running this code are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
