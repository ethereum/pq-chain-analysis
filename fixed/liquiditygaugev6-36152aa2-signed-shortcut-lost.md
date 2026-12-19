---
id: liquiditygaugev6-36152aa2-signed-shortcut-lost
format: 2
title: Gauge token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: curve
  source: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: lp
  call: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  fn: lp_token()(address)
  is: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  says: the gauge stakes the LP token at 0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd
  for:
  - what
- id: lpsym
  call: '0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd'
  fn: symbol()(string)
  is: USD3rgUSD
  says: the staked LP token's symbol is USD3rgUSD
  for:
  - what
- id: supply
  call: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge's total supply is 0
  for:
  - what
- id: killed
  call: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: killgate
  source: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: the killed flag only zeroes the CRV emission rate
  for:
  - what
- id: mgr
  logs: '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301213
  to: 26303213
  count: 1
  says: one SetGaugeManager event in blocks 26,301,213 to 26,303,213
  for:
  - notes
- id: rgusd
  call: '0x78da5799cf427fee11e9996982f4150ece7a99a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2'
  is: '286620872945815790'
  says: the gauge holds 286620872945815790 units of the rgUSD reward token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36152aa2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "fe43df33621cbd643840bfbfbf274cb17ad5d6baac7e840de45add2c63bf385c"
related: []
---

## What happens

This Curve gauge for the USD3rgUSD pool accepts a permit only as an ECDSA signature of the token holder. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. Permit is open, but nothing is staked at the block.

## Evidence

- [permit](https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code) requires that ecrecover of the signed digest equals the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code) sets the caller's allowance directly, without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest with the holder's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance and bumps the nonce. The ERC1271 interface is declared (line 28) but never called, so a holder whose account takes real code gets no permit under EIP-8151. approve (lines 514-530) sets allowance[msg.sender][spender] from the holder's own call, so the same allowance stays reachable. is_killed is false at the block and only zeroes CRV emissions in _checkpoint (lines 241-243); it does not gate permit or deposits. totalSupply is 0 at the block: no gauge tokens exist, so permit currently approves nothing. The gauge holds about 0.2866 rgUSD of reward token. The only call in the 90 days to the block (block 26,302,213) emitted SetGaugeManager, not an Approval from permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared at line 28 but permit (lines 534-580) calls only ecrecover.
- Ruled out: a rated issue: permit forwards all gas to ecrecover, no gas constant; nothing breaks with nobody migrating.
- Ruled out: a killed gauge closing the path: is_killed is false and only gates CRV emissions, not permit or deposits.
- Ruled out: whose: totalSupply is 0, so no user deposits are held; the 0.2866 rgUSD reward balance has no staker to claim it, and whose it is was not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
