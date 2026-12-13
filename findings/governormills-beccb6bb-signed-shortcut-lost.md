---
id: governormills-beccb6bb-signed-shortcut-lost
format: 2
title: Governor voters must vote directly once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A voter whose account takes real code loses vote by signature; castVote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  name: GovernorMills
  code: verified
  code_url: https://etherscan.io/address/0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6#code
  copies: 2
  family: d91ae8f1a4d65ee68e7a2d105d8c1ab8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Tell token holders to vote with castVote from their own account after moving it to real code.
evidence_level: source
checks:
- id: sig
  source: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  file: contracts/token/GovernorMills.sol
  line: 385
  has: address signatory = ecrecover(digest, v, r, s);
  says: the voter is whoever ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  file: contracts/token/GovernorMills.sol
  line: 378
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote votes as the caller, with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-beccb6bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter with ecrecover (GovernorMills.sol:385) and castVote votes as msg.sender (:378); no ERC-1271 path, so PQ-19 fits."
  claims: "971eef0466f3c68b95c64ceee61dd770ec93260494a31902796e2fe611804c8e"
related: []
---

## What happens

Inverse Governor Mills lets a token holder vote either by sending castVote or by handing a signature to anyone, who sends castVoteBySig. An account that takes real code stops counting by signature. castVote still works, and an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6#code) recovers the signer with ecrecover and votes as that address.

## Reviewer notes

### Mechanism

castVoteBySig (lines 381-388) builds the EIP-712 digest and calls ecrecover; the recovered address votes through _castVote. castVote (lines 377-379) calls _castVote with msg.sender, so the same vote is possible directly. Under EIP-8151 ecrecover returns nothing for a signer with real code and the call reverts on the zero address check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signer with code asked through ERC-1271: castVoteBySig has none (lines 381-388).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
