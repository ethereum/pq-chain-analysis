---
id: contract-0309dbd4-rotate-signer-before-migrating
format: 2
title: Upgrade signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Upgrades need an ECDSA signature from a stored key; the owner can set another key by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e#code
  proxy_of: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  copies: 19
  family: 7e9a94b8b128fb3732c1a9844b50f56b
  upgradeable: 'yes'
  admin: '0x00e6202a8a52a3de6ce7c45f2e5e299ec71e875e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set the second upgrade key to an account that stays without real code before the owner account takes real
  code.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e'
  has: 5f808054368280378136915af4
  says: the proxy delegate-calls to the address stored in slot 0
  for:
  - proxy_of
  - what
- id: impl
  storage: '0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e'
  slot: '0x0'
  is: '0x0000000000000000000000000f7f0d309e5d11cf952730032010acad298a966c'
  says: slot 0 holds the implementation address
  for:
  - proxy_of
  - what
- id: ecrecover
  bytecode: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  has: 60015afa156116285781516001600160a01b0316928315611619576001546001600160a01b03168414158061160457
  says: the upgrade request calls the ecrecover precompile with all gas and compares the result with the slot-1
    address
  for:
  - evidence-1
  - justification
  - upgradeable
  - what
- id: second-key
  bytecode: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  has: 6003546001600160a01b0316841415
  says: the recovered signer may also equal the slot-3 address
  for:
  - evidence-1
  - what
- id: nonce-code
  bytecode: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  has: 60018101808211610bee57600555
  says: an accepted request increments slot 5
  for:
  - notes
- id: nonce
  storage: '0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no upgrade request has been accepted
  for:
  - what
- id: upgrade-sel
  bytecode: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  has: 63b0cd0897
  says: the signed upgrade-request function is in the implementation
  for:
  - upgradeable
- id: setter-sel
  bytecode: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  has: 6301bddcc2
  says: the second-key setter is in the implementation
  for:
  - evidence-2
- id: setter
  bytecode: '0x0f7f0d309e5d11cf952730032010acad298a966c'
  has: 6001546001600160a01b0316330361202e57600380546001600160a01b039283166001600160a01b031982168117909255
  says: only the slot-1 address may call the setter, which writes a new slot-3 key
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: owner
  storage: '0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e'
  slot: '0x1'
  is: '0x00000001000000070000759d00e6202a8a52a3de6ce7c45f2e5e299ec71e875e'
  says: the owner key in slot 1 is 0x00e6202a8a52a3de6ce7c45f2e5e299ec71e875e
  for:
  - action
  - admin
  - what
- id: key2
  storage: '0x0309dbd4658c0fbf14e8e59fa5dd1849d2e50e5e'
  slot: '0x3'
  is: '0x00000000000000000000000000e6202a8a52a3de6ce7c45f2e5e299ec71e875e'
  says: the second key in slot 3 is the same account
  for:
  - what
- id: owner-eoa
  code: '0x00e6202a8a52a3de6ce7c45f2e5e299ec71e875e'
  is: empty
  says: the key's account has no code
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x00e6202a8a52a3de6ce7c45f2e5e299ec71e875e'
  is: 51
  says: the key's account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0309dbd4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified proxy that changes its code only through upgrade requests signed with ECDSA by its
    owner key (slot 1) or a second key (slot 3), both the same account with no code; the owner can replace the second
    key by a direct call. Kept as an INFORMATIONAL PQ-17 migration notice on bytecode evidence, a candidate; no
    signed request was ever accepted (slot 5 is 0). The refuter disassembled it and agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: every claim settled by the checks: the upgrade path recovers ECDSA against stored slots 1 and 3, both 0x00e6202a... with no code, and only slot 1 may write slot 3"
  claims: "f0cdda797097fde5aa742763b271e1643138283e96c37294057086bfdbb8b5fc"
related: []
---

## What happens

This proxy changes its code only after an upgrade request signed with ECDSA by its owner key or a second stored key. Both keys are one plain account today, and no request has been made yet. If that account takes real code its signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x0f7f0d309e5d11cf952730032010acad298a966c#code) recovers the request's signer with ECDSA and accepts only the owner or the second key.
- The [owner account](https://etherscan.io/address/0x00e6202a8a52a3de6ce7c45f2e5e299ec71e875e) holds no code and can replace the second key directly.

## Reviewer notes

### Mechanism

The 94-byte proxy delegate-calls every call with data to the address in storage slot 0 (0x0f7f0d30..., unverified). In that code, function 0xb0cd0897 (address, bytes) takes a 65-byte signature, builds an EIP-712 digest over the new implementation and the request counter in slot 5, recovers the signer with the precompile (all gas forwarded), and requires it to equal the address in the low 160 bits of slot 1 or the address in slot 3; it then increments slot 5 and records a pending upgrade with a time in mapping slot 8. Function 0x3b6520cb applies a pending upgrade once its time has passed; 0x337781ea, callable only by the slot-1 address, cancels one. Function 0x01bddcc2, callable only by the slot-1 address, writes slot 3. At the block slots 1 and 3 hold 0x00e6202a..., an account with no code and nonce 51, and slot 5 is 0. Judged from the disassembled bytecode, not from source or a decompiler.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the implementation holds no 0x1626ba7e selector and the check compares the recovered address with slots 1 and 3 only.
- Ruled out: a fixed gas amount: the precompile call forwards GAS.
- Ruled out: a direct upgrade request without a signature: no owner-only function writes the pending-upgrade mapping; the owner can only cancel and set the second key.
- Ruled out: seven functions compare CHAINID with slot 4, which holds 137, so they revert on this chain; the upgrade path does not read slot 4.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
