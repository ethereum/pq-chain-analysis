---
id: governance-c6a3525e-signed-shortcut-lost
format: 2
title: OUSD Governance voters whose accounts take real code lose signed votes
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes stop for voters whose accounts take real code; voting by direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  name: Governance
  code: verified
  code_url: https://etherscan.io/address/0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the account itself after moving it to real code; signed votes from it stop counting.
evidence_level: source
checks:
- id: name
  call: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  fn: name()(string)
  is: OUSD Governance
  says: the governor names itself OUSD Governance
  for:
  - what
- id: bysig
  source: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  file: Governor.sol
  lines:
  - 446
  - 460
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the ballot and counts that voter's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-params
  source: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  file: Governor.sol
  lines:
  - 465
  - 492
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig also counts the vote of the recovered address
  for:
  - justification
  - what
- id: recover-zero
  source: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  file: ECDSA.sol
  lines:
  - 169
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns zero is an invalid signature, and recover reverts on it
  for:
  - justification
  - what
- id: direct
  source: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  file: Governor.sol
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote counts the vote of the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-bysig
  selector: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has castVoteBySig
  for:
  - evidence-1
- id: sel-direct
  selector: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  fn: castVote(uint256,uint8)
  says: the deployed code has castVote
  for:
  - evidence-1
- id: no-1271
  selector: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: timelock
  call: '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  fn: timelock()(address)
  is: '0xac126C98cFc7c55a9F944770cb17d7065688C577'
  says: the governor's timelock
  for:
  - what
- id: proposer
  call: '0xac126c98cfc7c55a9f944770cb17d7065688c577'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  is: true
  says: the governor holds PROPOSER_ROLE on the timelock
  for:
  - what
- id: executor
  call: '0xac126c98cfc7c55a9f944770cb17d7065688c577'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa'
  is: true
  says: the governor holds EXECUTOR_ROLE on the timelock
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
- who: r-c6a3525e, the row's refuter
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
  claims: "4d2fd0f4a4aad8e0da80d81299dd81974538db53909eb51a47498d637e88c16c"
related: []
---

## What happens

This OUSD Governance contract counts a vote cast by direct call or signed with ECDSA, the voter being whoever signed. A signed vote from an account that takes real code is refused; an EIP-7702 delegation keeps working. It still holds the proposer and executor roles on its timelock.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xc6a3525e2fd8f4844a6fdfe4552a583ce5ac7efa#code) takes the voter from an ECDSA recovery; castVote takes the caller.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 446-460) and castVoteWithReasonAndParamsBySig (lines 465-492) recover the voter with ECDSA.recover over an EIP-712 ballot and pass it to _castVote, which requires the proposal to be Active, reads the voter's past votes from the token (veOGV) and counts them. ECDSA.recover (ECDSA.sol lines 146-188) reverts when ecrecover returns zero, which is what EIP-8151 returns for a signer whose account has real code; an EIP-7702 delegation still recovers. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 413-441) count the vote of msg.sender with no signature, so the act stays open by a direct call. No ERC-1271 path exists. Settings at the block: voting delay 1 block, voting period 32,727 blocks, proposal threshold 5,000,000 veOGV, quorum 4%. The governor is not a proxy and has no upgrade function; its parameters change only through its own proposals (onlyGovernance).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the signed vote functions call only ECDSA.recover (lines 453 and 474) and the runtime code has no isValidSignature selector.
- Ruled out: a closed path: the governor still holds PROPOSER_ROLE and EXECUTOR_ROLE on timelock 0xac126c98cfc7c55a9f944770cb17d7065688c577 and the token still has supply, so proposals and votes can still happen; whether one is active at the block was not read (needs logs).
- Ruled out: a rated issue: nothing here checks a signature someone else already acted on, and the recovery forwards all gas through Solidity's ecrecover; no replay was listed for this address.
- Ruled out: value: the address holds $0 in ETH and priced tokens at the block; no claim is made that it holds nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
