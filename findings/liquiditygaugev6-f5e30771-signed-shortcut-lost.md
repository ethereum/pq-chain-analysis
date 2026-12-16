---
id: liquiditygaugev6-f5e30771-signed-shortcut-lost
format: 2
title: Gauge token holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still grants the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf5e3077173e4c21df78d8712c41c8daea9040481#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders who move to real code to use approve instead of permit; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  file: LiquidityGaugeV6.vy
  line: 573
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit accepts the signature only if ecrecover returns the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 561
  has: 'assert block.timestamp <= _deadline  # dev: permit expired'
  says: before the recovery permit checks only a nonzero owner, the deadline and the holder's nonce; no flag or
    pause
  for:
  - what
- id: approve
  source: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: live
  code: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  is: contract
  bytes: 10725
  says: the address holds 10,725 bytes of deployed runtime code
  for:
  - what
- id: permit-sel
  selector: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - what
- id: supply
  call: '0xf5e3077173e4c21df78d8712c41c8daea9040481'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5e30771, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token holders lose permit when their
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573), no 1271 selector in code, approve (line 527) sets the same allowance directly; permit reads no flag; no other card"
  claims: "04dd516503a6cc3809819669968d1a5aaf96156056e4114649fa7d870f1c9b40"
related: []
---

## What happens

This gauge token grants allowances by ECDSA-signed permit or direct approve. Permit needs a signature that recovers to the holder and asks no wallet code, so a holder whose account takes real code loses it. Approve and EIP-7702 delegations still work. Permit is live; no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xf5e3077173e4c21df78d8712c41c8daea9040481#code) sets the allowance only if `ecrecover` returns the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xf5e3077173e4c21df78d8712c41c8daea9040481#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) requires a nonzero owner and an unexpired deadline, builds the EIP-2612 digest with the holder's nonce, and requires ecrecover(digest, v, r, s) == _owner (line 573); it then sets allowance[_owner][_spender] and bumps the nonce. No flag, pause or phase is read on this path: is_killed only zeroes the CRV rate in _checkpoint. approve (lines 513-530) sets allowance[msg.sender][_spender] directly, and increaseAllowance and decreaseAllowance adjust it; these are the direct twin of permit. The ERC1271 interface is declared (lines 27-28) but never called, despite the docstring at line 547.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ecrecover (line 573), the ERC1271 interface is never used, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a closed or dormant path: permit reads no kill flag or pause (lines 558-576); is_killed affects only CRV emissions (lines 237-243).
- Ruled out: a fixed gas amount: the study's scan records no gas constant for this code's recovery, and the dossier lists no replay failing.
- Ruled out: an unused blueprint: the code is a 10,725-byte runtime that opens with a normal dispatcher, not the 0xfe71 blueprint preamble, and contains the permit selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
