---
id: liquiditygaugev6-f431263d-signed-shortcut-lost
format: 2
title: Gauge token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf431263dd7bc0a5b49a43b2fbbc77129e7220349#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct call instead of permit once a holder's account runs real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: guard-owner
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit's first guard is on its own argument, not on state
  for:
  - what
- id: guard-deadline
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit's second guard is the caller's own deadline
  for:
  - what
- id: killed-only-checkpoint
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 237
  has: 'gauge_is_killed: bool = self.is_killed'
  says: the kill flag is read in the emissions checkpoint, not in permit
  for:
  - what
- id: approve
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: a holder can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance permit sets
  for:
  - evidence-2
  - what
- id: permit-fn
  selector: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xf431263dd7bc0a5b49a43b2fbbc77129e7220349'
  fn: totalSupply()(uint256)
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
- who: r-f431263d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token permit stops working for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ecrecover == _owner (LiquidityGaugeV6.vy:573), no 1271 selector in runtime; approve (514, 527) sets the same allowance; permit reads no kill flag"
  claims: "3e63dbdb9a3dd6f92daafbf210feb4a47fddbd0e08745e31e04bfd831870e89a"
related: []
---

## What happens

This liquidity gauge lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Approve still works. No pause gates permit, so it is live, but no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xf431263dd7bc0a5b49a43b2fbbc77129e7220349#code) accepts a signature only if ecrecover returns the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xf431263dd7bc0a5b49a43b2fbbc77129e7220349#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest of Permit(owner, spender, value, nonce, deadline), requires ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (575) and bumps nonces[_owner] (576). The recovered address is compared with the owner named in the call; nothing stored. Guards on the path: _owner nonzero (558), the caller's deadline (559), the owner's own nonce (561, 576). is_killed, set only through set_killed (752-760), is read only in _checkpoint (237) for emissions and does not gate permit. So the path is live at the block; totalSupply is 0, so no holder has gauge tokens to approve yet. approve (513-530) does the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (line 28) and a docstring claims support (line 547), but permit never calls it; neither 1626ba7e, its shifted form 0b135d3f nor legacy 20c13b0b is in the runtime.
- Ruled out: an unused blueprint: the 10,725-byte runtime at this address starts with a dispatcher, not the 0xfe71 blueprint preamble, and holds the permit selector.
- Ruled out: a pause or kill on permit: is_killed only affects CRV emissions in _checkpoint; permit reads no flag, window or cap.
- Ruled out: a rated issue: the recovery forwards all gas (Vyper ecrecover builtin) and no signature here is relied on later by another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
