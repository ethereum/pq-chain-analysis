---
id: liquiditygaugev6-dd2d0d32-signed-shortcut-lost
format: 2
title: Curve crvinrETH gauge depositors lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A depositor loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit checks the owner and deadline, then requires the ECDSA recovery to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: permit-exec
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x65E1B03aE738d27A674992a5d2E1041CeCB114C8'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1794973079
  - 28
  - '0x49ffb9de0e0f2978e86ab515bc2dd91e169f2295b7477d7d87b4af7d0e7a6e8d'
  - '0x6efedb6eb5da84ab68901ee300ff1bccf4344885ae410617abc2fcd3a0ceba29'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: 'executed as a call simulation: permit accepts a valid signature from the named owner'
  for:
  - evidence-1
  - what
- id: permit-owner-check
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1794973079
  - 28
  - '0x49ffb9de0e0f2978e86ab515bc2dd91e169f2295b7477d7d87b4af7d0e7a6e8d'
  - '0x6efedb6eb5da84ab68901ee300ff1bccf4344885ae410617abc2fcd3a0ceba29'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: 'executed as a call simulation: the same signature is refused when the recovery does not return the owner'
  for:
  - evidence-1
  - what
- id: no-1271-call
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: isValidSignature(bytes32,bytes)(bytes32)
  args:
  - '0x58d3e675a783f04540e76f6dc36503b8bb9b69458feed444a004762988d0408c'
  - 0x
  reverts: true
  says: 'executed as a call simulation: the contract answers no ERC-1271 isValidSignature call'
  for:
  - evidence-1
- id: no-1271-final
  bytecode: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: approve-direct
  source: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: approve-fn
  selector: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - evidence-2
- id: approve-exec
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: 'executed as a call simulation: the direct approve runs without a signature'
  for:
  - action
  - evidence-2
  - what
- id: supply-empty
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge holds no deposits at the block
  for:
  - what
- id: gauge-name
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: name()(string)
  is: Curve.fi crvinrETH Gauge Deposit
  says: this is the Curve deposit gauge for the crvinrETH (inrETH/rETH) pool
  for:
  - notes
- id: curve-author
  source: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
- id: not-killed
  call: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548'
  has: '0x6101c060015afa'
  says: the code's single recovery call passes the gas opcode to the precompile, not a fixed gas amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd2d0d32, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 crvinrETH gauge: EIP-2612 permit requires
    ecrecover(...) == _owner (LiquidityGaugeV6.vy:573), so a depositor whose account takes real code loses the signed
    path while direct approve (line 527) keeps working; the declared ERC-1271 interface is never used (isValidSignature
    reverts, selectors absent) and the single recovery call forwards all remaining gas, so nothing fails by itself;
    migration notice, INFORMATIONAL PQ-19, nothing locked, gauge live but empty at block 26438999. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit exists (selector 0xd505accf) and its only signature check is assert ecrecover(digest, _v, _r, _s) == _owner (line 573) with the zero-owner and deadline guards caller-chosen; a valid permit executed and succeeds, and the same signature naming another owner reverts; approve (0x095ea7b3) sets the caller's allowance with no signature (line 527) and an executed approve passed; neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 10,725 runtime bytes and an isValidSignature call reverts; the single recovery call passes the gas opcode (0x6101c060015afa present), so no fixed-gas issue; the gauge is not killed and empty at block 26,438,999 (totalSupply 0), its name reading Curve.fi crvinrETH Gauge Deposit; Curve.Fi is named in the verified source. PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "eeda5f2b4b86d4301ac8ba40c0421fc92aa33a6d96b115948443a4a4f659af91"
related: []
---

## What happens

A depositor can approve a spender with an ECDSA-signed permit or a direct approve call. permit recovers the signature and requires it to equal the owner. A depositor whose account takes real code loses permit; an EIP-7702 delegation still works. The gauge holds no deposits at the block.

## Evidence

- [permit](https://etherscan.io/address/0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548#code) recovers the signature with ECDSA and requires it to equal the owner; the code never asks the owner's account (an isValidSignature call reverts).
- [approve](https://etherscan.io/address/0xdd2d0d32dcae80e4cbd87a609cc72f5b1a042548#code) sets the caller's allowance with no signature, so the direct path stays open.

## Reviewer notes

### Mechanism

permit (lines 558-573) asserts the owner is not the zero address and the deadline has not passed, builds the EIP-2612 digest, and then requires ecrecover(digest, _v, _r, _s) to equal the owner argument (line 573) before setting the allowance (line 575). Under EIP-8151 the recovery returns nothing for an account that holds real code, so the assert fails and permit stops for that depositor; an account with only an EIP-7702 delegation still recovers. approve (line 527) sets the caller's allowance with no signature and keeps working. The declared ERC-1271 interface is never called: the compiled code answers no isValidSignature call, although the permit text claims wallet support. The contract's single recovery call gives the precompile all remaining gas (the call's byte sequence is unique in the code), so nothing fails on a fixed gas amount. At the block the gauge holds no deposits (total supply 0) and is not killed; the study's read shows one call to it in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the interface is declared and never called, the compiled code holds neither isValidSignature selector, and an isValidSignature call reverts; the permit text's claim of wallet support is stale.
- Ruled out: a fixed-gas recovery: the code's single recovery call is given the gas opcode (all remaining gas), so no permit call fails on a fixed amount below the new price.
- Ruled out: an unused implementation: the storage is initialized (name, pool token, factory and manager are set), no proxy or clone points here, the creating factory's code holds no reference to this address, and the study's read shows one call in the 90 days before the block.
- Ruled out: a second signed function beside permit: no other function in the verified source recovers a signature.
- Ruled out: a signature checked after the fact: permit acts on the signature in the call that presents it and stores nothing to re-check later, so this is a notice, not a rechecked-signature finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
