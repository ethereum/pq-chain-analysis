---
id: curvetwocryptooptimized-0b458235-signed-shortcut-lost
format: 2
title: NapierV2 pool LP holders whose accounts take real code lose permit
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
  address: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0b458235d021d664caf86bcdd12bf11bc9ab1153#code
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
- id: contract-title
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 5
  has: '@title CurveTwocryptoOptimized'
  says: the verified source names the contract CurveTwocryptoOptimized
  for:
  - what
- id: curve-author
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as author
  for:
  - what
- id: implements-erc20
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20  # <--------------------- AMM contract is also the LP token.'
  says: the pool is also its own ERC20 LP token
  for:
  - what
- id: no-1271
  bytecode: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-gas
  bytecode: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  has: 60015afa
  says: the recovery call pushes 0x01 and GAS before STATICCALL
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: permit-body
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: nonzero-owner
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: 'assert _owner != empty(address)  # dev: invalid owner'
  says: permit refuses the zero owner, so an empty recovery cannot match
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-write
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 1290
  has: self.allowance[_owner][_spender] = _value
  says: the internal approve writes the allowance mapping
  for:
  - evidence-2
- id: approve-call
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve from an address returns true without a signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens are in circulation at the block
  for:
  - evidence-3
  - what
- id: balances0
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: '0'
  says: the first coin balance is zero at the block
  for:
  - evidence-3
  - what
- id: balances1
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: '0'
  says: the second coin balance is zero at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: name()(string)
  is: NapierV2-PT/Wrapped OUSD@17/9/2025
  says: the pool's LP token name at the block
  for:
  - notes
- id: symbol
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: symbol()(string)
  is: NPR-PT/WOUSD@17/9/2025
  says: the pool's LP token symbol at the block
  for:
  - notes
- id: used-before
  call: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  fn: totalSupply()(uint256)
  at: 23000000
  is: '6659300449684131805'
  says: the pool had LP tokens in circulation at block 23,000,000
  for:
  - notes
- id: add-liq
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 455
  - 477
  has: def add_liquidity(
  says: add_liquidity is external; its opening has no caller or pause check
  for:
  - notes
- id: add-liq-empty
  source: '0x0b458235d021d664caf86bcdd12bf11bc9ab1153'
  file: CurveTwocryptoOptimized.vy
  line: 549
  has: '# (re)instatiating an empty pool:'
  says: add_liquidity has a branch that re-instantiates an empty pool
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0b458235, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: CurveTwocryptoOptimized pool LP permit asserts ecrecover == _owner
    with no ERC-1271, direct approve stays open; pool empty at block (totalSupply 0, balances 0) and permissionless
    add_liquidity reopens it; upgradeable left not established because DELEGATECALL byte in data'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; Curve pool permit asserts ecrecover == owner with no ERC-1271 selectors, approve is direct; pool empty at block with permissionless add_liquidity reopening it."
  claims: "0c2b7df9eded049e5b22888de5fd6f3bf42ffac710f900ec5700f44d7fe56c3e"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No LP tokens are in circulation and both coin balances are zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x0b458235d021d664caf86bcdd12bf11bc9ab1153#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0b458235d021d664caf86bcdd12bf11bc9ab1153#code) sets the caller's own allowance without a signature.
- [The pool](https://etherscan.io/address/0x0b458235d021d664caf86bcdd12bf11bc9ab1153#readContract) has no LP tokens in circulation and both coin balances are zero at the block.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy lines 1365-1410) builds the EIP-712 digest from _owner, _spender, _value, the owner's nonce and _deadline, asserts ecrecover(digest, _v, _r, _s) == _owner (line 1406), then increments nonces[_owner] and sets allowance[_owner][_spender] through _approve (line 1409). _owner cannot be zero (line 1391), so the empty result EIP-8151 gives for an account with real code never matches. approve (lines 1351-1362) sets allowance[msg.sender][_spender] directly through the same _approve (line 1361; write at line 1290). Neither isValidSignature selector is in the deployed code, so the holder's account is never asked. Under EIP-8151 a holder whose account has real code loses permit; an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is 0 and both coin balances are 0: the pool is empty, and add_liquidity (lines 455-570, empty-pool branch at line 549) has no access check, so anyone can mint LP tokens and the permit path stays open for future holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 1391-1409).
- Ruled out: another signed function: the only ecrecover in the verified source is permit's (line 1406).
- Ruled out: signature-rechecked (PQ-15): permit checks its signature in the same call that sets the allowance (lines 1406-1409); no signature is stored or re-checked later.
- Ruled out: a fixed gas amount: the compiled ecrecover call pushes 0x01 and GAS before STATICCALL (bytes 60015afa), not a constant; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: closed for good: the pool is empty at the block (totalSupply 0, balances 0), but add_liquidity has no access check or pause (lines 455-461) and has a branch to re-instantiate an empty pool (line 549), so the signed path can reopen for a future holder.
- Ruled out: an unused implementation or copy: the address has its own 18,355 bytes of code, is not a proxy (proxy_of empty), has its own name and coins, had LP tokens in circulation at block 23,000,000, and its code family has one member (copies 1).
- Ruled out: a sender-gas-limits replay: none is listed in the dossier, and no transaction of this address is cited.
- Ruled out: a rated issue under this study: no fixed gas amount and no signature re-checked later; the ECDSA-only permit is the first study's quantum-exposure issue, not this row's root issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
