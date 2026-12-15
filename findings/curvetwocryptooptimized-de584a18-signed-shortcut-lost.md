---
id: curvetwocryptooptimized-de584a18-signed-shortcut-lost
format: 2
title: hemBTCUSDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xde584a1888102f8b915f1040c97baf8c98e8c2a2#code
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
- id: recover
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  fn: symbol()(string)
  is: hemBTCUSDT
  says: the pool token's symbol is hemBTCUSDT
  for:
  - what
- id: supply
  call: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool tokens exist at the block, so no holder can sign a permit
  for:
  - evidence-3
  - what
- id: addliq
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 549
  - 556
  has: self.mint(receiver, d_token)
  says: add_liquidity mints pool tokens to its receiver even when the pool is empty
  for:
  - what
- id: coin0
  call: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0x06ea695B91700071B161A434fED42D1DcbAD9f00'
  says: the pool's first coin is 0x06ea695b
  for:
  - notes
- id: coin0-sym
  call: '0x06ea695b91700071b161a434fed42d1dcbad9f00'
  fn: symbol()(string)
  is: hemiBTC
  says: the first coin's symbol is hemiBTC
  for:
  - notes
- id: coin1
  call: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second coin is 0xdac17f95
  for:
  - notes
- id: coin1-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the second coin's symbol is USDT
  for:
  - notes
- id: bal-hemi
  call: '0x06ea695b91700071b161a434fed42d1dcbad9f00'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  is: '0'
  says: the pool holds no hemiBTC
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  is: '0'
  says: the pool holds no USDT
  for:
  - notes
- id: usd0-sym
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: symbol()(string)
  is: USD0
  says: the token at 0x73a15fed has the symbol USD0
  for:
  - notes
- id: bal-usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  is: '100000000000000'
  says: the pool holds 100000000000000 base units of USD0
  for:
  - notes
- id: bal-7d30
  call: '0x7d30010ee1240efae91f20ee29a5ffd74635a1c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  is: '3876230000000000000000'
  says: the pool holds 3876230000000000000000 base units of token 0x7d30010e
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  is: '0'
  says: the pool holds no ETH
  for:
  - notes
- id: permit-guards
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: permit checks the owner is not zero and the deadline has not passed
  for:
  - notes
- id: permit-set
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit sets the allowance once the signature matches
  for:
  - notes
- id: permit-def
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined at this line
  for:
  - notes
- id: addliq-def
  source: '0xde584a1888102f8b915f1040c97baf8c98e8c2a2'
  file: CurveTwocryptoOptimized.vy
  line: 457
  has: def add_liquidity(
  says: add_liquidity is an external function defined at this line
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de584a18, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, direct approve
    remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (line 1406), approve (1361) stays; supply 0 and D() 0 at the block, add_liquidity has no pause guard, so the path is dormant as stated"
  claims: "90f3233a6a6d9d114e42be8646d095f3a0b0ee95ed2875f302fe1b80d75935b4"
related: []
---

## What happens

The hemBTCUSDT pool token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. Permit is dormant: no tokens exist, and anyone who adds liquidity reopens it. A holder whose account takes real code then loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xde584a1888102f8b915f1040c97baf8c98e8c2a2#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xde584a1888102f8b915f1040c97baf8c98e8c2a2#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xde584a1888102f8b915f1040c97baf8c98e8c2a2#readContract) is 0: no holder has tokens to approve with.

## Reviewer notes

### Mechanism

permit (line 1366) checks the owner is not zero and the deadline (lines 1391-1392), recovers the signer with ecrecover and requires it to equal the owner (line 1406), then sets the allowance (line 1409). approve (line 1361) sets the caller's own allowance. Neither ERC-1271 selector is in the code. totalSupply is 0 at the block, so no holder can use permit today; add_liquidity (line 457) mints to its receiver, also when the pool is empty (lines 549-556).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code.
- Ruled out: a closed path for good: add_liquidity mints pool tokens to its receiver even when the pool is empty (lines 549-556).
- Ruled out: holdings: the pool holds 0 of its coins hemiBTC and USDT, 100000000000000 base units of USD0 and 3876230000000000000000 base units of token 0x7d30010ee1240efae91f20ee29a5ffd74635a1c7.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
