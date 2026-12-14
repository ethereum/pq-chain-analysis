---
id: liquiditygaugev6-fb2e7b73-signed-shortcut-lost
format: 2
title: Gauge token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders moving their accounts to real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ECDSA recovers the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: permit-body
  source: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 576
  has: assert block.timestamp <= _deadline
  says: 'permit''s only guards: non-zero owner, caller''s deadline, owner''s nonce and the ECDSA check; no pause
    or kill flag'
  for:
  - evidence-1
  - what
- id: approve
  source: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance when the owner calls directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-credit
  source: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit credits gauge tokens to the depositor
  for:
  - what
- id: no-1271
  bytecode: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  has: 0b135d3f
  absent: true
  says: nor the selector in its shifted form
  for:
  - evidence-1
  - what
- id: code-here
  code: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
  is: contract
  bytes: 10725
  says: the gauge's runtime code is at the address at the block
  for:
  - what
- id: supply
  call: '0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739'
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
- who: r-fb2e7b73, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token permits stop for holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:558-579) needs ecrecover == _owner with no 1271 call or flag; approve (527) sets the same allowance directly; totalSupply 0 and no 1271 selector on node"
  claims: "0a4589ff03d79ecec055dfa81106a0c72528bd198758164ae67f6bcd74d2d1c6"
related: []
---

## What happens

This gauge issues a token for deposited LP tokens; none exist yet. A holder can approve a spender directly or by a permit signed with ECDSA only, which nothing pauses: the path is live. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739#code) sets an allowance only if ecrecover returns the owner; it has no ERC-1271 call and no pause.
- [approve](https://etherscan.io/address/0xfb2e7b73e28f48cfd27a6bb0d8ea633c581cd739#code) sets the same allowance when the owner calls it directly.

## Reviewer notes

### Mechanism

permit (lines 533-579) checks a non-zero owner, the caller's deadline and the owner's nonce, builds the EIP-2612 digest over an immutable domain, and requires ecrecover(digest) == _owner (573); it then sets allowance[_owner][_spender] (575) and bumps the nonce (576). The recovered address is compared with the owner named in the call; nothing stored or replaceable. No flag, window or cap is on this path, so it is live while the code is at the address. approve (513-530) sets the same allowance for msg.sender. totalSupply is 0 at the block: no gauge tokens exist yet, so nobody holds anything a permit could approve today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared (lines 27-28) and the docstring claims support, but permit never calls it; the selector is absent from the runtime code in both forms.
- Ruled out: a lock (own-signature-only exit): approve acts by direct call.
- Ruled out: a signature others relied on later: the permit is checked and used in the same call.
- Ruled out: a blueprint: the runtime code starts with 0x5f35, not the 0xfe71 blueprint preamble.
- Ruled out: a fixed gas amount on the recovery: the scan found no constant gas; not verified in the bytecode here, so not claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
