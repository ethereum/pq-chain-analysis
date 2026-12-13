---
id: squeekcore-a24df75c-rotate-signer-before-migrating
format: 2
title: Squeekchain settlement stops if its reporter key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the reporter moves to real code, and the guardian can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa24df75cff263899562cda7bf6173d39511fd542'
  name: SqueekCore
  project: squeekchain
  code: verified
  code_url: https://etherscan.io/address/0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6#code
  proxy_of: '0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3905f0ccdcc92aacda265813768412608ab3a170'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the reporter with setReporter, with the core paused, before moving the reporter's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6'
  file: src/SqueekCore.sol
  lines:
  - 204
  - 205
  has: if (err != ECDSA.RecoverError.NoError || signer != s.reporter) revert InvalidReporterSignature();
  says: submitRounds recovers the signer with ECDSA and reverts unless it is the stored reporter
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6'
  file: src/SqueekCore.sol
  lines:
  - 283
  - 290
  has: function setReporter(address newReporter) external onlyGuardian whenPaused {
  says: the guardian replaces the reporter while the core is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot-reporter
  storage: '0xa24df75cff263899562cda7bf6173d39511fd542'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fd'
  is: '0x000000000000000000000100c5648688fbb20588d2383bea8a6186603fc6addf'
  says: the stored reporter is 0xc564…addf, the core is not paused and has settled through round 1
  for:
  - what
- id: reporter-eoa
  code: '0xc5648688fbb20588d2383bea8a6186603fc6addf'
  is: empty
  says: the reporter account has no code at the block
  for:
  - what
- id: slot-guardian
  storage: '0xa24df75cff263899562cda7bf6173d39511fd542'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fc'
  is: '0x0000000000000000000000008734c5dd3d21947531bb2b2136fd97ffe009d960'
  says: the guardian is 0x8734…d960
  for:
  - evidence-2
  - justification
  - what
- id: guardian-safe
  call: '0x8734c5dd3d21947531bb2b2136fd97ffe009d960'
  fn: safe()(address)
  is: '0xefa6379f94d52e621f979d0df886dfa06004dcc9'
  says: the guardian forwarder names the Safe it acts for
  for:
  - action
- id: guardian-gate
  bytecode: '0x8734c5dd3d21947531bb2b2136fd97ffe009d960'
  has: 7f000000000000000000000000efa6379f94d52e621f979d0df886dfa06004dcc96001600160a01b03163303
  says: the guardian's execute compares the caller with the Safe address
  for:
  - action
- id: safe-owners
  call: '0xefa6379f94d52e621f979d0df886dfa06004dcc9'
  fn: getOwners()(address[])
  is:
  - '0xc5648688fbb20588d2383bea8a6186603fc6addf'
  says: the guardian's Safe has the reporter key as its only owner
  for:
  - action
- id: team
  source: '0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6'
  file: src/SqueekCore.sol
  line: 29
  has: string public constant web = "https://squeekchain.com/";
  says: the verified source names Squeekchain as its project
  for:
  - project
- id: core-state
  call: '0xa24df75cff263899562cda7bf6173d39511fd542'
  data: '0xc19d93fb'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a7b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'state(): settledThroughRound 1, cumulative work and block units 0, authorizationNonce 1, not paused'
  for:
  - what
- id: core-genesis
  call: '0xa24df75cff263899562cda7bf6173d39511fd542'
  data: '0x6c70bee9'
  is: '0x28b6727c2bb9bc28f618d467ec8d099e7c5c96445e457e26c0244b7650e268af000000000000000000000000000000000000000000000000000000006ad829fb0000000000000000000000000000000000000000000000000000000000000258000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008734c5dd3d21947531bb2b2136fd97ffe009d960000000000000000000000000c5648688fbb20588d2383bea8a6186603fc6addf0000000000000000000000000000000000000000000000000000000000002a7b0000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000003b9aca00'
  says: 'configuration(): genesisTimestamp 1792551419 (2026-10-21 02:56:59 UTC), rounds of 600 seconds, guardian
    0x8734…d960, reporter 0xc564…addf'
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
- who: r-a24df75c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/activity: the card must state the dormancy: the core has settled only through round 1
    (nonce 1, no work ever recorded) while about 4,030 rounds have elapsed since genesis on 2026-10-21; a live guardian
    and reporter could restart it (the card was edited after this answer)'
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SqueekCore proxy: accepts settlement batches only when its stored reporter key signs them with
    ECDSA, no ERC-1271 path; the guardian (forwarder for a 1-of-1 Safe owned by the reporter key) can replace the
    key while paused. Key-rotation notice: INFORMATIONAL (PQ-17). Refuter''s objection (idle core not stated) resolved:
    the card now says it has settled only round 1 since its 2026-10-21 genesis, backed by state() and configuration()
    checks. Candidate: whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "05f885922635ed2fe5dd35f664dfff7efc976daaaffad24ca5dd675853708f7c"
related: []
---

## What happens

SqueekCore records wheel rounds only from batches its reporter key signs with ECDSA. It is idle: since genesis on 21 October 2026 it has settled only round 1 and recorded no work. If the reporter takes real code, settlement stops until the guardian sets a new key; EIP-7702 delegation still works.

## Evidence

- [submitRounds](https://etherscan.io/address/0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6#code) recovers the signer with ECDSA and reverts unless it is the stored reporter.
- [setReporter](https://etherscan.io/address/0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6#code) lets the guardian replace the reporter while the core is paused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running SqueekCore version 3. submitRounds (lines 172-253) checks the batch, builds the EIP-712 settlement digest, calls ECDSA.tryRecover and reverts with InvalidReporterSignature unless the recovered address is the stored reporter (lines 203-205); there is no other path that records rounds. The reporter at the block is 0xc5648688fbb20588d2383bea8a6186603fc6addf, an account without code (nonce 23). setReporter (lines 283-293) is guardian-only and needs the core paused (pause/unpause, lines 271-280); it refuses a new reporter with code and any address used before. The guardian 0x8734c5dd3d21947531bb2b2136fd97ffe009d960 is an unverified forwarder whose execute and executeBatch require the caller to be the immutable safe() 0xefa6379f94d52e621f979d0df886dfa06004dcc9, a Safe 1.4.1 whose only owner (threshold 1) is the reporter key itself. At the block (2026-11-18) the core is not paused but idle: about 4,030 ten-minute rounds have passed since genesis, yet it has settled only through round 1 (nonce 1, no work); the live reporter and guardian could restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the reporter: submitRounds uses only ECDSA.tryRecover (line 204).
- Ruled out: an unset or contract reporter: the reporter slot holds 0xc5648688fbb20588d2383bea8a6186603fc6addf, which has no code at the block.
- Ruled out: an unused implementation: this address is the initialized proxy (streamId, guardian and reporter set in its own storage); the implementation 0x52e2cd1b7f289977b9f41ad2afe7265f9354a0f6 is the separate row already removed.
- Ruled out: a dead guardian: the guardian has code and forwards only for its Safe, whose sole owner is the live reporter key (nonce 23).
- Ruled out: a rated issue: no fixed gas amount and no signature another party holds; the reporter's batches are relayed fresh, so a migrating reporter only stops its own settlement.

### Questions

- Whose money or service relies on these settlement records (the source mentions an economy graph that reads them)? No read here shows a dependent contract, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
