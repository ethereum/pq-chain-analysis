---
id: curvetwocryptooptimized-a927f09d-signed-shortcut-lost
format: 2
title: BNLUSDt holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: permit-body
  source: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1363
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool token's supply is zero at the block
  for:
  - what
- id: symbol
  call: '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  fn: symbol()(string)
  is: BNLUSDt
  says: the token's symbol is BNLUSDt
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  is: '0'
  says: the pool holds no ETH
  for:
  - notes
- id: coin0
  call: '0x24d84ab1fd4159920084deb1d1b8f129aff97505'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  is: '0'
  says: the pool holds none of its first coin
  for:
  - notes
- id: coin1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5'
  is: '0'
  says: the pool holds no USDT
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
- who: r-a927f09d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "2086000676920bbbd352e4db284aca7abb7676ae3c6cbf90c933ac84d7df65ec"
related: []
---

## What happens

The BNLUSDt pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block the pool is empty: its token supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa927f09df8e42a112f1b3567f5b8be62bd8f53a5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1410) requires a non-zero owner (line 1391) and an unexpired deadline (line 1392), builds the EIP-712 digest with the owner's nonce, and asserts that ecrecover of the signature equals the owner (line 1406) before it bumps the nonce and sets the allowance. There is no pause flag or role check on this path. approve (line 1352) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is in the bytecode. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. At the block the LP token supply is zero and the pool holds no ETH and none of its two coins, so no holder is affected today; anyone can add liquidity and become one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the bytecode, and permit has no such branch.
- Ruled out: another signed function: ecrecover appears once in the source, in permit (line 1406).
- Ruled out: a gas limit on the recovery: the ecrecover builtin forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: the address is an initialized pool with coins set (coins(0) BNL, coins(1) USDT), deployed by its factory; its supply is zero, so it has no holders at the block.
- Ruled out: holdings: ETH balance 0, and balanceOf of both coins is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
