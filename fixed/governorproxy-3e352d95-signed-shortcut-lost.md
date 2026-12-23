---
id: governorproxy-3e352d95-signed-shortcut-lost
format: 2
title: Signed votes stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed vote recovers with ecrecover only; the holder's direct castVote call still votes.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e352d95b709072035e488e15863ec716ca20240'
  name: GovernorProxy
  code: verified
  code_url: https://etherscan.io/address/0x27be2e83c3d098625ddf98e687a9353f31646527#code
  proxy_of: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  copies: 1
  admin: '0x2776ff62805a8cbad2ff297ac72eeb54db35856e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote with castVote from the holder's own account instead of castVoteBySig before it moves to real code.
evidence_level: source
checks:
- id: impl
  call: '0x3e352d95b709072035e488e15863ec716ca20240'
  fn: implementation()(address)
  is: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  says: the address delegates to this implementation
  for:
  - proxy_of
- id: sighead
  source: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  file: contracts/Governor.sol
  line: 217
  has: function castVoteBySig(
  says: the signed vote function
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  file: contracts/Governor.sol
  lines:
  - 217
  - 224
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole signed vote function recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sigact
  source: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  file: contracts/Governor.sol
  line: 223
  has: _castVoteInternal(signatory, proposalId, support)
  says: the recovered address is the voter
  for:
  - evidence-1
  - what
- id: vhead
  source: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  file: contracts/Governor.sol
  line: 199
  has: function castVote(
  says: the direct vote function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vact
  source: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  file: contracts/Governor.sol
  line: 200
  has: _castVoteInternal(msg.sender, proposalId, support)
  says: the direct vote counts for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x27be2e83c3d098625ddf98e687a9353f31646527'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: count
  call: '0x3e352d95b709072035e488e15863ec716ca20240'
  fn: proposalCount()(uint256)
  is: 66
  says: the proposal count reads 66
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x3e352d95, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none: every sentence has a check; minor: card makes no state claim, so nothing there to back'
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed vote recovers with ecrecover only; the holder''s direct castVote
    call still votes.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (Governor.sol:217-224) recovers with ecrecover and votes for signatory; castVote (199-200) votes for msg.sender; no 1626ba7e; sole signed path."
  claims: "82c55ffec49923cef3e889faec72ae3cd9b989440364b3db9c0e2479a40ec74b"
related: []
---

## What happens

castVoteBySig recovers the signer with ecrecover and counts the vote for that address; the runtime code has no 1626ba7e selector. The holder's own castVote call votes for msg.sender. The proposal count reads 66.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x27be2e83c3d098625ddf98e687a9353f31646527#code) recovers with ecrecover and passes the signer to _castVoteInternal.
- [castVote](https://etherscan.io/address/0x27be2e83c3d098625ddf98e687a9353f31646527#code) passes msg.sender to _castVoteInternal.

## Reviewer notes

### Mechanism

sighead and sig show castVoteBySig recovering with ecrecover; sigact passes the recovered address to _castVoteInternal; vact passes msg.sender to the same function; noerc reads no 1626ba7e in the implementation code; impl reads the implementation the proxy delegates to.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: noerc finds no 1626ba7e sequence in the implementation's runtime code and sig shows the whole function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
