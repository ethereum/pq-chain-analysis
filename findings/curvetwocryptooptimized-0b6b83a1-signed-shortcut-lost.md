---
id: curvetwocryptooptimized-0b6b83a1-signed-shortcut-lost
format: 2
title: NapierV2 PT/USD0 pool holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0b6b83a105fd8e35399094b605391ab48b223dac#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: erc20
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: the pool also implements the ERC20 token interface
  for:
  - what
- id: permit-fn
  selector: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1406
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: after the signature check permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and keeps an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - evidence-3
  - what
- id: balances-0
  call: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the pool records no balance of its first coin
  for:
  - evidence-3
  - what
- id: balances-1
  call: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the pool records no balance of its second coin
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - evidence-3
  - what
- id: coin-0-bal
  call: '0x35d8949372d46b7a3d5a56006ae77b215fc69bc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  is: 0
  says: the pool holds none of its first coin (bUSD0)
  for:
  - evidence-3
  - what
- id: coin-1-bal
  call: '0xb9eefc692e2d853c8ac5964f6f2cda7825470aea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  is: 0
  says: the pool holds none of its second coin (PT-USD0++)
  for:
  - evidence-3
  - what
- id: code
  code: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  is: contract
  bytes: 18355
  says: the address holds contract code, not a delegation
  for:
  - notes
- id: no-proxy
  storage: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: name
  call: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: name()(string)
  is: NapierV2-PT/USD0 Liquid Bond@16/3/2025
  says: the pool's own name identifies it as a NapierV2 PT/USD0 pool
  for:
  - notes
- id: symbol
  call: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: symbol()(string)
  is: NPR-PT/USD0++@16/3/2025
  says: the LP token's symbol
  for:
  - notes
- id: add-liquidity
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 549
  - 556
  has: self.mint(receiver, d_token)
  says: add_liquidity has an empty-pool branch that mints LP tokens
  for:
  - notes
- id: admin-call
  call: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  fn: admin()(address)
  is: '0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187'
  says: admin() returns the factory's admin address
  for:
  - notes
- id: admin-ramp
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  line: 1779
  has: assert msg.sender == factory.admin()
  says: ramp_A_gamma is restricted to the factory admin
  for:
  - notes
- id: admin-stop
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  line: 1824
  has: assert msg.sender == factory.admin()
  says: stop_ramp_A_gamma is restricted to the factory admin
  for:
  - notes
- id: admin-params
  source: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  file: CurveTwocryptoOptimized.vy
  line: 1859
  has: assert msg.sender == factory.admin()
  says: apply_new_parameters is restricted to the factory admin
  for:
  - notes
- id: ecr-gas
  bytecode: '0x0b6b83a105fd8e35399094b605391ab48b223dac'
  has: 60015afa
  says: the one call to the recovery precompile forwards all remaining gas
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
- who: r-0b6b83a1, the row's refuter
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
    with no ERC-1271, direct approve stays open; pool empty at block (totalSupply 0, both coins 0, ETH 0) and permissionless
    add_liquidity reopens it'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; Curve pool permit asserts ecrecover == owner with no ERC-1271 selectors, approve is direct; pool empty at block with no LP supply, coins or ETH."
  claims: "9e59cf925ef15693841da4ec36515f94a97567c2ddaf5b23c8d2ec68ed003ba0"
related: []
---

## What happens

This pool is also an LP token: a holder sets an allowance with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool is empty at the block, with no LP supply and none of its two coins held.

## Evidence

- [permit](https://etherscan.io/address/0x0b6b83a105fd8e35399094b605391ab48b223dac#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0b6b83a105fd8e35399094b605391ab48b223dac#code) sets the caller's own allowance without a signature.
- The [pool](https://etherscan.io/address/0x0b6b83a105fd8e35399094b605391ab48b223dac#readContract) has no LP supply, holds none of its two coins and no ETH at the block.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1366-1410) rejects a zero owner and an expired deadline, builds the EIP-2612 digest from the owner's nonce, and requires ecrecover(digest, v, r, s) to equal _owner (line 1406); it then increments the owner's nonce and sets allowance[_owner][_spender] through _approve (line 1409). The code never asks the owner's account: neither ERC-1271 selector is in the runtime code, and no other function in the source recovers a signature. approve (lines 1352-1362) sets allowance[msg.sender][_spender] directly through _approve (line 1361). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so permit reverts for that owner, while approve stays open. At block 26,438,999 totalSupply is 0, both internal balances are 0, both coins' balanceOf(this) is 0 and ETH is 0: the pool is empty, but add_liquidity (line 457) has an empty-pool branch (line 549) and no pause, so LP tokens can be minted again. The EIP-1967 implementation slot is empty; the three admin-only functions (lines 1779, 1824, 1859) only change A, gamma, fee and rebalancing parameters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and permit has no branch that calls the holder's account.
- Ruled out: another signed function in this contract: the verified source has only one ecrecover call, in permit (line 1406).
- Ruled out: a fixed gas amount: permit calls the Vyper ecrecover builtin directly (line 1406), with no gas argument and no low-level call.
- Ruled out: implementation code used through proxies: the EIP-1967 implementation slot is empty, the address is not a proxy, and the constructor set this address's own name, symbol and coins.
- Ruled out: the signed path closed for good: the pool is empty at the block, but add_liquidity has no pause or owner guard and has an empty-pool branch (line 549), so anyone can mint LP tokens again.
- Ruled out: the factory admin changing permit or the pool's code: the three admin-only functions only set A, gamma, fee and rebalancing parameters (source lines 1779, 1824, 1859), and the verified source has no delegatecall or selfdestruct.
- Ruled out: a rated issue beside this notice: ecrecover is called with all remaining gas, and permit is checked and used in the same call, so no signature another party holds is re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
