---
id: governance-d8e2114f-signed-shortcut-lost
format: 2
title: Euler Governor voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  name: Governance
  project: euler
  code: verified
  code_url: https://etherscan.io/address/0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to cast their votes by calling the governor directly; their signed
  votes stop counting.
evidence_level: source
checks:
- id: sigvote
  source: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 460
  has: address voter = ECDSA.recover(
  says: a signature vote is counted for whichever address the ECDSA recovery returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigvote2
  source: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 465
  - 492
  has: EXTENDED_BALLOT_TYPEHASH
  says: the second signature function, with reason and params, recovers the voter the same way
  for:
  - notes
- id: direct
  source: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: the direct vote function counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: weight
  source: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 522
  - 526
  has: uint256 weight = _getVotes(account, proposal.voteStart.getDeadline(), params);
  says: a counted vote is the voter's weight from the votes token at the proposal's start block
  for:
  - what
- id: token
  call: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  fn: token()(address)
  is: '0xd9fcd98c322942075a5c3860693e9f4f03aae07b'
  says: the governor reads voting weight from the Euler token at this address
  for:
  - what
- id: tokenname
  call: '0xd9fcd98c322942075a5c3860693e9f4f03aae07b'
  fn: symbol()(string)
  is: EUL
  says: the votes token's symbol is EUL
  for:
  - what
- id: timelock
  call: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  fn: timelock()(address)
  is: '0xd4ee8939a537d943a4e46e7ae04069c9451d724f'
  says: passed proposals are scheduled on the timelock controller at this address
  for:
  - what
- id: delay
  call: '0xd4ee8939a537d943a4e46e7ae04069c9451d724f'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the timelock's minimum delay is 172,800 seconds, two days
  for:
  - what
- id: proposer
  call: '0xd4ee8939a537d943a4e46e7ae04069c9451d724f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  is: true
  says: the governor may schedule operations on this timelock
  for:
  - what
- id: name
  call: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  fn: name()(string)
  is: Euler Governor 1.0
  says: the chain names this governor Euler Governor 1.0
  for:
  - project
  - what
- id: onchain
  selector: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has the signature-vote function the verified source shows
  for:
  - evidence-1
- id: nopermit
  selector: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed governor code has no permit of its own; the token's signed paths are separate
  for:
  - notes
- id: nodelegatebysig
  selector: '0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed governor code has no signed delegation; that too is the token's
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
- who: r-d8e2114f-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Euler''s Governor 1.0: castVoteBySig and castVoteWithReasonAndParamsBySig count the vote for whichever
    address ECDSA recovers, so a voter whose account takes real code loses the signed vote (the recovery reverts)
    while the direct castVote on the same proposal still counts; passed proposals schedule on a two-day timelock.
    PQ-19 INFORMATIONAL, impact liveness: nothing fails by itself under the change and only a voter who migrates
    unprepared loses the shortcut; action is to cast votes by direct call first. Votes token is EUL and the governor
    holds the timelock''s proposer role, so the setup is live; log queries return empty on the node, so recent activity
    could not be read and the card says so. Correction: the relay description now names the signature-vote function
    instead of who may submit a signed vote, per the owner''s wording rule; author and both refuters agreed unchanged;
    verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: castVoteBySig and castVoteWithReasonAndParamsBySig make the ECDSA-recovered address the voter (sigvote, sigvote2), the direct castVote counts _msgSender with no signature (direct), the counted weight comes from the votes token at the proposal start (weight), and the deployed code shows the signature-vote selector with no permit or delegateBySig of its own (onchain, nopermit, nodelegatebysig). The live setup holds at the block: votes token EUL (token, tokenname), timelock with 172,800-second delay (timelock, delay) and the governor's proposer role (proposer). The project fact euler is named on chain by name(). The verdict INFORMATIONAL PQ-19 fits: nothing fails by itself under the change; only a voter whose account takes real code loses the signed vote while the direct call stays. The relay is described by naming the signature-vote function, with no claim about who may submit."
  claims: "2959c18db7fcd72eee67395386f7a1a1fbc35996b8ede71ad91e4a6a2b305d77"
related: []
---

## What happens

Euler's governor counts an EUL holder's vote sent directly, or signed with ECDSA through the signature-vote function. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working. Votes still decide operations the governor schedules on a two-day timelock.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xd8e2114f6bcbaee83cdeb1bd6650a28bbcf144d5#code) recovers the voter with ECDSA (line 453); castVote counts the caller's own vote (line 414).

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 446-460) builds the EIP-712 digest of Ballot(proposalId, support) and recovers the voter with ECDSA.recover(v, r, s), then counts the vote for the recovered address. castVoteWithReasonAndParamsBySig (465-492) does the same with the extended ballot hash. ECDSA.tryRecover returns an error when ecrecover returns zero, and recover reverts with 'ECDSA: invalid signature' (ECDSA.sol, lines 23-27); under EIP-8151 the precompile returns nothing when the recovered account holds real code, so a voter whose account takes real code makes the signed call revert. An account with only an EIP-7702 delegation still recovers. The direct functions castVote (413-416) and its with-reason and with-params variants (421-441) count _msgSender's vote with no signature, so the same act stays open by a direct call from the account itself. _castVote (515-535) requires an Active proposal, reads the voter's weight from the votes token at the proposal's start block (GovernorVotes.sol, line 29) and counts it. At block 26,438,999 the governor reads votes from the Euler (EUL) token and schedules passed proposals on a timelock controller with a 172,800-second minimum delay, on which it holds the proposer and executor roles. The address is not a proxy and holds nothing; how recently anyone voted could not be read here (log queries return empty for every address).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for voters with code: the governor's source recovers signatures only at Governor.sol lines 453 and 474, with no code-size branch and no isValidSignature call.
- Ruled out: A fixed gas amount for the precompile: ECDSA.sol calls ecrecover with all remaining gas (line 169), so nothing fails for everyone on activation day; only a voter whose account holds real code loses the signed call.
- Ruled out: The token's own signed shortcuts: the deployed governor code has neither permit nor delegateBySig (checks nopermit, nodelegatebysig); those live on the EUL token and are that address's rows, not this one.
- Ruled out: A signature held by another party and checked later: a vote is recovered and counted in the same call, so this stays a notice, not a rated finding.
- Ruled out: Recent use: the dossier's scan and use tables hold no leads, and log queries on this node return empty for every address, so proposals and votes could not be counted; the card makes no claim about recent use.
- Ruled out: Wrong code and copies: the address is verified on Sourcify, the deployed code has the castVoteBySig selector (check onchain), it is not a proxy, holds no delegation, and the dossier lists no other address running this code.
- Ruled out: A sender's gas limit: the dossier lists no replay for this family and no transaction of this address is known to fail.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
