---
id: governor-bd4ebdf9-signed-shortcut-lost
format: 2
title: Signed votes stop counting for Nova voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ballot is lost when a voter's account takes real code; voting by a direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  name: Governor
  code: verified
  code_url: https://etherscan.io/address/0xbd4ebdf968b18de086449d3508420239a0f0e11b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from that account; their signed ballots
  stop counting.
evidence_level: source
checks:
- id: name
  call: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  fn: name()(string)
  is: Nova Governor
  says: the contract names itself Nova Governor
  for:
  - what
- id: sig-recover
  source: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  file: Governor.sol
  line: 233
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-require
  source: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  file: Governor.sol
  line: 234
  has: require(signatory != address(0)
  says: an empty recovery reverts the signed vote
  for:
  - justification
  - what
- id: sig-castvote
  source: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  file: Governor.sol
  line: 235
  has: return _castVote(signatory, proposalId, support);
  says: the signed vote is counted for the recovered address
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  file: Governor.sol
  lines:
  - 225
  - 227
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count
  call: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  fn: proposalCount()(uint256)
  is: '3'
  says: three proposals were made
  for:
  - what
- id: state1
  call: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  fn: state(uint256)(uint8)
  args:
  - '1'
  is: '5'
  says: proposal 1 is Executed
  for:
  - what
- id: state2
  call: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  fn: state(uint256)(uint8)
  args:
  - '2'
  is: '5'
  says: proposal 2 is Executed
  for:
  - what
- id: state3
  call: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  fn: state(uint256)(uint8)
  args:
  - '3'
  is: '5'
  says: proposal 3 is Executed
  for:
  - what
- id: propose
  source: '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  file: Governor.sol
  line: 136
  has: require(nova.getPriorVotes(msg.sender, block.number - 1) >= PROPOSAL_THRESHOLD
  says: a holder with prior votes can still propose, so voting can resume
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd4ebdf968b18de086449d3508420239a0f0e11b'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bd4ebdf9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "222e9d1f194a38fd48e50291b3b714b97eadfe5dcfec25ec3c5492273caf19b8"
related: []
---

## What happens

Nova Governor lets token holders vote on proposals by a direct call or by a signed ballot that anyone can submit. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working. Three proposals were made and all were executed.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xbd4ebdf968b18de086449d3508420239a0f0e11b#code) recovers the voter with ECDSA and counts the vote for that address.
- [castVote](https://etherscan.io/address/0xbd4ebdf968b18de086449d3508420239a0f0e11b#code) counts the vote of the caller with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 229-236) hashes an EIP-712 Ballot(proposalId, support), recovers the signer with ecrecover, requires a non-zero result and calls _castVote for that address. Under EIP-8151 a signer whose account has real code recovers to nothing, so the require at line 234 reverts. castVote (lines 225-227) calls the same _castVote with msg.sender, so the voter can still vote directly. _castVote (lines 238-256) requires the proposal to be Active and the voter not to have voted, and weighs the vote by the token's getPriorVotes. propose (line 136) needs one prior vote of the token and takes no signature. proposalCount is 3 at the block and proposals 1 to 3 are in state Executed (5); a holder with votes can still propose, so the signed path is not closed for good. No ETH is held. The contract has no owner and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 229-236).
- Ruled out: a gas amount fixed in code: ecrecover is the Solidity builtin, which forwards all gas (line 233).
- Ruled out: a signature another party relies on later: a signed ballot is counted at once and only while the proposal is Active (line 239), so nothing is rechecked later.
- Ruled out: a locked asset: the contract holds 0 ETH at the block and votes are only weighted, not escrowed (line 243).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
