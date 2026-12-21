---
id: contract-5a750419-signed-shortcut-lost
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
  address: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  code: decompiled
  code_url: code/0x033c841a59c77ec27eaeb0ffc25c3078ba31c561e511dd10a0219e2decd74dd1.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2424
impact: liveness
action: Use the unsigned entry point for any allow-listed sender whose account moves to real code; the signed one
  will refuse it.
evidence_level: bytecode
checks:
- id: signed-call
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 63dc9bd510146100c357
  says: selector 0xdc9bd510 dispatches to the signed entry point at 0x00c3
  for:
  - evidence-1
  - what
- id: signed-gate
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 5b6102693261061f565b42841015
  says: the signed entry checks tx.origin against the allow-list, then compares a deadline with the block time
  for:
  - what
- id: sig
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 6000610666328686868661146c565b9050326001600160a01b03821614
  says: the signed entry recovers a signature over tx.origin and the arguments and requires the recovered address
    to equal tx.origin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 5b600184828585604051
  says: the recovery routine calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: allowlist
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661061c57
  says: the allow-list check reads a boolean mapping at storage slot 2 for the address given
  for:
  - what
- id: direct
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 5b6113e43261061f565b6113ec615091565b6113f7818585610697565b6000806000611406848661080056
  says: the second entry point checks only tx.origin against the allow-list, then runs the same 0x0697 and 0x0800
    routines as the signed one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 63fde6db1d1461011057
  says: selector 0xfde6db1d dispatches to the unsigned entry point at 0x0110
  for:
  - what
- id: signed-runs
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 866040015187608001516110f156
  says: the signed entry calls routine 0x10f1
  for:
  - evidence-2
  - justification
  - what
- id: direct-runs
  bytecode: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  has: 61142e848484846110f156
  says: the unsigned entry calls the same routine 0x10f1
  for:
  - evidence-2
  - justification
  - what
- id: wl-1
  storage: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: 1
  says: 0x506a1003c66d943dfee90b1173634ab62c296666 is on the allow-list
  for:
  - what
- id: wl-2
  storage: '0x5a750419a9531c0019c990edd5adb138cba633c0'
  slot: '0x8f389eb541e488fd4c2418db2db6b263448f1863855fc524d8006c1c225d9723'
  is: 1
  says: 0x1f7c67946a3e1e7f7ad2995cc0b06b3519710b88 is on the allow-list
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-5a750419, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract for allow-listed senders: the signed entry 0xdc9bd510 requires an
    ECDSA signature recovering to tx.origin (no ERC-1271 path, recovery with all gas), while the unsigned entry
    0xfde6db1d checks only the allow-list and runs the same routines. Re-rated LOW to INFORMATIONAL, PQ-19: only
    an allow-listed sender moving its account to real code loses the signed entry; the unsigned one stays. The two
    listed senders are accounts without code (nonces 221 and 1818); 0 ETH. Candidate on bytecode; whether the allow-list
    can change is open (no SSTORE found). Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and the node reads; replays, where cited, come from the study record"
  claims: "1f364c5ac7b9ffb847bc684b0844fb25f8c3b02bd5e926b6a38db514380c9f43"
related: []
---

## What happens

This unverified contract runs its main routine only for transaction senders on a stored allow-list, through two entry points. One also needs the sender's own ECDSA signature, which fails once that account has real code; an EIP-7702 delegation keeps working. The other needs no signature.

## Evidence

- The [runtime code](https://etherscan.io/address/0x5a750419a9531c0019c990edd5adb138cba633c0#code) recovers the signature with ECDSA and requires it to match the transaction's sender.
- The same [runtime code](https://etherscan.io/address/0x5a750419a9531c0019c990edd5adb138cba633c0#code) has a second entry point that checks only the allow-list before running the same routine.

## Reviewer notes

### Mechanism

Selector 0xdc9bd510 (dispatch to 0x00c3, body at 0x0258) checks that tx.origin is in the allow-list mapping at slot 2 (routine 0x061f), that a deadline argument is not past, then calls 0x0657: it hashes tx.origin with the arguments, recovers the signer through the ecrecover precompile with all remaining gas (0x146c, 64- and 65-byte signatures), and requires the result to equal tx.origin. It then runs 0x0697 and 0x0800 and can reach routine 0x10f1. Selector 0xfde6db1d (dispatch to 0x0110, body at 0x13db) checks only the same allow-list for tx.origin, runs 0x0697 and 0x0800, and calls the same 0x10f1. Under EIP-8151 an allow-listed sender whose account has real code (sending its own frame transaction, so that it is still tx.origin) fails the signature match in 0xdc9bd510 but still passes 0xfde6db1d. At the block, 0x506a1003c66d943dfee90b1173634ab62c296666 and 0x1f7c67946a3e1e7f7ad2995cc0b06b3519710b88 are allow-listed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery call passes GAS to STATICCALL (bytes 855afa at 0x1572), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for senders with code: the signed entry compares the recovered address with tx.origin and asks no account.
- Ruled out: dormancy: a transaction of block 26,338,668 (0xfbabac7879a3559c7ef48df6bffa1cb53eac70a91557bf530079b705fca6db09, from allow-listed 0x1f7c…) carries calldata for 0xfde6db1d addressed to this contract through a router at 0x20b1f501e9c0be99434ccc50af8a198b2324d08e; the unsigned entry is the one in use there.
- Ruled out: a signature someone else relies on later: the signer is the transaction's own sender and the signature is checked in the same call that uses it.

### Questions

- Who holds the allow-listed sender keys, and can the allow-list change? The disassembly shows no SSTORE, which suggests it was fixed at deployment, but the code is unverified and the setters (if any) are not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
