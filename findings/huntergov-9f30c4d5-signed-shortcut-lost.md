---
id: huntergov-9f30c4d5-signed-shortcut-lost
format: 2
title: HunterGov signed votes stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a delegate's account takes real code; the direct vote keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1'
  name: HunterGov
  code: verified
  code_url: https://etherscan.io/address/0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell delegates to vote directly instead of by signature before moving their signing account to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1'
  is: contract
  bytes: 18202
  says: the address runs its own 18,202 bytes of governor code
  for:
  - notes
- id: bysig
  source: '0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 495
  has: function castVoteBySig(
  says: the signed vote entry point
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 502
  has: address voter = ECDSA.recover(
  says: the voter is recovered with the ECDSA library
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cast
  source: '0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 462
  has: function castVote(uint256 proposalId, uint8 support) public virtual override returns (uint256) {
  says: castVote casts the caller's own vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1'
  fn: name()(string)
  is: HunterGov
  says: the governor's name at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f30c4d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HunterGov lets a delegate vote by signature: castVoteBySig (Governor.sol line 495) recovers the
    voter with ECDSA.recover (line 502) and casts that voter''s vote (line 508); castVote (line 462) casts the caller''s
    own vote with no signature. PQ-19, INFORMATIONAL (the row was LOW): a delegate whose account takes real code
    loses the signed vote, and a direct vote keeps working, so nothing is locked. The refuter agreed: a well-formed
    ballot signature got past the recovery, a direct castVote from an account with code stopped at the same proposal
    gate, and no ERC-1271 selector is in the code.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter and casts that voter's vote (Governor.sol:495-508), while castVote casts the caller's own vote (462)."
  claims: "81fd7e352fb97fdb3be14368e9b56276b0dad8324af79d6350ca033a8f595631"
related: []
---

## What happens

HunterGov lets a delegate cast a vote by an ECDSA signature or by a direct call. The signed path recovers the voter with ECDSA and casts that voter's vote. A delegate whose account takes real code loses the signed vote; a direct vote keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1#code) recovers the voter with ECDSA and casts that voter's vote.
- [castVote](https://etherscan.io/address/0x9f30c4d5df166b009a310b6ccf0f6d2b310a63c1#code) casts the caller's own vote with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol line 495) hashes the ballot and recovers the voter with ECDSA.recover (lines 500-506) before casting that voter's vote. castVote (line 462) casts the caller's own vote with no signature. The governor asks no account for a contract signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address becomes the voter and the voter account is never asked.
- Ruled out: A signature another party holds and the governor checks later: castVoteBySig recovers and spends the signature in the same call.
- Ruled out: A path closed for good: the governor has no pause that closes voting; a proposal can only be voted while it is active.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
