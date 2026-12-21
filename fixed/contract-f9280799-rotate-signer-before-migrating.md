---
id: contract-f9280799-rotate-signer-before-migrating
format: 2
title: Swap contract's parameter signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  code: decompiled
  code_url: code/0x635c6d137ddde27a21cfd07fe76baa9bdd565de6baeb0f410400e493cfaf8216.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 74106
impact: liveness
action: Replace the stored signer with the owner's setter (selector 0xfffac7ed) before moving the signing key's
  account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  has: 60015afa15
  says: the code calls the ECDSA recovery precompile at address 1 with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: compare
  bytecode: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  has: 5b16908115918215611b01575b5050611ad957600190565b7f7f023c72000000000000000000000000000000000000000000000000000000005f5260045ffd5b141590505f80611ace56
  says: a recovered address that is zero or differs from the stored signer makes the call revert with 0x7f023c72
  for:
  - evidence-2
  - justification
  - what
- id: gate
  bytecode: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  has: 73ffffffffffffffffffffffffffffffffffffffff6002541692831561011f57
  says: the signed-parameter check loads the signer from storage slot 2 and reverts if it is unset
  for:
  - what
- id: signer
  storage: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  slot: '0x2'
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored signer is 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the signer has no code at the block, so it still recovers
  for:
  - notes
- id: signer-nonce
  nonce: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: 0
  says: the signer key has never sent a transaction; it signs off chain
  for:
  - notes
- id: setter
  bytecode: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff5f541633036101475773ffffffffffffffffffffffffffffffffffffffff16801561011f577fffffffffffffffffffffffff00000000000000000000000000000000000000006002541617600255
  says: a function callable only by the address in slot 0 writes a new nonzero signer into slot 2
  for:
  - action
  - evidence-2
  - justification
- id: setter-sel
  bytecode: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  has: 63fffac7ed
  says: the signer setter's selector 0xfffac7ed is in the dispatcher
  for:
  - action
- id: owner
  storage: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: the owner is 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 and the trading flag is set
  for:
  - action
- id: owner-live
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  min: 192
  says: the owner is a live account that has sent 192 transactions
  for:
  - action
  - justification
- id: tx
  tx: '0x07409a900de5091f07018387df1bc8993ae5287138946eee5eb2598f56570622'
  to: '0xf9280799c85d376e0425f6fb38e4a674e8bedb56'
  ok: true
  says: a swap with signed parameters to this address succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9280799, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified swap code (same shape as 0x227be0f8) whose swap checks an ECDSA signature against the
    signer in slot 2 only when it carries optional signed parameters; the live owner key replaces the signer with
    0xfffac7ed. Kept as an INFORMATIONAL PQ-17 migration notice on bytecode evidence, a candidate; what the signed
    parameters do and whose funds move stay open questions. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All checks ok: code recovers via precompile 1, reverts 0x7f023c72 unless match with slot-2 signer 0x57ed531a, live owner setter 0xfffac7ed; fits PQ-17 stored-key notice."
  claims: "978e566cd17417c9fd20dce99f92dbb035c93379f8e759676ee2e85299806657"
related: []
---

## What happens

This unverified swap contract accepts optional signed parameters with a swap; when any is set, it recovers the signature with ECDSA and reverts unless it matches the one signer it stores. If that key's account takes real code, such swaps revert; an EIP-7702 delegation keeps working.

## Evidence

- [A swap of 2026-10-17](https://etherscan.io/tx/0x07409a900de5091f07018387df1bc8993ae5287138946eee5eb2598f56570622) carried signed parameters from the stored signer and succeeded.
- The [contract's code](https://etherscan.io/address/0xf9280799c85d376e0425f6fb38e4a674e8bedb56#code) reads the signer from storage, recovers with ECDSA and lets the owner replace the signer.

## Reviewer notes

### Mechanism

Selector 0x39ecce49 (the swap) requires the trading flag (bit 160 of slot 0, set at the block) and then calls an internal check at 0x197d on a parameter struct. If its uint16 fields at offsets 0x80, 0xa0 and 0xe0 are all zero it returns 0 without any signature. Otherwise it needs a nonzero address field and fee field, loads the signer from slot 2 (0x19c6), reverts if it is zero, recovers the signature through the precompile at 0x2fcd with all remaining gas, and reverts with 0x7f023c72 when the recovered address is zero or differs from the signer (0x1ac2-0x1b0b). Selector 0xfffac7ed (0xb8-0x11b) lets the address in slot 0 (the owner) write a new nonzero signer into slot 2. The owner 0x0bc6e9f2… is an EOA with nonce 192; the signer 0x57ed531a… is an EOA with nonce 0 that has never sent a transaction, so it is a signing key used off chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code, and the comparison at 0x1ac2 has no code-size branch.
- Ruled out: a fixed gas amount for the recovery: the precompile call at 0x2fcd passes GAS, so EIP-8151's higher price alone breaks nothing.
- Ruled out: a dormant path: the trading flag in slot 0 is set at the block, and the traced swap of block 26,051,032 recovered the stored signer and succeeded.
- Ruled out: a proxy: no delegate-call is in the code; it runs at this address alone (one address in its family).

### Questions

- What the signed parameters do in the swap (they look like fee settings with a recipient) is not established from the bytecode; the card says only that they are optional and signed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
