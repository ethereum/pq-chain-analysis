---
id: liquiditygaugev6-60d3d7eb-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x60d3d7ebbc44dc810a743703184f062d00e6db7e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  file: LiquidityGaugeV6.vy
  line: 576
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature recovering to the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  file: LiquidityGaugeV6.vy
  line: 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  fn: totalSupply()(uint256)
  is: '2037041868101338721071'
  says: 2,037 gauge tokens are deposited at this address
  for:
  - what
  - whose
- id: holder
  call: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x989aeb4d175e16225e39e87d0d97a3360524ad80'
  is: '1945848108235848525910'
  says: a depositor, 0x989aeb4d, holds 1,945 of the gauge tokens
  for:
  - whose
- id: author
  source: '0x60d3d7ebbc44dc810a743703184f062d00e6db7e'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60d3d7eb, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Copy row added in this review (Curve crvCRVUSDTBTCWSTETH LiquidityGaugeV6; family row 0x23376482
    removed): permit ECDSA only (no ERC-1271 call despite the doc comment) beside approve; 2,037 gauge tokens deposited,
    mostly by lockers. INFORMATIONAL PQ-19, liveness, whose users. Refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team curve rests on `author`: LiquidityGaugeV6.vy lines 5-5: @author Curve.Fi"
  claims: "cb94a1de64583e80c92dae784f2557c62e18fa3f6105979f8c5aeda728262efc"
related: []
---

## What happens

This Curve gauge token, with 2,037 tokens deposited, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x60d3d7ebbc44dc810a743703184f062d00e6db7e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x60d3d7ebbc44dc810a743703184f062d00e6db7e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 537-582) builds the EIP-2612 digest and requires ecrecover(digest, v, r, s) == _owner (line 576) before setting the allowance (line 578). approve (lines 517-533) sets the caller's own allowance (line 530). The ERC1271 interface is declared (line 26) and the doc comment mentions ERC-1271, but nothing calls it: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The recovery forwards all remaining gas to the precompile, so nothing fails with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the interface is declared but never called; neither selector 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: another signed function: permit is the only recovery in the source.
- Ruled out: an unused copy: 2,037 tokens are deposited here, 1,945 of them held by 0x989aeb4d; the family's former row 0x23376482 holds nothing and was removed.
- Ruled out: a rated gas issue: the recovery is a staticcall with all remaining gas (GAS STATICCALL), no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
