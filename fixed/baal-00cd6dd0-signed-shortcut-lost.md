---
id: baal-00cd6dd0-signed-shortcut-lost
format: 2
title: Baal members whose accounts take real code lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: A signed vote stops working once the voter's account has real code; a direct vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00cd6dd088c236304bbf01a7fb9215bbea4bea50'
  name: Baal
  code: verified
  code_url: https://etherscan.io/address/0x5dce1044a7e2e35d6524001796cee47252f18411#code
  proxy_of: '0x5dce1044a7e2e35d6524001796cee47252f18411'
  copies: 61
  family: ff797a8b8238ece697d8b5970ae77f3b
  upgradeable: 'no'
  admin: '0xd4f7af349cf342f60a212b2bb367be7b6d7828f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with a direct submitVote call, not a signed vote, once your account has real code.
evidence_level: source
checks:
- id: sigvote
  source: '0x5dce1044a7e2e35d6524001796cee47252f18411'
  file: contracts/Baal.sol
  lines:
  - 451
  - 453
  has: require(signer == voter, "invalid signature");
  says: the signed vote recovers the signer with ECDSA and requires it to be the voter
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x5dce1044a7e2e35d6524001796cee47252f18411'
  file: contracts/Baal.sol
  lines:
  - 413
  - 415
  has: _submitVote(_msgSender(), id, approved);
  says: submitVote lets the caller vote directly with no signature
  for:
  - action
  - justification
  - what
- id: count
  call: '0x00cd6dd088c236304bbf01a7fb9215bbea4bea50'
  fn: proposalCount()(uint32)
  is: '0'
  says: no proposal has been submitted at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00cd6dd0-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: submitVoteWithSig (Baal.sol, lines 425-457) builds an EIP-712 hash, recovers the signer with
    ECDSAUpgradeable.recover and requires it to equal the voter, then calls _submitVote. submitVote (line 413) calls
    _submitVote for msg.sender with no signature. proposalCount is 0 at the block, so nothing has been voted on
    yet. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass and back each claim: submitVoteWithSig requires an ECDSA-recovered signer equal to the voter while submitVote stays open by direct call, fitting PQ-19 as an INFORMATIONAL migration notice with liveness impact."
  claims: "62e87ec4fd6d07267c6702bc90da069c404af931e792ae0de0e2d7dc346a5215"
related: []
---

## What happens

This Baal DAO lets a member vote by sending an ECDSA signature that anyone can relay, or by calling submitVote directly. Once a member's account has real code, the signed vote fails and the direct vote still works. No proposal has been submitted here yet.

## Evidence

- [submitVoteWithSig](https://etherscan.io/address/0x5dce1044a7e2e35d6524001796cee47252f18411#code) recovers the signer with ECDSA and requires it to equal the voter.

## Reviewer notes

### Mechanism

submitVoteWithSig (Baal.sol, lines 425-457) builds an EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover and requires it to equal the voter, then calls _submitVote. submitVote (line 413) calls _submitVote for msg.sender with no signature. proposalCount is 0 at the block, so nothing has been voted on yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 61 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: submitVoteWithSig recovers only with ECDSA (line 451).
- Ruled out: a fixed gas amount: the library recovers through the precompile with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
