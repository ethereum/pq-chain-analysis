---
id: curvetwocryptooptimized-21c707ec-signed-shortcut-lost
format: 2
title: ETH/USDC pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95#code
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
- id: permit-body
  source: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1364
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addliq
  source: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 455
  - 461
  has: def add_liquidity(
  says: add_liquidity is external with only a reentrancy lock
  for:
  - what
- id: permit-fn
  selector: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: name()(string)
  is: ETH/USDC
  says: the pool's LP token is named ETH/USDC
  for:
  - what
- id: coin0
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: coin 0 is USDC
  for:
  - notes
- id: coin1
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: coin 1 is WETH
  for:
  - notes
- id: supply
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool has issued no LP tokens at the block
  for:
  - what
- id: bal0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  is: '0'
  says: the pool holds no USDC
  for:
  - notes
- id: bal1
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  is: '0'
  says: the pool holds no WETH
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  is: '0'
  says: the pool holds no ETH
  for:
  - notes
- id: factory
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: factory()(address)
  is: '0x98EE851a00abeE0d95D08cF4CA2BdCE32aeaAF7F'
  says: the pool was deployed by this factory
  for:
  - notes
- id: pbal0
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: balances(uint256)(uint256)
  args:
  - '0'
  is: '0'
  says: the pool's internal balance of coin 0 is zero
  for:
  - notes
- id: pbal1
  call: '0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95'
  fn: balances(uint256)(uint256)
  args:
  - '1'
  is: '0'
  says: the pool's internal balance of coin 1 is zero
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
- who: r-21c707ec, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve TwoCrypto ETH/USDC pool at 0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95: permit recovers
    the signer with ecrecover and requires the result to equal _owner (line 1406), with no ERC-1271 path; approve
    (line 1352) sets the caller''s own allowance directly. A valid permit works at the block, so the signed path
    is live; a holder whose account takes real code loses permit, while an EIP-7702 delegation keeps working and
    approve remains open directly. The ecrecover staticcall is given GAS, not a fixed amount. LOW -> INFORMATIONAL
    PQ-19, liveness. The pool has issued no LP tokens and holds no ETH, USDC or WETH; it is not a proxy and has
    no upgrade path. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ecrecover and requires equality with _owner, approve sets the caller's allowance directly, no ERC-1271 selectors exist, the ecrecover call uses GAS, and the pool has zero LP supply and no ETH/USDC/WETH at the block."
  claims: "2bb8a43081c42df2bf67dd889a30793747d32b1e1cf249fddac91c5ca17fd020"
related: []
---

## What happens

This ETH/USDC Curve pool is its own LP token, which a holder approves with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is open for deposits but has issued no LP tokens yet.

## Evidence

- [permit](https://etherscan.io/address/0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x21c707ecb5ba16ad7e04fa53df81480bd4fc5d95#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The pool contract is its own ERC-20 LP token (Vyper 0.3.10). permit (lines 1366-1410) asserts the owner is not zero and the deadline has not passed, builds the EIP-2612 digest with the owner's nonce, and asserts that ecrecover returns the owner (line 1406) before it bumps the nonce and sets the allowance. approve (line 1352) sets the caller's own allowance directly. Neither isValidSignature selector is in the runtime code. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert; a delegated account still recovers. The only guards are the per-call owner, deadline and nonce: no pause or kill flag exists, so the path is live. The pool was deployed by its factory, has coins USDC and WETH, and at the block has total supply 0, both pool balances 0, and holds no ETH, USDC or WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code, and permit compares the recovered address with the owner directly (line 1406).
- Ruled out: another signed function: line 1406 is the only ecrecover in the source.
- Ruled out: an unused implementation: this is a factory-deployed pool with its own state (name, coins, factory) set in its constructor; it has no initializer and is not a proxy. It is empty (total supply 0) but add_liquidity has no gate beyond its reentrancy lock, so anyone can deposit.
- Ruled out: a closed path: permit has no pause or other guard besides the owner, deadline and nonce.
- Ruled out: a fixed gas amount: Vyper's ecrecover passes the gas the call needs; no breaks-by-itself effect was found.
- Ruled out: project: the source's author line names Curve.Fi, but the pool was created through a permissionless factory, so no team that must act is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
