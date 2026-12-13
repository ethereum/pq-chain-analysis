---
id: kernel-c64b3fc5-rotate-signer-before-migrating
format: 2
title: Kernel ledger stops settling if its reporter key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the reporter key's account takes real code, and the guardian can rotate that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc64b3fc590103eb7c4cfdaa7bcde855f6fa99680'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b#code
  proxy_of: '0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb0364a8d09c7f0eb741fe954e8af4581b617b486'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Freeze, call rotateSigner with a fresh key that has no code, and thaw, before the reporter key's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b'
  file: src/Kernel.sol
  lines:
  - 406
  - 407
  has: (signer, err,) = ECDSA.tryRecover(digest, signature); if (err != ECDSA.RecoverError.NoError || signer !=
    l.reporter) revert InvalidReporterSignature();
  says: a batch is accepted only if ECDSA recovers the stored reporter
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b'
  file: src/Kernel.sol
  lines:
  - 339
  - 351
  has: l.reporter = newReporter;
  says: rotateSigner replaces the stored reporter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-guards
  source: '0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b'
  file: src/Kernel.sol
  lines:
  - 339
  - 341
  has: function rotateSigner(address newReporter) external { _requireWarden(); _requireFrozen();
  says: only the guardian can rotate, and only while the contract is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-new
  source: '0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b'
  file: src/Kernel.sol
  lines:
  - 343
  - 346
  has: newReporter.code.length != 0
  says: the new reporter must have no code and must never have been a reporter
  for:
  - action
  - evidence-2
- id: slot-reporter
  storage: '0xc64b3fc590103eb7c4cfdaa7bcde855f6fa99680'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fd'
  is: '0x0000000000000000000004001cf60f75b3249e48fbd977df27242a3059e91f6e'
  says: the reporter is 0x1cf60f75b3249e48fbd977df27242a3059e91f6e, paused is false, settledThroughRound is 4
  for:
  - what
- id: slot-nonce
  storage: '0xc64b3fc590103eb7c4cfdaa7bcde855f6fa99680'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69ff'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the authorization nonce is 1: one batch has been settled'
  for:
  - what
- id: slot-guardian
  storage: '0xc64b3fc590103eb7c4cfdaa7bcde855f6fa99680'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fc'
  is: '0x000000000000000000000000ba6cd78136206824aa45ed23c370afe7498a8cad'
  says: the guardian is 0xba6cd78136206824aa45ed23c370afe7498a8cad
  for:
  - evidence-3
  - what
- id: reporter-eoa
  code: '0x1cf60f75b3249e48fbd977df27242a3059e91f6e'
  is: empty
  says: the reporter account has no code at the block
  for:
  - what
- id: fwd
  bytecode: '0xba6cd78136206824aa45ed23c370afe7498a8cad'
  has: 7f000000000000000000000000450f7ad2add49b9dc3f83569639091dcd10baa096001600160a01b0316330361045157
  says: the guardian reverts unless the caller is the constant principal 0x450f7ad2add49b9dc3f83569639091dcd10baa09
  for:
  - evidence-3
- id: principal
  call: '0xba6cd78136206824aa45ed23c370afe7498a8cad'
  fn: principal()(address)
  is: '0x450f7ad2add49b9dc3f83569639091dcd10baa09'
  says: the guardian's principal is the Safe 0x450f7ad2add49b9dc3f83569639091dcd10baa09
  for:
  - evidence-3
- id: safe-owners
  call: '0x450f7ad2add49b9dc3f83569639091dcd10baa09'
  fn: getOwners()(address[])
  is:
  - '0x1cf60f75b3249e48fbd977df27242a3059e91f6e'
  says: the Safe's sole owner is the reporter key
  for:
  - evidence-3
- id: safe-threshold
  call: '0x450f7ad2add49b9dc3f83569639091dcd10baa09'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner signature suffices for the Safe
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c64b3fc5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kernel proxy: settles a batch only when ECDSA recovers its stored reporter key (Kernel.sol 406-407),
    no ERC-1271 path; live (one batch settled). The guardian, a forwarder that accepts only a Safe 1.4.1 whose sole
    owner is the reporter key, can pause and rotateSigner first. A key-rotation notice: re-rated from the study''s
    LOW to INFORMATIONAL (PQ-17). Refuter agreed. Candidate: whose open; the Safe''s own migration effect may need
    a separate card.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ba31d628cfdf3d3adbbd6ed35709324e0ffeebe71e1551fa8566afafd700c5f2"
related: []
---

## What happens

Kernel records rounds of work only when its stored reporter key signs each batch with ECDSA; it is live, not paused, and has settled one batch. If the reporter's account takes real code, batches stop settling until the guardian pauses it and installs a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The batch check](https://etherscan.io/address/0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b#code) accepts a batch only if ECDSA recovers the stored reporter, with no ERC-1271 path.
- [rotateSigner](https://etherscan.io/address/0x2de2f77ae65dcb100d7e5f1a520147d29cbaac5b#code) lets the guardian, while paused, install a new reporter that has no code and was never used.
- The [guardian](https://etherscan.io/address/0xba6cd78136206824aa45ed23c370afe7498a8cad#code) forwards calls only for a Safe whose sole owner is the reporter key.

## Reviewer notes

### Mechanism

advance (Kernel.sol 294-323) checks the batch, hashes it with EIP-712 and calls _authenticate (400-408), which uses ECDSA.tryRecover and reverts unless the recovered address equals the stored reporter. No other function settles rounds. rotateSigner (339-351) is guardian-only and needs the contract frozen (freeze/thaw at 325-337, also guardian-only); it refuses a new reporter with any code, the current one, or one used before. At the block the ledger slot keccak('squeek.core.storage.v3')+3 holds reporter 0x1cf60f75... (an account without code, nonce 24), paused false, settledThroughRound 4; +5 holds authorizationNonce 1. The guardian 0xba6cd781... is an unverified forwarder whose bytecode reverts unless CALLER equals the constant principal 0x450f7ad2..., a Safe 1.4.1 with threshold 1 and sole owner the reporter key. The proxy admin 0xb0364a8d... (a ProxyAdmin owned by 0xebbbb8b5...) can also upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a reporter with code: _authenticate (lines 405-407) only calls ECDSA.tryRecover and compares with the stored reporter.
- Ruled out: an unused implementation: this address is the initialized proxy (streamId and reporter set in its own ledger slots); the implementation 0x2de2f77a... is a separate row, removed.
- Ruled out: a break with nobody migrating: tryRecover calls the precompile with all remaining gas, no fixed gas amount; no replay of this address exists in the dossier.
- Ruled out: a direct path: no function settles rounds by msg.sender instead of a signature.
- Ruled out: the Safe that controls the guardian has the same key as its sole owner; its own migration effect belongs to a separate card, not folded here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
