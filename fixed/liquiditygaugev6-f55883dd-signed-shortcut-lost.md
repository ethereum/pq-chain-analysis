---
id: liquiditygaugev6-f55883dd-signed-shortcut-lost
format: 2
title: Gauge deposit holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf55883dd469847c8f2be3f9270ccbf94ed2c6750#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: ecrecover
  source: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ECDSA recovery returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 561
  has: assert block.timestamp <= _deadline
  says: 'before the recovery permit checks only a non-zero owner, the deadline and reads the owner''s nonce: no
    stored flag or pause'
  for:
  - what
- id: approve
  source: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: iface-1271
  source: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  file: LiquidityGaugeV6.vy
  lines:
  - 27
  - 28
  has: 'def isValidSignature(_hash: bytes32, _signature: Bytes[65]) -> bytes32: view'
  says: an ERC-1271 interface is declared; the runtime checks show it is never called
  for:
  - notes
- id: code
  code: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  is: contract
  bytes: 10725
  says: callable gauge runtime code (not a blueprint) is at this address
  for:
  - what
- id: no-1271
  bytecode: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  has: 1626ba7e
  absent: true
  says: the runtime does not contain the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271b
  bytecode: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  has: 60806101c060015afa
  says: the recovery is a STATICCALL to 0x01 with all remaining gas
  for:
  - notes
- id: supply
  call: '0xf55883dd469847c8f2be3f9270ccbf94ed2c6750'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge deposit tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f55883dd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge deposit holders lose permit when
    their accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner with no ERC-1271 call (LiquidityGaugeV6.vy:573, selectors absent) and approve (513-530) sets the same allowance directly; guards 558-561 only"
  claims: "9902aaedb147c3deebaac448c13809506c11379652e42896e6990fa87e4726e7"
related: []
---

## What happens

Holders of this gauge's deposit token can approve a spender directly or by an ECDSA-only permit, which is live, with no pause. No gauge tokens exist yet. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xf55883dd469847c8f2be3f9270ccbf94ed2c6750#code) accepts a signature only if ecrecover returns the owner; the code makes no ERC-1271 call.
- [approve](https://etherscan.io/address/0xf55883dd469847c8f2be3f9270ccbf94ed2c6750#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-712 digest with the owner's nonce and requires ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] and bumps the nonce. The recovered address is compared with the owner named in the call; nothing stored. Its only guards are a non-zero owner, the deadline, the nonce and the signature (lines 558-561): no pause, window or kill switch; is_killed is read only by the emission checkpoint. approve (lines 513-530) sets the same allowance by a plain call. The ecrecover call forwards all remaining gas. At the block totalSupply is 0: no gauge tokens exist yet, and the path is live for any future holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: an ERC1271 interface is declared (lines 27-28) and a comment claims support, but permit never calls it; the runtime holds neither 1626ba7e nor 0b135d3f.
- Ruled out: Fixed gas on the recovery: the precompile call is PUSH1 0x01 GAS STATICCALL, all gas forwarded.
- Ruled out: Locked funds: withdraw (lines 436-462) and transfer take no signature.
- Ruled out: A blueprint or unused copy: the code at this address is callable runtime (10,725 bytes), not a blueprint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
