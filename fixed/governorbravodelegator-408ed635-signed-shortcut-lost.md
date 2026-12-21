---
id: governorbravodelegator-408ed635-signed-shortcut-lost
format: 2
title: Uniswap delegates with real code lose the signed vote, keep castVote
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: the direct vote stays open to every delegate.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x408ed6354d4973f66138c91495f2f2fcbd8724c3'
  name: GovernorBravoDelegator
  code: verified
  code_url: https://etherscan.io/address/0x408ed6354d4973f66138c91495f2f2fcbd8724c3#code
  copies: 1
  admin: '0x1a9c8182c09f50c8318d769245bea52c32be35bc'
value:
  usd: 13
  basis: held
activity: {}
impact: liveness
action: Have delegates who move their accounts to real code vote by calling castVote directly.
evidence_level: bytecode
checks:
- id: impl
  call: '0x408ed6354d4973f66138c91495f2f2fcbd8724c3'
  fn: implementation()(address)
  is: '0x53a328f4086d7c0f1fa19e594c9b842125263026'
  says: the delegator's implementation
  for:
  - justification
  - what
- id: bysig
  selector: '0x53a328f4086d7c0f1fa19e594c9b842125263026'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the signed vote exists
  for:
  - evidence-1
  - what
- id: direct
  selector: '0x53a328f4086d7c0f1fa19e594c9b842125263026'
  fn: castVote(uint256,uint8)
  says: the direct vote exists
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x53a328f4086d7c0f1fa19e594c9b842125263026'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call in the implementation
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-408ed635, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Uniswap delegates with real code lose the signed vote, keep castVote. Uniswap''s governor lets a
    delegate vote with an ECDSA signature anyone relays (castVoteBySig) or by calling castVote. A delegate whose
    account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both. Have
    delegates who move their accounts to real code vote by calling castVote directly. INFORMATIONAL PQ-19 (candidate),
    kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Uniswap's governor lets a delegate vote with an ECDSA signature anyone relays (castVoteBySig) or by calling castVote. A delegate whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both.

## Evidence

- The [implementation](https://etherscan.io/address/0x53a328f4086d7c0f1fa19e594c9b842125263026#code) has castVoteBySig and castVote, and no ERC-1271 selector.

## Reviewer notes

### Mechanism

The delegator forwards calls to its implementation 0x53a3...3026. That code has castVoteBySig, which recovers the voter from an EIP-712 ballot signature, and castVote, which counts msg.sender's vote. Neither ERC-1271 selector appears in its code, so a voter with code is not asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
