---
id: shinytoken-9f4303fd-signed-shortcut-lost
format: 2
title: Shiny Club voters must delegate directly before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation is lost; the holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f4303fd6f46f65cfc79ef715b40a29ced57731b'
  name: ShinyToken
  code: verified
  code_url: https://etherscan.io/address/0x9f4303fd6f46f65cfc79ef715b40a29ced57731b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed5bf548e390baead5fc34ccc67015628220b68f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Tell holders to delegate by calling delegate themselves, not delegateBySig, before their account takes real
  code.
evidence_level: source
checks:
- id: bysig
  source: '0x9f4303fd6f46f65cfc79ef715b40a29ced57731b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 112
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x9f4303fd6f46f65cfc79ef715b40a29ced57731b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 97
  has: function delegate(address delegatee) public virtual override {
  says: delegate is public and delegates for the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x9f4303fd6f46f65cfc79ef715b40a29ced57731b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library uses plain ecrecover
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f4303fd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Votes.delegateBySig (Votes.sol:103-119) recovers via plain ecrecover with no ERC-1271 path; public delegate (Votes.sol:95) does the same act directly; no pause or override."
  claims: "8b08caf19a1df93270d65401b2504d4e5f6ec1686bb45a995e1b4a9c40ad23c9"
related: []
---

## What happens

Shiny Club lets a holder set a vote delegate by an ECDSA signature or by calling delegate. A holder whose account takes real code can no longer use the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x9f4303fd6f46f65cfc79ef715b40a29ced57731b#code) recovers the signer with ECDSA and delegates for it.
- [delegate](https://etherscan.io/address/0x9f4303fd6f46f65cfc79ef715b40a29ced57731b#code) does the same for the sender without a signature.

## Reviewer notes

### Mechanism

Votes.delegateBySig (lines 103-119) recovers the signer with ECDSA.recover (OpenZeppelin 4.5.0, plain ecrecover, no ERC-1271 path) and calls _delegate(signer, delegatee). Votes.delegate (lines 95-98) calls _delegate(msgSender, delegatee) with no signature. ShinyToken does not override either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner-only or other path needed for delegation: delegate is public and unrestricted.
- Ruled out: a fixed gas amount for ecrecover: the call is inside the library with no gas argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
