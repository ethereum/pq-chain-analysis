---
id: contract-ba412d8b-rotate-signer-before-migrating
format: 2
title: Swap contract rejects fee-signed swaps if its fee signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the fee signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  code: bytecode
  code_url: https://etherscan.io/address/0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687#code
  copies: 2
  family: 9e1a9c30be9b176309353ac4957e8590
  upgradeable: config-only
  admin: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33023
impact: liveness
action: Set a new fee signer with function 0xfffac7ed before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: feecond
  bytecode: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  has: 5b6080810161ffff81511615801590612b84575b8015612b73575b15612b6d57
  says: the signature is checked only when one of the order's fee fields is non-zero
  for:
  - what
- id: readsigner
  bytecode: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  has: 6001600160a01b036002541692831561017e57
  says: the swap path loads the fee signer from storage slot 2 and reverts if it is unset
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  has: 5b16908115918215612b2a575b5050612b0257600190565b7f7f023c72000000000000000000000000000000000000000000000000000000005f5260045ffd5b141590
  says: a recovered address that is zero or differs from the stored signer reverts with 0x7f023c72
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash is wrapped in the eth_sign prefix before recovery
  for:
  - evidence-1
- id: setter
  bytecode: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  has: 5b6001600160a01b035f541633036101a6576001600160a01b0316801561017e577fffffffffffffffffffffffff000000000000000000000000000000000000000060025416176002555f80f3
  says: the setter requires the caller to be the owner in slot 0, rejects zero and writes the new signer to slot
    2
  for:
  - action
  - admin
  - evidence-3
  - justification
  - upgradeable
  - what
- id: sel
  bytecode: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  has: 63fffac7ed0361000e573461
  says: the dispatcher routes selector 0xfffac7ed to the setter
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: slot2
  storage: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  slot: '0x2'
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored fee signer is 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05
  for:
  - evidence-1
  - what
- id: owner
  storage: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: the owner in slot 0 is 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: tx
  tx: '0x1a01d09e0d2b1a6392c1c1640c1abbd59ff2323a93ad06da7e33a035901f8d65'
  to: '0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687'
  ok: true
  says: a real swap sent to this contract succeeded
  for:
  - evidence-2
- id: rtoday
  replay: '0x1a01d09e0d2b1a6392c1c1640c1abbd59ff2323a93ad06da7e33a035901f8d65'
  run: today
  ok: true
  says: the swap succeeds on today's rules
  for:
  - what
- id: reip
  replay: '0x1a01d09e0d2b1a6392c1c1640c1abbd59ff2323a93ad06da7e33a035901f8d65'
  run: eip8151
  ok: true
  says: the swap succeeds under EIP-8151 alone
  for:
  - evidence-2
- id: rcode
  replay: '0x1a01d09e0d2b1a6392c1c1640c1abbd59ff2323a93ad06da7e33a035901f8d65'
  run: eip8151_signer_code
  ok: false
  says: the swap reverts when the signer's account holds real code
  for:
  - evidence-2
  - what
- id: rdeleg
  replay: '0x1a01d09e0d2b1a6392c1c1640c1abbd59ff2323a93ad06da7e33a035901f8d65'
  run: eip8151_signer_delegated
  ok: true
  says: the swap succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba412d8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This unverified swap contract checks a fee-bearing
    swap''s signature against one fee signer stored in slot 2, with no ERC-1271 fallback and no fixed gas; only
    the owner (a codeless account with 192 transactions) can store a new signer with function 0xfffac7ed. The study''s
    replays pass under EIP-8151 and with a delegation, and revert only with code at the signer, so the old LOW becomes
    an INFORMATIONAL migration notice. It stays a candidate: the evidence is bytecode only and which team runs it
    is open. The refuter, who read the bytecode independently, agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All claims settled: bytecode confirms the slot-2 signer compare and owner-only setter 0xfffac7ed, storage confirms signer and owner, a real swap succeeded; PQ-17 fits."
  claims: "aad166db9ca4ee9ae8cf31c4f093c938b575a8692afa17cc6a8b1d2d0b3105b9"
related: []
---

## What happens

This unverified swap contract checks a signature from one stored fee signer on swaps that carry fee settings. If that signer's account takes real code, those swaps revert; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [code](https://etherscan.io/address/0xba412d8b36bfd7d65dff5cc0df7b3c29a7eae687#code) recovers an eth_sign signature and reverts unless it matches the stored fee signer.
- A [real swap](https://etherscan.io/tx/0x1a01d09e0d2b1a6392c1c1640c1abbd59ff2323a93ad06da7e33a035901f8d65) succeeds under the change but reverts when the signer's account holds real code.
- The [owner](https://etherscan.io/address/0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8), an account without code, can store a new signer with function 0xfffac7ed.

## Reviewer notes

### Mechanism

No verified source; read from the runtime bytecode. At 0x29cd the swap path checks three 16-bit fee fields of its order; if all are zero it returns without a signature. Otherwise it loads the signer from storage slot 2 (0x2a09; reverts 0x5a283a06 if unset), hashes caller, the fee fields, chain id and the contract address, wraps it in the eth_sign prefix (0x346f) and recovers it; at 0x2aeb a recovered address that is zero or differs from the stored signer reverts with 0x7f023c72. Function 0xfffac7ed (0x131) requires the caller to equal the low 160 bits of slot 0 (else 0x5fc483c5), rejects zero, and writes the new address into slot 2. Slot 0 holds 0x0bc6e9f2..., an account with no code and nonce 192; slot 2 holds the recovered signer 0x57ed531a..., no code, nonce 0. The family's replay of a real 0x39ecce49 swap succeeds today and under EIP-8151, reverts with code at the signer and succeeds with a delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: after the recovery the bytecode only compares the address with slot 2 and reverts (0x2aeb-0x2b29); the replay with code at the signer reverts.
- Ruled out: a break with nobody migrating: the replay succeeds under EIP-8151 alone; the recovery forwards all gas (no fixed-gas call).
- Ruled out: an unset or dead key: slot 2 holds the signer recovered in 11,464 calls of the two-week window; the owner in slot 0 is a non-zero account with 192 transactions.
- Ruled out: the family's second address is not part of this card; it is not listed in the dossier's copies.

### Questions

- Which team runs this contract and holds the fee signer key? The code is unverified and names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
