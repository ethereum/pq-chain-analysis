---
id: liquiditygaugev6-cbd7acaf-signed-shortcut-lost
format: 2
title: 'Curve tGBPUSDC gauge: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path fails, and only for a holder whose account takes real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcbd7acaffd2c11256d701b2715c493ff088522a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge holders to use approve instead of permit once their account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: author
  source: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
- id: permit-ecrecover
  source: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  has: 1626ba7e
  absent: true
  says: the code never calls the final ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: full-gas
  bytecode: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL)
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  has: 610bb8
  absent: true
  says: the runtime code pushes no constant 3,000 gas for the recovery call
  for:
  - notes
- id: gauge-name
  call: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  fn: name()(string)
  is: Curve.fi tGBPUSDC Gauge Deposit
  says: the gauge is the tGBP/USDC pool's deposit gauge
  for:
  - what
- id: not-killed
  call: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  fn: totalSupply()(uint256)
  is: '0'
  says: nobody holds gauge shares at the block
  for:
  - evidence-3
  - what
- id: reward-count
  call: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  fn: reward_count()(uint256)
  is: '0'
  says: no reward token is configured on the gauge at the block
  for:
  - notes
- id: lp-token
  call: '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  fn: lp_token()(address)
  is: '0xb09A96129d113845F466215DFe8dFEe261eA7D17'
  says: the gauge's LP token is the tGBP/USDC pool
  for:
  - notes
- id: lp-held
  call: '0xb09a96129d113845f466215dfe8dfee261ea7d17'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcbd7acaffd2c11256d701b2715c493ff088522a1'
  is: '0'
  says: the gauge holds no LP tokens at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cbd7acaf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve tGBP/USDC gauge live but empty at the block, permit never
    calls the declared ERC-1271 interface, approve direct, all-gas recovery rules out fixed gas.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-ran clean at the block: the verified source's recovery-equals-holder check with the declared-but-never-called ERC-1271 interface, approve writing the caller's allowance, and the live-but-empty state; the project claim carries the author-line check."
  claims: "caa3b84eb2e707f37c530da0f3bcbe1cc5aec32fdac027f7e9dd0bb219900509"
related: []
---

## What happens

This tGBP/USDC Curve gauge is live but empty: nobody holds its shares and it holds no LP tokens. A holder approves a spender of its tokens by signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xcbd7acaffd2c11256d701b2715c493ff088522a1#code) requires that the ECDSA signature recovers to the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0xcbd7acaffd2c11256d701b2715c493ff088522a1#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0xcbd7acaffd2c11256d701b2715c493ff088522a1#code) is not killed but nobody holds its shares and it holds no LP tokens at the block.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest with the holder's nonce, asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce. Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails and that holder cannot use permit; an EIP-7702 delegation still recovers. approve (line 527), increaseAllowance (line 583) and decreaseAllowance (line 601) set the same allowance for msg.sender with no signature, so a holder whose account has real code calls them from that code. The only call to the recovery precompile in the bytecode (offset 4447) pushes the precompile address and GAS, so the higher recovery price does not break permit for anyone else. State at block 26,438,999: is_killed false, totalSupply 0, reward_count 0, lp_token the tGBP/USDC pool (0xb09A96129d113845F466215DFe8dFEe261eA7D17) whose balance the gauge holds none of. The study's 90-day read counts one call to this gauge, last at block 26,302,230.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: the source declares the interface (lines 27-28) and the permit docstring claims support (line 547), but permit never calls isValidSignature; the only signature check is line 573, and the final ERC-1271 selector is absent from the bytecode.
- Ruled out: A fixed gas amount for the recovery: the only precompile call (bytecode offset 4447) passes GAS, and no constant 3,000 gas (PUSH2 0x0bb8) is in the code, so nothing breaks with nobody migrating.
- Ruled out: A signature another party holds and this contract checks again later: permit is checked once in the call that grants it and consumed by the nonce, so this stays a notice and not a rated finding.
- Ruled out: An unused implementation or retired copy: this address is its own factory gauge, initialized and not killed, though nobody holds shares at the block; the scanner finds no copies and no proxies pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
