---
id: liquiditygaugev6-f54342d2-signed-shortcut-lost
format: 2
title: Gauge token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xf54342d2aa95f6f6afd2535bfafe98a233e201ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: 'Holders: approve by a direct call instead of permit once your account has real code; an EIP-7702 delegation
  keeps permit working.'
evidence_level: source
checks:
- id: ecdsa
  source: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only when ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance and bumps the nonce
  for:
  - evidence-1
  - what
- id: guards
  source: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 561
  has: 'assert block.timestamp <= _deadline  # dev: permit expired'
  says: permit's only guards before recovery are a non-zero owner, the deadline and the owner's nonce
  for:
  - what
- id: approve
  source: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: project-code
  source: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  file: LiquidityGaugeV6.vy
  line: 179
  has: 'name: String[64] = concat("Curve.fi ", symbol, " Gauge Deposit")'
  says: the constructor names the token a Curve.fi gauge deposit
  for:
  - project
  - what
- id: name
  call: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  fn: name()(string)
  args: []
  is: Curve.fi RWA/crvUSD Gauge Deposit
  says: the token's on-chain name, set by the constructor, names Curve.fi
  for:
  - project
  - what
- id: supply
  call: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: code
  code: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  is: contract
  bytes: 10725
  says: the address holds runtime contract code of 10,725 bytes
  for:
  - notes
- id: no1271
  bytecode: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xf54342d2aa95f6f6afd2535bfafe98a233e201ab'
  has: 2c4d74fc
  absent: true
  says: nor the selector shifted left one bit
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f54342d2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token holders whose accounts take
    real code lose permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573) with no ERC-1271 call or selector; approve (514-527) sets the same allowance directly; permit reads no is_killed; supply 0"
  claims: "2c21333f293d364bae75618606e4cfad48810a5e693faa57d92f26f6885a90f2"
related: []
---

## What happens

This Curve gauge deposit token lets a holder approve a spender by a permit signature, checked with ECDSA only, or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Permit has no pause and is live, but no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xf54342d2aa95f6f6afd2535bfafe98a233e201ab#code) sets the allowance only if ecrecover returns the owner; it never asks the owner's code (ERC-1271).
- [approve](https://etherscan.io/address/0xf54342d2aa95f6f6afd2535bfafe98a233e201ab#code) sets the same allowance for the caller with a plain call, no signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) checks that the owner is not zero and the deadline has not passed, builds the EIP-2612 digest with the owner's current nonce, requires ecrecover of it to equal the owner (line 573), then sets allowance[owner][spender] and bumps the nonce (lines 575-576). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the assert fails for that owner. approve (lines 513-530) sets allowance[msg.sender][spender] by a direct call, the same act with no signature. permit reads no kill flag, phase or pause: its only guards are the non-zero owner, the deadline and the nonce, all per signature, so the path is live at the block. The total supply is 0 at the block, so no holder exists yet. The address runs its own runtime code (10,725 bytes, built by the constructor at line 169, no initializer); its name() returns the name the constructor set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (lines 27-28) and a docstring claims support, but permit calls only ecrecover (line 573), and the runtime code holds neither 0x1626ba7e nor its one-bit shift.
- Ruled out: a pause on the signed path: set_killed (lines 751-760) sets is_killed, which permit does not read.
- Ruled out: an unused blueprint: the code at the address is runtime code, not an EIP-5202 blueprint, and name() answers with the constructor's value.
- Ruled out: a rated issue: the allowance is the holder's own; nothing another party already acted on is checked later, and no gas amount is fixed in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
