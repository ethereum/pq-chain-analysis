---
id: liquiditygaugev6-fe37302b-signed-shortcut-lost
format: 2
title: Gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xfe37302b416271509dfb72c04bb74fdd3c881a1e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: the only guards before the recovery are a non-zero owner and the deadline
  for:
  - what
- id: approve
  source: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: team
  source: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: lp
  call: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  fn: name()(string)
  is: Curve.fi weETH/s Gauge Deposit
  says: the gauge is the weETH/s pool's gauge
  for:
  - what
- id: supply
  call: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge deposits exist at the block
  for:
  - what
- id: lpbal
  call: '0xb9ef9c471f686e9249f5bb3af465560e4b917294'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  is: '0'
  says: the gauge holds none of its LP token, the only token it ever received
  for:
  - what
- id: gas
  bytecode: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  has: 60015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - notes
- id: killed
  call: '0xfe37302b416271509dfb72c04bb74fdd3c881a1e'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe37302b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve weETH/s LiquidityGaugeV6: permit accepts only an ECDSA signature, ERC-1271 declared but never
    called; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (the
    kill flag does not guard permit). Refuter agreed; after verification a check of the kill flag was added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573), guarded only by owner and deadline (558-559); approve (514-527) is the direct twin; no 1271 call"
  claims: "0251031079c6664331e59d38a5399c223e1a49d3bf494b37abf3b3ed9a43531b"
related: []
---

## What happens

This Curve weETH/s gauge lets a holder approve a spender by a permit checked with ECDSA only; approve does the same by a direct call. Permit is live, guarded only by a deadline and a nonce. It fails for holders whose accounts take real code; EIP-7702 delegation still works. It holds no deposits.

## Evidence

- [permit](https://etherscan.io/address/0xfe37302b416271509dfb72c04bb74fdd3c881a1e#code) approves only when ecrecover returns the owner; it never asks the owner's code (ERC-1271).

## Reviewer notes

### Mechanism

permit (lines 534-579) asserts a non-zero owner and an unexpired deadline (558-559), builds the EIP-712 digest with the owner's nonce, and requires ecrecover(digest, v, r, s) == _owner (573) before setting the allowance (575). The ERC1271 interface is declared (27-28) but never called; the isValidSignature selector is absent from the runtime code. approve (514-530) sets the caller's allowance directly. The recovery forwards all gas (PUSH1 1, GAS, STATICCALL). No kill flag or pause guards permit; is_killed is false at the block and only affects emissions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but unused, and selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (60015afa).
- Ruled out: a locked exit: approve, transfer and withdraw are direct calls by the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
