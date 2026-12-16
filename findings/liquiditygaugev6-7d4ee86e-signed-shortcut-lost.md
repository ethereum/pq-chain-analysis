---
id: liquiditygaugev6-7d4ee86e-signed-shortcut-lost
format: 2
title: Gauge token holders whose accounts take real code lose permit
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
  address: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: author
  source: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - what
- id: permit-body
  source: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: lp-token
  call: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  fn: lp_token()(address)
  is: '0x525e99f743ee495f3b032baa737bc590dc1c85b5'
  says: the gauge was set up with its LP token
  for:
  - what
- id: supply
  call: '0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge deposit token supply is zero
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d4ee86e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve LiquidityGaugeV6: permit accepts only the owner''s ECDSA signature, beside approve for
    the caller; LP token set, no deposits at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the owner's ecrecover result (recover); approve direct (approve-body, approve-fn); LP token set, supply 0 (lp-token, supply)"
  claims: "5ecdeef0c77b646d8a2ae7f106df4791c17ec46cf915157ded77886316e2512b"
related: []
---

## What happens

This Curve gauge's deposit token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Nobody holds a deposit in this gauge; its token supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7d4ee86e7d1f9604a968ccbea0e91616fa33555c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 534) checks that the owner is not the zero address and that the deadline has not passed (lines 558-559), builds the EIP-712 digest with the owner's nonce, and on line 573 requires ecrecover of the digest to equal the owner before it sets the allowance and bumps the nonce (lines 575-576). No flag, kill switch or phase guards this path; is_killed only stops CRV emissions in the checkpoint. approve (line 514) sets the caller's own allowance on line 527. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source declares an ERC1271 interface and its comment on line 547 claims support, but permit never calls it, and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function left out of this card: line 573 is the only ecrecover in the source.
- Ruled out: a fixed gas amount for the recovery: the recovery is Vyper's ecrecover builtin, and the study's scan records no constant gas for it at this code.
- Ruled out: an unused address: the constructor ran here (lp_token is set to 0x525e99f743ee495f3b032baa737bc590dc1c85b5), and the dossier counts 2 calls to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
