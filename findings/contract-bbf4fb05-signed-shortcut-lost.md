---
id: contract-bbf4fb05-signed-shortcut-lost
format: 2
title: Role managers whose accounts take real code lose the signed role update
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed path is lost: a manager with real code still changes roles by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  code: bytecode
  code_url: https://etherscan.io/address/0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2346
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call updateRole directly from any access manager whose account takes real code, and leave off the feature
  that disables it.
evidence_level: bytecode
checks:
- id: signed-fn
  bytecode: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  has: 63e5b64167
  says: the dispatcher routes selector 0xe5b64167, the signed role-update function
  for:
  - what
- id: ecdsa-role
  bytecode: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  has: 5b905061203d81600160ff1b610e6b56
  says: the address recovered from each signature is tested for bit 255 (the access-manager role) in userRoles
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed-message prefix, recovered through the ecrecover precompile
  for:
  - evidence-1
- id: two-signers
  bytecode: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  has: 5b5060ff81166002146120f557600080fd
  says: the signed function reverts unless exactly two managers were counted
  for:
  - evidence-1
  - what
- id: caller-counts
  bytecode: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  has: 6000611f8d600160ff1b612336565b15611fc95733
  says: a caller holding the access-manager role counts as the first signer without a signature
  for:
  - evidence-1
  - what
- id: direct-update
  bytecode: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  has: 5b6118bc600160ff1b6116ad565b156118c657600080fd5b6118d3600160ff1b61233656
  says: updateRole reverts if feature bit 255 is set, then requires the caller to hold the access-manager role,
    and nothing else
  for:
  - action
  - evidence-2
  - justification
  - what
- id: features
  call: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  fn: features()(uint256)
  is: '7'
  says: feature bit 255 is off at the block, so updateRole by direct call is open
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager-role
  call: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  fn: ROLE_ACCESS_MANAGER()(uint256)
  is: '57896044618658097711785492504343953926634992332820282019728792003956564819968'
  says: the access-manager role is bit 255, the bit both paths require
  for:
  - evidence-2
  - justification
  - what
- id: update-sel
  selector: '0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3'
  fn: updateRole(address,uint256)
  says: the code has updateRole(address,uint256), whose body is the direct-update guard
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost: a direct updateRole path exists beside the signed one. Refuter unsure
    only on who holds the access-manager role, which needs a log scan; the card stays a candidate with that question
    open.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode shows the two-manager ECDSA path and an updateRole guarded only by feature bit 255 and the manager role; features() is 7, so the direct call is open"
  claims: "df415f4557b1463cfc6ef0d7624e7704facdb50321b4462f26c64f0ff5e87632"
related: []
---

## What happens

This contract lets two access managers change any account's roles by signing with ECDSA, or one manager do it by a direct call. A manager whose account takes real code no longer counts as a signer but can still call directly; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3#code) recovers each signature, accepts only access managers and needs two distinct ones, the caller counting as one.
- [updateRole](https://etherscan.io/address/0xbbf4fb0565d7b9ad58819c9f83785785c71f00c3#code) lets one access manager change roles directly while the feature that disables it is off, as it is today.

## Reviewer notes

### Mechanism

Unverified bytecode, read from a disassembly. Function 0xe5b64167(address operator, uint256 role, uint256 expiresOn, uint8[] v, uint256[] r, uint256[] s) at 0x1f42: if the caller holds bit 255 (ROLE_ACCESS_MANAGER) it is the first signer (0x1f7f-0x1fc6). For each signature, 0x290d recovers over the Ethereum-signed-message hash of keccak(operator, role, expiresOn, nonces[operator], this) (0x137a, which requires expiresOn > now); if that address lacks bit 255 in userRoles, 0x29f2 recovers over the raw hash. An address with bit 255 is added; the loop stops at two. It then requires exactly two (0x20e4), all distinct, increments nonces[operator] and applies the role change (0x2659, the same routine updateRole uses). updateRole(address,uint256) (selector 0xae5b102e, body 0x18af) reverts if feature bit 255 is set in userRoles[0] (features(), 7 at the block), then requires the caller to hold bit 255, and applies the change with the caller alone. updateFeatures calls the same routine for address 0, so a manager can set that bit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer with code asked through ERC-1271: the only two calls to the precompile (0x29cb and 0x2a62) are reached only from the signed function, and no other check of a recovered address exists.
- Ruled out: a fixed gas amount: both recovery calls forward GAS, so nothing fails at activation with nobody migrating.
- Ruled out: a signature rechecked after another party relied on it: the signature is checked in the same call that applies the role change.
- Ruled out: a key only rotation can save (the row's old root issue): updateRole does the same act by a direct call while feature bit 255 is off (features() is 7). If a manager sets that bit, updateRole reverts and the signed path needs at least one manager signing with ECDSA beside the caller.

### Questions

- Which accounts hold ROLE_ACCESS_MANAGER (bit 255 of userRoles) at block 26,438,999, and does any of them have real code? Only the RoleUpdated logs (topic 0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f) of this address show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
