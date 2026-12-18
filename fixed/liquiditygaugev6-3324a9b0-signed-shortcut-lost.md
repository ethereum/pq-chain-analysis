---
id: liquiditygaugev6-3324a9b0-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x3324a9b0a8e15a24cb66a93e033329340e3afdee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Grant allowances with approve, not permit, once a holder's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose ECDSA recovery equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no1271legacy
  selector: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: killed
  call: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed at the block
  for:
  - what
- id: killedgates
  source: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  file: LiquidityGaugeV6.vy
  lines:
  - 237
  - 243
  has: 'gauge_is_killed: bool = self.is_killed'
  says: the killed flag is read in the checkpoint, where it zeroes the emission rate
  for:
  - what
- id: supply
  call: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge deposit tokens exist at the block
  for:
  - what
- id: lpbal
  call: '0x90343fc2e9449e9cd001be955fad9727c815ec6d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  is: '0'
  says: the gauge holds none of its LP token at the block
  for:
  - notes
- id: deposit
  source: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's LP tokens into the gauge
  for:
  - whose
- id: credit
  source: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: each deposit is credited to the depositor's own balance
  for:
  - whose
- id: team
  source: '0x3324a9b0a8e15a24cb66a93e033329340e3afdee'
  file: LiquidityGaugeV6.vy
  line: 179
  has: concat("Curve.fi ", symbol, " Gauge Deposit")
  says: the verified source names the gauge as Curve's
  for:
  - project
- id: mgrtx
  tx: '0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11'
  to: '0x467947ee34af926cf1dcac093870f613c96b1e0c'
  ok: true
  says: the latest call in the 90 days to the block was a Safe transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3324a9b0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve gauge permit is ECDSA-only (ERC-1271 declared but never called),
    direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d1e9eea8e1ac172bd7b263a39da7711a731caf771cefc5f2a2abe2f4715dc738"
related: []
---

## What happens

This Curve gauge lets holders of its deposit token grant an allowance by ECDSA permit or approve. The killed flag only stops CRV emissions, so permit is open; no deposit tokens exist at the block. A holder whose account takes real code loses permit, keeps approve; a 7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3324a9b0a8e15a24cb66a93e033329340e3afdee#code) sets the allowance only when ecrecover returns the owner; approve sets it by a direct call.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest with the owner's nonce and requires ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] and bumps the nonce. There is no ERC-1271 fallback: the ERC1271 interface is declared and the docstring mentions it, but the runtime code holds neither isValidSignature selector. approve (line 527) sets the same allowance for msg.sender by a direct call. The is_killed flag (false at the block) is read only in _checkpoint, where it zeroes the CRV emission rate (lines 237-247); it does not gate permit, deposit or withdraw. totalSupply of gauge tokens is 0 and the gauge holds none of its LP token at the block, so the signed path is live but has nothing to approve today. The only call in the 90 days to the block is a team Safe transaction that set the gauge manager (SetGaugeManager log in tx 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11). The contract is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, whose hash matches the dossier's.
- Ruled out: a dormant path from the killed flag: is_killed is false and only zeroes CRV emissions (lines 237-247), not permit.
- Ruled out: a rated issue: nothing else here recovers a signature, the precompile call forwards Vyper's default gas, and no replay of this code is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
