---
id: liquiditygaugev6-c7c770ca-signed-shortcut-lost
format: 2
title: 'Curve aUSDT-USDT gauge: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its account to real code; that holder still approves by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xc7c770ca14d06a0c881ec551ab8e58e6b256326a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge users to use approve instead of permit once their account takes real code; a 7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: author
  source: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
  - what
- id: gauge-name
  call: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  fn: name()(string)
  is: Curve.fi aUSDT-USDT Gauge Deposit
  says: the gauge is the aUSDT-USDT pool's deposit token, named Curve.fi aUSDT-USDT Gauge Deposit
  for:
  - what
- id: permit-ecdsa
  source: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the token holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  fn: approve(address,uint256)
  says: the running code has the direct approve function
  for:
  - what
- id: full-gas
  bytecode: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens are minted at the block
  for:
  - evidence-3
  - what
- id: lp-token
  call: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  fn: lp_token()(address)
  is: '0x8f476f43baa2d4b6c215d2408340919bf7de0520'
  says: the pool's LP token, which deposits pull into the gauge
  for:
  - evidence-3
- id: lp-held
  call: '0x8f476f43baa2d4b6c215d2408340919bf7de0520'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  is: 0
  says: the gauge holds none of the pool's LP tokens
  for:
  - evidence-3
  - what
- id: not-killed
  call: '0xc7c770ca14d06a0c881ec551ab8e58e6b256326a'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7c770ca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — docstring claims ERC-1271 but no selector in the 10,725 bytes; refuter
    ran a fresh-key end-to-end signed permit (true) and the empty-recovery shape reverts; gauge empty at block.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-ran clean at the block: the source line 573 recovery-equals-holder check, the absent ERC-1271 selectors, the refuter's end-to-end fresh-key permit that succeeds and the empty-recovery shape that reverts, approve working directly, and the empty-not-killed gauge state; the project claim carries the verified-source @author check the format asks for."
  claims: "73461a259f23f7342a33efffd309d59d1c4b8fbaad2073d2e95fcaf438c8673f"
related: []
---

## What happens

This Curve gauge token lets its holder set a spender's allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit and keeps approve. The gauge is empty at the block: no gauge tokens are minted and none of the pool's LP tokens are held.

## Evidence

- [permit](https://etherscan.io/address/0xc7c770ca14d06a0c881ec551ab8e58e6b256326a#code) requires that the ECDSA signature recovers to the token holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc7c770ca14d06a0c881ec551ab8e58e6b256326a#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0xc7c770ca14d06a0c881ec551ab8e58e6b256326a#code) is not killed and is empty: no gauge tokens are minted and it holds none of the pool's LP.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-2612 digest with the holder's nonce (line 561), asserts the deadline (line 559) and that ecrecover(digest, _v, _r, _s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce (line 576). Under EIP-8151 the recovery returns no address when the owner's account holds real code, so the assert fails and that holder cannot use permit; an EIP-7702 delegation still recovers. approve (line 527), increaseAllowance (line 583) and decreaseAllowance (line 601) set the caller's allowance with no signature, so a holder whose account has real code calls them directly. The bytecode's only call to the recovery precompile (offset 4449: PUSH1 0x01, GAS, STATICCALL) forwards all remaining gas, so the higher recovery price breaks permit for nobody else. State at block 26,438,999: is_killed false, totalSupply 0, and the lp_token (0x8f47...0520, symbol aUSDT-USDT) balance at the gauge is 0; version v6.1.0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: the source declares the interface (lines 27-28) and permit's docstring claims support (line 547), but nothing calls isValidSignature; neither selector is in the code (no-1271, no-1271-legacy).
- Ruled out: A fixed gas budget on the recovery: the only precompile call passes GAS (full-gas), so nothing fails at activation for a holder without real code; the dossier lists no replay for this address.
- Ruled out: A signature another party holds and this contract checks later: permit's signature is consumed in the same call by the nonce (line 576), and line 573 is the only recovery in the 864-line source.
- Ruled out: Not in use or an unused implementation: the facts read no proxy and no delegation here, the gauge is initialized and callable (not-killed), and the row's own read counts 1 call in 90 days (last block 26,302,230).
- Ruled out: A donated balance behind 'empty': the reads cover the minted supply, the LP token's balance at the gauge and the tool's ETH and priced-token read; the card claims no other holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
