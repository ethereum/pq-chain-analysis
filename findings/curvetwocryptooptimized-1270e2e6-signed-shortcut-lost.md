---
id: curvetwocryptooptimized-1270e2e6-signed-shortcut-lost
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
  address: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x1270e2e6e39132d614a09ef167bc949d5e223151#code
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
  source: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: erc20
  source: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: AMM contract is also the LP token
  says: the AMM contract is also its ERC20 LP token
  for:
  - what
- id: permit-fn
  selector: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-body
  source: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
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
  selector: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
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
  bytecode: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token has zero total supply at the block
  for:
  - evidence-3
  - what
- id: token-name
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: name()(string)
  is: Curve.fi USDC/plDXY-BEAR
  says: the LP token is named Curve.fi USDC/plDXY-BEAR
  for:
  - notes
- id: coins-0
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: coins(uint256)(address)
  args:
  - 0
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the first pool coin is USDC
  for:
  - notes
- id: coins-1
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: coins(uint256)(address)
  args:
  - 1
  is: '0xea1c5882863a2d7686dcd4a9ac4e493674f18265'
  says: the second pool coin is plDXY-BEAR
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  is: 0
  says: the pool holds no USDC
  for:
  - notes
- id: bear
  call: '0xea1c5882863a2d7686dcd4a9ac4e493674f18265'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  is: 0
  says: the pool holds no plDXY-BEAR
  for:
  - notes
- id: balances-0
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the recorded balance of the first coin is zero
  for:
  - notes
- id: balances-1
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the recorded balance of the second coin is zero
  for:
  - notes
- id: d
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: D()(uint256)
  is: 0
  says: the pool's invariant D is zero
  for:
  - notes
- id: virtual-price
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: virtual_price()(uint256)
  is: 0
  says: the pool's cached virtual price is zero
  for:
  - notes
- id: xcp-profit
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: xcp_profit()(uint256)
  is: 0
  says: the pool's profit counter is zero
  for:
  - notes
- id: last-timestamp
  call: '0x1270e2e6e39132d614a09ef167bc949d5e223151'
  fn: last_timestamp()(uint256)
  is: 1772027075
  says: the pool's last timestamp is 1772027075, on 2026-02-25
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
- who: r-1270e2e6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: Curve two-coin pool LP token permit recovers with ECDSA and compares
    to the holder with no ERC-1271 path; direct approve open; totalSupply and balances zero at block; project curve
    from source line 6'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the Curve two-coin pool LP token permit recovers with ECDSA and compares to the holder with no ERC-1271 path, approve is direct, and total supply is zero at the block. All 22 checks pass."
  claims: "3bc91f647d3654fb3756e1b18ff38cf3ad9ce79dfcfd045691ba1f65d3e8c5d3"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. The LP token's total supply is zero at the block, so no LP holder exists today. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1270e2e6e39132d614a09ef167bc949d5e223151#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1270e2e6e39132d614a09ef167bc949d5e223151#code) sets the caller's own allowance without a signature.
- The [LP token](https://etherscan.io/address/0x1270e2e6e39132d614a09ef167bc949d5e223151#code) has zero total supply at the block, so no LP holder exists.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) asserts a non-zero owner (line 1391) and an unexpired deadline (line 1392), builds the EIP-712 digest with the owner's nonce, and on line 1406 requires ecrecover(digest, v, r, s) to equal the owner before bumping the nonce (line 1408) and setting the allowance (line 1409). approve (line 1352) sets the caller's own allowance on line 1361 without a signature, so the same act stays open by a direct call. No pause flag or other guard sits on the permit path. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so line 1406 fails for it; an EIP-7702 delegation still recovers. The verified source contains ecrecover once (line 1406), and the bytecode holds neither ERC-1271 selector. At the block the LP token's total supply is zero; the pool holds no ETH, USDC or plDXY-BEAR, and its balances, D, cached virtual price and profit counter are zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch.
- Ruled out: another signed function left out of this card: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: a rated issue: the bytecode calls precompile 0x01 with GAS (PUSH1 0x01 GAS STATICCALL), so no gas amount is fixed in code, and the dossier lists no replay for this code.
- Ruled out: a pool in use with LP holders: at the block totalSupply, balances, D, virtual_price and xcp_profit are all zero, and the pool holds no ETH, USDC or plDXY-BEAR; the pool is named Curve.fi USDC/plDXY-BEAR with coins USDC and plDXY-BEAR, so it is a deployed pool with its own name and coins, not an implementation, and the dossier lists no copies of its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
