---
id: liquiditygaugev6-e744cee1-signed-shortcut-lost
format: 2
title: Curve USD1-2crv gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe744cee18486fb669a5e608f241db2c88e942ee0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: symbol
  call: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  fn: symbol()(string)
  is: USD1-2crv-gauge
  says: the gauge's token is the USD1-2crv gauge deposit
  for:
  - what
- id: supply
  call: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lptoken
  call: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  fn: lp_token()(address)
  is: '0xc09e82f81cb811db0922dd48206fc2e212322caf'
  says: the address of the LP token the gauge takes deposits of
  for:
  - notes
- id: lpheld
  call: '0xc09e82f81cb811db0922dd48206fc2e212322caf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: sel1271
  selector: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the runtime code
  for:
  - evidence-1
- id: sel1271legacy
  selector: '0xe744cee18486fb669a5e608f241db2c88e942ee0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 overload selector 0x20c13b0b is absent from the runtime code
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e744cee1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve USD1-2crv LiquidityGaugeV6 gauge: permit''s only check is
    the assert ecrecover(digest, _v, _r, _s) == _owner at LiquidityGaugeV6.vy line 573 with both ERC-1271 selectors
    absent, and approve at line 527 is the signature-free direct path, so a holder whose account takes real code
    loses permit while approve keeps working and an EIP-7702 delegation keeps recovering; the signed path is open
    and ungated (a dummy-signature call reverts at the signature check), the address runs the full 10,725-byte gauge
    with no proxy slots and holds nothing at block 26438999 (supply 0, LP 0, ETH 0, CRV 0); confirmed INFORMATIONAL
    PQ-19 migration notice, project curve, whose users by the deposit flow. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: every claim is backed by a check re-run at the block \u2014 the permit assert (line 573) and approve (527) by source, both ERC-1271 selectors (final and legacy) absent from the runtime code, the gauge's USD1-2crv identity and lp_token read on chain, and the empty live state (supply 0, no LP held, not killed). whose is backed by the deposit check at value 0. A migration notice is INFORMATIONAL."
  claims: "730f62877f682c1828792fbddec5769890e278e65ffaadfc8e9e795fd2f56fc8"
related: []
---

## What happens

This Curve gauge for the USD1-2crv pool lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. At this block nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xe744cee18486fb669a5e608f241db2c88e942ee0#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. The permit docstring (line 547) says it supports ERC-1271 wallets, but the ERC1271 interface (lines 27-28) is declared and never called, and neither the final nor the legacy isValidSignature selector is in the runtime code. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token, reward_count is 0 and it is not killed; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-28) is declared and never called, and the final selector 0x1626ba7e and the legacy 0x20c13b0b are both absent from the runtime code (checks sel1271 and sel1271legacy).
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards all but a 64th of the gas; the dossier lists no replay for this address.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its name, symbol and lp_token are set at the block) and the study's 90-day read holds one call to it.
- Ruled out: a rechecked signature (the rated pattern beside this notice): permit checks the signature in the same call that sets the allowance; no other party holds it first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
