---
id: synthesisgovernance-6e7e409b-signed-shortcut-lost
format: 2
title: Voters lose signed ballots once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a voter moves its account to real code, and that voter can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  name: SynthesisGovernance
  code: verified
  code_url: https://etherscan.io/address/0x6e7e409b781f1c4e237ae378d45019f93a3d8177#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with a direct castVote call, not a signed ballot, from any voter account that moves to real code.
evidence_level: source
checks:
- id: bysig
  source: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  file: SynthesisGovernance.sol
  lines:
  - 1893
  - 1906
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the signed ballot and counts its vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  file: SynthesisGovernance.sol
  lines:
  - 1873
  - 1875
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token
  call: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  fn: token()(address)
  args: []
  is: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  says: the governor's voting token
  for:
  - what
- id: supply
  call: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the voting token has no supply at the block
  for:
  - what
- id: weight
  source: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  file: SynthesisGovernance.sol
  line: 2266
  has: token.getPastVotes(account, blockNumber)
  says: a vote weighs the voter's past votes in the token
  for:
  - what
- id: executor
  source: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  file: SynthesisGovernance.sol
  line: 1951
  has: return hasRole(ADMIN_ROLE,account);
  says: any ADMIN_ROLE holder may run governance-only functions
  for:
  - notes
- id: admin
  call: '0x6e7e409b781f1c4e237ae378d45019f93a3d8177'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x404af5d7fcc29e72b9886301cbce909716612bc6'
  is: true
  says: this address holds ADMIN_ROLE
  for:
  - notes
- id: admin-eoa
  code: '0x404af5d7fcc29e72b9886301cbce909716612bc6'
  is: empty
  says: the ADMIN_ROLE holder is a plain key account
  for:
  - notes
- id: admin-live
  nonce: '0x404af5d7fcc29e72b9886301cbce909716612bc6'
  min: 258
  says: the ADMIN_ROLE holder has sent transactions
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
- who: r-6e7e409b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Synthesis governance castVoteBySig takes the voter from ECDSA only; castVote and
    castVoteWithReason open; voting token supply 0 today, can return. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: synthesisgovernance-6e7e409b-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "534970a3566a61d05f86010704398e2d4768d2d459b573eb4c91eb5eeeb1e8a4"
related: []
---

## What happens

This governor counts a vote from a ballot signed with ECDSA or from a direct call by the voter. A voter whose account takes real code loses only the signed ballot; an EIP-7702 delegation keeps working. Its voting token has a total supply of zero, so every vote weighs nothing today.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x6e7e409b781f1c4e237ae378d45019f93a3d8177#code) takes the voter from an ECDSA recovery; castVote takes the caller.

## Reviewer notes

### Mechanism

castVoteBySig (lines 1893-1906) recovers the voter with OpenZeppelin ECDSA.recover over the EIP-712 Ballot hash and passes it to _castVote, which requires the proposal to be Active (line 1922), weighs the vote by token.getPastVotes at the snapshot (line 2266) and refuses a second vote. castVote and castVoteWithReason (lines 1873-1887) do the same for msg.sender. Under EIP-8151 a voter whose account has real code recovers nothing, so its signed ballot fails; its direct call still counts. The voting token returned by token() has total supply 0 at the block, so votes weigh 0. The governor's executor is any ADMIN_ROLE holder (line 1951); a live EOA holds it and can change settings or relay calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 1893-1906).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a closed path: ADMIN_ROLE is held by an EOA with 258 transactions, which can run governance actions (relay, settings) at any time, so the dormant voting can be reopened.
- Ruled out: a rated issue: nobody else holds a ballot and acts on it later; a voter who migrates keeps castVote.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
