---
id: contract-aa2f7d29-7702-own-key-only
format: 2
title: EIP-7702 account logic accepts only its own key; do not move it to real code
status: confirmed
severity: INFORMATIONAL
justification: Its signed operations work only while the account stays a delegation; with real code they would stop.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa2f7d295aff7d01343fd6a9a6e84fb948f23546'
  code: bytecode
  code_url: https://etherscan.io/address/0xaa2f7d295aff7d01343fd6a9a6e84fb948f23546#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the account as an EIP-7702 delegation, or move to logic with another key, before giving it real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaa2f7d295aff7d01343fd6a9a6e84fb948f23546'
  is: delegation
  target: '0xc28520a80bdac55ed4a6b9e49e3dd94679c08eb8'
  says: the account holds an EIP-7702 delegation to this logic
  for:
  - action
  - justification
  - what
- id: ec1
  bytecode: '0xc28520a80bdac55ed4a6b9e49e3dd94679c08eb8'
  has: 8201520152565b838052039060015afa15610ee657600051306001600160a01b0390911603612daa57
  says: 'first ecrecover call: recovered address compared with ADDRESS, mismatch reverts'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec2
  bytecode: '0xc28520a80bdac55ed4a6b9e49e3dd94679c08eb8'
  has: 2d2d614160565b838052039060015afa15610ee657600051306001600160a01b0390911603612daa57
  says: 'second ecrecover call: same comparison with ADDRESS'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc28520a80bdac55ed4a6b9e49e3dd94679c08eb8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aa2f7d29, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account logic accepts only its own key; do not move it to real code. This account is an
    EIP-7702 delegation to logic that recovers a signature in two places. It accepts the signature only when the
    recovered address is the account itself, and has no ERC-1271 path. If the account took real code, those signatures
    would stop counting; a delegation keeps working. Keep the account as an EIP-7702 delegation, or move to logic
    with another key, before giving it real code. INFORMATIONAL PQ-20 (candidate), kept from the old entry. Refuter
    agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: both ecrecover sites in the delegate compare the recovered address with ADDRESS and revert on mismatch, no ERC-1271 selector, delegation read; no other finding filed."
  claims: "2510c3f9982cb01b91080c583114ea27643b34fa7a37eba2b3407352c3a41e7c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "4d20031810b99da270629a2192f3b1d497f25208f1ad5d7455b52c2f9657a601"
related: []
---

## What happens

This account is an EIP-7702 delegation to logic that recovers a signature in two places. It accepts the signature only when the recovered address is the account itself, and has no ERC-1271 path. If the account took real code, those signatures would stop counting; a delegation keeps working.

## Evidence

- [The delegate's bytecode](https://etherscan.io/address/0xc28520a80bdac55ed4a6b9e49e3dd94679c08eb8#code) compares each recovered address with its own address.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0xc285...8eb8, unverified. In that code, two ecrecover staticcalls (precompile 1) are each followed by: load the recovered address, compare with ADDRESS, and revert unless equal (error 0x8baa579f). No stored key and no isValidSignature selector. Read from bytecode; the decompiler could not show the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: ERC-1271 path: selector 0x1626ba7e is absent from the delegate.
- Ruled out: a call that bypasses the signature was not ruled out: the decompiled entry points also check msg.sender against an argument; not read in full.
- Ruled out: the account's one call in 90 days was a plain transfer with no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
