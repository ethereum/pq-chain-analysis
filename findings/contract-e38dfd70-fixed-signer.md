---
id: contract-e38dfd70-fixed-signer
format: 2
title: Signed calls stop when the fixed signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  code: bytecode
  code_url: https://etherscan.io/address/0xe38dfd7039318a38af1bb0500121cb9719d9b91e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0464ba38067310f21dd4e8a6c5ddea6863d04072'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  has: 6000600187878787604051600081526020016040526040516126259493929190613db0565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas on a hash and a signature
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  has: 600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the code loads storage slot 2 and requires it to equal the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  slot: '0x2'
  is: '0x000000000000000000000000eaf2033cf09348cb2d8c6e24457fa9d5aa98b6b7'
  says: slot 2 holds 0xeaf2033c, the key the signature must match
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xeaf2033cf09348cb2d8c6e24457fa9d5aa98b6b7'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - justification
  - what
- id: setter-form
  bytecode: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  has: 6000806101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the code holds the form of an address write to slot 0 (the owner)
  for:
  - what
- id: nosetter
  bytecode: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  has: 600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  absent: true
  says: the code holds no address write to slot 2, the same form shifted to that slot
  for:
  - justification
  - what
- id: paused
  call: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
- id: owner
  call: '0xe38dfd7039318a38af1bb0500121cb9719d9b91e'
  fn: owner()(address)
  is: '0x0464ba38067310f21dd4e8a6c5ddea6863d04072'
  says: the owner is 0x0464ba38
  for:
  - notes
- id: "who-sends"
  tx: "0xd273d2fc470964acd530336a5b5e4dc00456b677e5972b9a713be634b20fff8a"
  to: "0xe38dfd7039318a38af1bb0500121cb9719d9b91e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Signed calls stop when the fixed signer key''s account takes real code. Its signed functions accept
    a call only when an ECDSA signature recovers to the one key stored in the contract. No function in the code
    replaces that key. If the signer''s account takes real code, those functions stop working; an EIP-7702 delegation
    keeps working. INFORMATIONAL PQ-17 (candidate), moved from the old entry. Refuter unsure, objections kept as
    the reader''s notes, none a failing part: path-closed: could not check whether the claim campaign is finished;
    card does not say the contract looks dormant since Oct 2024 (last known signed call); rechecked-later: could
    not check whether claim vouchers are issued ahead of redemption, which would make this a rated PQ-15 finding;
    action: card leaves it empty although nobody can replace the key; it could say so.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "07a5f6b611aaf2dfc3fe26ae2e586453ad15787e76ea4c36561dbe525d9e78b5"
related: []
---

## What happens

Its signed functions accept a call only when an ECDSA signature recovers to the one key stored in the contract. No function in the code replaces that key. If the signer's account takes real code, those functions stop working. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [The contract code](https://etherscan.io/address/0xe38dfd7039318a38af1bb0500121cb9719d9b91e#code) recovers the signer of a hash and requires it to equal the key stored in slot 2.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. One ECDSA tryRecover (the OpenZeppelin shape: s upper-half check, precompile 1 called with all gas, zero address rejected) feeds seven signed functions. Each loads storage slot 2 (0xeaf2033c, plain account) and reverts unless the recovered address equals it, then calls a collection contract and marks the caller in a mapping. SSTORE sites: slot 0 (owner, paused flag), slot 1 (reentrancy status), and mappings (hash slots). None writes slot 2. The old card's setter is the owner handover (transferOwnership, renounceOwnership), but the owner (0x0464ba38) is not the signer and the signer slot has no setter. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner handover as a signer setter: it writes slot 0, and the signer is slot 2 (bytecode: the slot-0 write form is present once, the slot-2 form is absent).
- Ruled out: ERC-1271 for signers with code: the code has no isValidSignature call on this path (one recovery site, no 1271 selector).
- Ruled out: fixed gas to the precompile: the call forwards all gas, so no fixed-gas finding.
- Ruled out: paused or closed: paused() is false at the block, and the owner has pauseContract and unpauseContract.
- Ruled out: a direct path without the signature: not examined for every function, so the card does not claim there is none.

### Questions

- What the signed functions release, and whether any stock is left, is not read: the collection contract is unverified and its call 0x725e7109 is unnamed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
