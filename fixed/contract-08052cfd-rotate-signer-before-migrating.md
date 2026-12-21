---
id: contract-08052cfd-rotate-signer-before-migrating
format: 2
title: Insurance Vault claims stop if its owner key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims break only if the owner takes real code; the owner can move ownership, and the signer, to
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08052cfd0225e8ca1796ff5ec3d1384011f9af83'
  code: bytecode
  code_url: https://etherscan.io/address/0x08052cfd0225e8ca1796ff5ec3d1384011f9af83#code
  proxy_of: '0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  copies: 8
  family: dcca37cce36ad7d6301894537f65ee97
  upgradeable: 'yes'
  admin: '0x7e8ae5c72eca86946b695dcc211863d9721a0961'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the owner account takes real code, transfer ownership to a new key so that signed claims keep working.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  has: 60015afa
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: claim-cmp
  bytecode: '0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  has: 60005490919060101c73ffffffffffffffffffffffffffffffffffffffff16
  says: claim reads slot 0 shifted by 16 bits, the owner
  for:
  - evidence-1
  - justification
  - what
- id: owner-write
  bytecode: '0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  has: 60009275ffffffffffffffffffffffffffffffffffffffff000084549360101b
  says: transferOwnership writes the new owner shifted by 16 bits into slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-sel
  bytecode: '0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  has: 63f415c5e5
  says: the claim selector is in the code
  for:
  - notes
- id: transfer-sel
  bytecode: '0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  has: 63f2fde38b
  says: the transferOwnership selector is in the code
  for:
  - notes
- id: impl-slot
  storage: '0x08052cfd0225e8ca1796ff5ec3d1384011f9af83'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a6b3c61eaa6b5098477ef252f1d4b6bf819105e3'
  says: the proxy runs the implementation
  for:
  - what
- id: owner-slot
  storage: '0x08052cfd0225e8ca1796ff5ec3d1384011f9af83'
  slot: '0x0'
  is: '0x000000000000000000007e8ae5c72eca86946b695dcc211863d9721a09610001'
  says: slot 0 holds the owner shifted by 16 bits
  for:
  - evidence-2
  - what
- id: owner
  call: '0x08052cfd0225e8ca1796ff5ec3d1384011f9af83'
  fn: owner()(address)
  is: '0x7e8ae5c72eca86946b695dcc211863d9721a0961'
  says: the owner
  for:
  - action
  - justification
- id: owner-code
  code: '0x7e8ae5c72eca86946b695dcc211863d9721a0961'
  is: empty
  says: the owner has no code
  for:
  - what
- id: name
  call: '0x08052cfd0225e8ca1796ff5ec3d1384011f9af83'
  fn: name()(string)
  is: Insurance Vault
  says: the name is Insurance Vault
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-08052cfd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Insurance Vault proxy, running unverified implementation 0xa6b3c61e. Moved to rotate-signer-before-migrating:
    the implementation calls the ecrecover precompile (bytes 60015afa), and claim (selector f415c5e5) compares the
    recovered address with slot 0 shifted right by 16 bits (bytes 60005490919060101c), the owner field. transferOwnership
    (selector f2fde38b) stores the new owner shifted left by 16 bits into slot 0, the same field, so the owner can
    replace the signer without an upgrade. The old placement as upgrade-only was a template copy, not read. Owner
    0x7e8ae5c7 has no code at block 26438999. INFORMATIONAL PQ-17 candidate, bytecode evidence. The refuter agreed
    with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The unverified implementation calls ecrecover (60015afa); claim compares the recovered address with slot 0 shifted by 16 bits, the owner field, and transferOwnership writes the new owner into that same field, so the signer can be rotated by the owner. The card stays a bytecode candidate."
  claims: "cdcfedff5efdb60b5484c4a2390d6b9f99c2e647eabc85a1f50d5da17132e65c"
related: []
---

## What happens

This Insurance Vault proxy pays a signed claim only when the signature recovers to the owner stored in slot 0. If the owner account takes real code, those claims are refused until ownership moves to a new key; transferOwnership writes that same owner field.

## Evidence

- The [implementation code](https://etherscan.io/address/0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3#code) recovers a signer with the ecrecover precompile and compares it with the owner read from slot 0, shifted by 16 bits.
- [transferOwnership](https://etherscan.io/address/0xa6b3c61eaa6b5098477ef252f1d4b6bf819105e3#code) writes the new owner into slot 0 at the same 16-bit offset, so the trusted signer changes with the owner.

## Reviewer notes

### Mechanism

The implementation 0xa6b3c61e is unverified. Its runtime code calls the ecrecover precompile by STATICCALL (bytes 60015afa). In claim(bytes[],bytes[]) (selector f415c5e5) the recovered address is compared with slot 0 shifted right by 16 bits (bytes 60005490919060101c), the owner field. transferOwnership (selector f2fde38b) loads slot 0 and stores the new owner shifted left by 16 bits (bytes 60009275...000084549360101b ... 55), the same field. The row was placed as signer-upgrade-only, but the owner can replace the signer by transferOwnership, so the root issue is rotate-signer-before-migrating. At block 26438999 the owner is 0x7e8ae5c7 and has no code, and name() is Insurance Vault. Under EIP-8151 the recovery fails once the owner account takes real code, so signed claims stop until ownership moves.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: the signer replaceable only by an upgrade: transferOwnership writes the same slot 0 field that claim compares with.
- Ruled out: the owner already having code: owner 0x7e8ae5c7 has no code at block 26438999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
