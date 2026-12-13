---
id: contract-0ffddb08-signed-shortcut-lost
format: 2
title: Signed entry point refuses allow-listed senders whose accounts have real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed entry point is lost for a migrated sender; an unsigned one runs the same routine.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ffddb08620db192c1a00c55138790695d9a14e9#code
  copies: 2
  family: 5ee1a8b0ff4e8d4829c2690f2f95424f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 47
impact: liveness
action: Use the unsigned entry point for any allow-listed sender whose account moves to real code; the signed one
  will refuse it.
evidence_level: bytecode
checks:
- id: signed-call
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 63dc9bd510146100c357
  says: selector 0xdc9bd510 dispatches to the signed entry point at 0x00c3
  for:
  - evidence-1
  - what
- id: signed-gate
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 5b6102693261061f565b42841015
  says: the signed entry checks tx.origin against the allow-list, then compares a deadline with the block time
  for:
  - what
- id: sig
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 60006106663286868686611457565b9050326001600160a01b03821614
  says: the signed entry recovers a signature over tx.origin and the arguments and requires the recovered address
    to equal tx.origin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 5b600184828585604051
  says: the recovery routine calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: allowlist
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661061c57
  says: the allow-list check reads a boolean mapping at storage slot 2 for the address given
  for:
  - what
- id: direct-call
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 63fde6db1d1461011057
  says: selector 0xfde6db1d dispatches to the unsigned entry point at 0x0110
  for:
  - what
- id: direct
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 5b6113cf3261061f565b6113d7615152565b6113e2818585610697565b60008060006113f1848661080056
  says: the second entry point checks only tx.origin against the allow-list, then runs the same 0x0697 and 0x0800
    routines as the signed one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-runs
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 8560200151866040015187608001516110f156
  says: the signed entry calls routine 0x10f1
  for:
  - evidence-2
  - justification
  - what
- id: direct-runs
  bytecode: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  has: 611419848484846110f156
  says: the unsigned entry calls the same routine 0x10f1
  for:
  - evidence-2
  - justification
  - what
- id: wl-1
  storage: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: 1
  says: 0x506a1003c66d943dfee90b1173634ab62c296666 is on the allow-list
  for:
  - what
- id: wl-2
  storage: '0x0ffddb08620db192c1a00c55138790695d9a14e9'
  slot: '0x8f389eb541e488fd4c2418db2db6b263448f1863855fc524d8006c1c225d9723'
  is: 1
  says: 0x1f7c67946a3e1e7f7ad2995cc0b06b3519710b88 is on the allow-list
  for:
  - what
- id: wl-1-live
  nonce: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: 221
  says: the first allow-listed sender has sent transactions
  for:
  - what
- id: wl-2-live
  nonce: '0x1f7c67946a3e1e7f7ad2995cc0b06b3519710b88'
  is: 1818
  says: the second allow-listed sender has sent transactions
  for:
  - what
- id: wl-1-eoa
  code: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: empty
  says: the first allow-listed sender has no code
  for:
  - what
- id: wl-2-eoa
  code: '0x1f7c67946a3e1e7f7ad2995cc0b06b3519710b88'
  is: empty
  says: the second allow-listed sender has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ffddb08, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: the signed entry 0xdc9bd510 recovers the sender with ECDSA, no
    ERC-1271 path; the unsigned entry 0xfde6db1d runs the same routine for allow-listed senders. Not the zkLink
    code the old row named. LOW to INFORMATIONAL, candidate; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed entry recovers tx.origin by ECDSA with no 1271; unsigned entry runs the same routine; live: both allow-listed senders are code-less active keys"
  claims: "0178f3d01cbf629d32f4f5ef7f98fd7a9cc817bf844cc945cceeacab9eb58834"
related: []
---

## What happens

This unverified contract runs its main routine only for transaction senders on a stored allow-list, through two entry points. One also needs the sender's own ECDSA signature, which fails once that account has real code; an EIP-7702 delegation keeps working. The other needs no signature.

## Evidence

- The [runtime code](https://etherscan.io/address/0x0ffddb08620db192c1a00c55138790695d9a14e9#code) recovers the signature with ECDSA and requires it to match the transaction's sender.
- The same [runtime code](https://etherscan.io/address/0x0ffddb08620db192c1a00c55138790695d9a14e9#code) has a second entry point that checks only the allow-list before running the same routine.

## Reviewer notes

### Mechanism

Selector 0xdc9bd510 (dispatch to 0x00c3, body at 0x0258) checks that tx.origin is in the allow-list mapping at slot 2 (routine 0x061f) and that a deadline argument is not past, then calls 0x0657: it hashes tx.origin with the arguments, recovers the signer through the ecrecover precompile with all remaining gas (routine 0x1457, 64- and 65-byte signatures) and requires the result to equal tx.origin. It then runs 0x0697 and 0x0800 and can reach routine 0x10f1. Selector 0xfde6db1d (dispatch to 0x0110, body at 0x13c6) checks only the same allow-list for tx.origin, runs 0x0697 and 0x0800, and calls the same 0x10f1. Under EIP-8151 an allow-listed sender whose account has real code (sending its own frame transaction, so that it is still tx.origin) fails the signature match in 0xdc9bd510 but still passes 0xfde6db1d. At the block, 0x506a1003c66d943dfee90b1173634ab62c296666 (also slot 0, nonce 221) and 0x1f7c67946a3e1e7f7ad2995cc0b06b3519710b88 (nonce 1818) are allow-listed, both without code, so the path is open, not dormant. Slot 1 holds 0xd7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6, which is not allow-listed. The code matches the selectors, allow-list and allow-listed senders of 0x5a750419a9531c0019c990edd5adb138cba633c0 (filed separately), not the zkLink code an earlier note named.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call passes GAS to STATICCALL (bytes 855afa), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for senders with code: the signed entry compares the recovered address with tx.origin and asks no account.
- Ruled out: a signature someone else relies on later: the signer is the transaction's own sender and the signature is checked in the same call that uses it.
- Ruled out: a setter that could change the allow-list: the disassembled runtime code has no SSTORE, DELEGATECALL, CALLCODE or SELFDESTRUCT, so the allow-list read at the block is the one that stays.
- Ruled out: the zkLink ChangePubKey code the earlier note named: the runtime code has only five selectors (0x4d33678a, 0x91dd7346 unlockCallback, 0xdc9bd510, 0xf3fef3a3 withdraw, 0xfde6db1d) and none of zkLink's.
- Ruled out: the other copy of this code family: the dossier lists none by address, so it was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
