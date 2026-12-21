---
id: instagovernorbravodelegator-0204cd03-signed-shortcut-lost
format: 2
title: INST Governor Bravo voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote fails for a delegate whose account takes real code; the direct vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  name: InstaGovernorBravoDelegator
  code: verified
  code_url: https://etherscan.io/address/0x00613f7e762124711c7647f9eab5c8a88632ee47#code
  proxy_of: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2386dc45added673317ef068992f19421b481f4c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell delegates whose accounts take real code to vote with castVote or castVoteWithReason; castVoteBySig
  rejects them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  slot: '0x2'
  is: '0x00000000000000000000000000613f7e762124711c7647f9eab5c8a88632ee47'
  says: slot 2 of the delegator holds the implementation address
  for:
  - proxy_of
- id: impl-getter
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: implementation()(address)
  is: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  says: the delegator's own getter returns the implementation it delegate-calls
  for:
  - proxy_of
- id: fallback
  source: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  file: contracts/GovernorBravoDelegator.sol
  line: 72
  has: implementation.delegatecall(msg.data)
  says: every other call runs the implementation's code at this address
  for:
  - proxy_of
- id: setimpl
  source: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  file: contracts/GovernorBravoDelegator.sol
  line: 41
  has: require(msg.sender == admin
  says: _setImplementation replaces the implementation, and only the admin may call it
  for:
  - upgradeable
- id: admin-call
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: admin()(address)
  is: '0x2386dc45added673317ef068992f19421b481f4c'
  says: the admin that can replace the implementation
  for:
  - upgradeable
- id: timelock-admin
  call: '0x2386dc45added673317ef068992f19421b481f4c'
  fn: admin()(address)
  is: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  says: the timelock's own admin is this governor, so an upgrade needs a governance vote
  for:
  - upgradeable
- id: timelock-code
  code: '0x2386dc45added673317ef068992f19421b481f4c'
  is: contract
  says: the admin is a deployed timelock contract, not an empty address
  for:
  - upgradeable
- id: sig-recover
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  line: 244
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed vote is counted for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-zero
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  line: 245
  has: require(signatory != address(0)
  says: when ecrecover returns no address the signed vote reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 222
  - 224
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vote-active
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  line: 257
  has: require(state(proposalId) == ProposalState.Active
  says: a vote counts only while the proposal is active
  for:
  - evidence-2
  - what
- id: vote-once
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  line: 261
  has: require(receipt.hasVoted == false
  says: an account votes once per proposal
  for:
  - notes
- id: no-pause
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: paused()(bool)
  reverts: true
  says: 'the code has no pause function: the call reverts'
  for:
  - notes
- id: proposal-count
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: proposalCount()(uint256)
  is: 142
  says: 142 proposals so far
  for:
  - notes
- id: last-state
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: state(uint256)(uint8)
  args:
  - 142
  is: 7
  says: the last proposal, 142, is executed
  for:
  - notes
- id: proposal-142
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 142
  is:
  - 142
  - '0x059a94a72951c0ae1cc1ce3bf0db52421bbe8210'
  - 1793748035
  - 26315775
  - 26330175
  - 4089983504892326272285076
  - 0
  - 0
  - false
  - true
  says: proposal 142 was active in blocks 26,315,776 to 26,330,175 and was executed
  for:
  - evidence-2
  - what
- id: max-period
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  line: 26
  has: uint public constant MAX_VOTING_PERIOD = 100800;
  says: no voting window can last more than 100,800 blocks
  for:
  - notes
- id: threshold
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: proposalThreshold()(uint256)
  is: 1000000000000000000000000
  says: a proposer needs more than 1,000,000 token votes at the previous block
  for:
  - notes
- id: propose-open
  source: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 79
  - 90
  has: require(token.getPriorVotes(msg.sender, SafeMath.sub(block.number, 1)) > proposalThreshold
  says: propose takes no signature and needs only the proposer's votes above the threshold
  for:
  - notes
- id: no-1271
  selector: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - notes
- id: no-1271-legacy
  selector: '0x00613f7e762124711c7647f9eab5c8a88632ee47'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 entry point
  for:
  - notes
- id: signed-live
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)()
  args:
  - 142
  - 1
  - 28
  - '0x61637e774a930062a191db777dc15040037e96db60e2c45b92ef16600da23308'
  - '0x65a172ee4e362e2e024b980bfd3ae6cb5d31ace668f31bd982424afb3f08349d'
  is: 0x
  at: 26319744
  says: a ballot for proposal 142 signed by an account without code is accepted at block 26,319,744
  for:
  - evidence-2
- id: signed-zero
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)()
  args:
  - 142
  - 1
  - 0
  - '0x61637e774a930062a191db777dc15040037e96db60e2c45b92ef16600da23308'
  - '0x65a172ee4e362e2e024b980bfd3ae6cb5d31ace668f31bd982424afb3f08349d'
  reverts_with: 'castVoteBySig: invalid signature'
  at: 26319744
  says: with no address recovered the same call reverts
  for:
  - evidence-1
  - what
- id: direct-live
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: castVote(uint256,uint8)()
  args:
  - 142
  - 1
  from: '0xab8542bdbaFe5503409E264aA32B1AdDF01dc599'
  is: 0x
  at: 26319744
  says: the same account votes by a direct call at the same block
  for:
  - notes
- id: token
  call: '0x0204cd037b2ec03605cfdfe482d8e257c765fa1b'
  fn: token()(address)
  is: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  says: the token whose prior votes each vote counts
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover when the recovered account has real code and keeps an EIP-7702 delegation
    working
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0204cd03, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: InstaGovernorBravoDelegator 0x0204cd03 (896 bytes; implementation 0x00613f7e in slot 2, which
    implementation() returns and the fallback delegatecalls; the timelock admin makes it upgradeable): castVoteBySig
    recovers the voter with ecrecover and reverts on a zero address, so a delegate whose account takes real code
    loses the signed vote; castVote and castVoteWithReason count the caller. PQ-19 INFORMATIONAL confirmed. Dormant,
    not closed: proposal 142 is Executed and every voting window has ended, but propose has no pause and a delegate
    with enough votes can open proposal 143 at the block. Refuter agreed; its caveat about the signed ballot''s
    signer having no prior votes does not touch any card sentence.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter with ecrecover and reverts on zero; castVote counts the caller; proposal 142 is executed and propose has no pause, so the path reopens."
  claims: "dd1c47d6befe06f49a5ff4433afd9405c9af86b88c54bdd1d4033aae1c7d977f"
related: []
---

## What happens

This governor counts a vote from the voter's account, or one signed with ECDSA. A delegate whose account takes real code loses the signed vote; a 7702 delegation works. The direct vote still counts. The path is dormant: no vote is open, and a new proposal reopens it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x00613f7e762124711c7647f9eab5c8a88632ee47#code) recovers the voter and reverts when nothing comes back; castVote counts the caller.
- [The signed ballot](https://etherscan.io/address/0x0204cd037b2ec03605cfdfe482d8e257c765fa1b#readContract) works: a ballot for proposal 142 signed off-chain is accepted at block 26,319,744.

## Reviewer notes

### Mechanism

The delegator's fallback (GovernorBravoDelegator.sol 70-82) delegate-calls the implementation in slot 2, 0x00613f7e762124711c7647f9eab5c8a88632ee47, so every call runs the delegate code against this address's storage. castVoteBySig (GovernorBravoDelegate.sol 240-247) builds the EIP-712 Ballot digest (name, chain id 1, this address), calls ecrecover (244), requires a non-zero signatory (245) and counts the signatory's own vote through castVoteInternal. castVote (222-224) and castVoteWithReason (232-234) call castVoteInternal with msg.sender, the same act without a signature. castVoteInternal (256-277) requires an active proposal (257), support <= 2 (258) and an unused receipt (261), then counts token.getPriorVotes(voter, startBlock) (262); the digest has no nonce, and that receipt check stops a replay. Guards at the block: no pause function exists (paused() reverts); proposalCount is 142 and state(142) is Executed; every window ends by startBlock(142) + MAX_VOTING_PERIOD = 26,315,775 + 100,800 = 26,416,575, before the block, so none is open; propose (79-112) needs the proposer's votes above the threshold at the previous block and has no pause, so the next proposal reopens the path. The admin is the timelock 0x2386dc45added673317ef068992f19421b481f4c, whose own admin() is this governor, so an upgrade needs a vote. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a delegate's ballot reverts at 245; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a voter with real code: the implementation's code holds neither isValidSignature selector, and castVoteBySig compares nothing but the recovered address (lines 240-247).
- Ruled out: a closed path: the code has no pause (paused() reverts) and propose is open, so the signed vote is dormant at the block, not closed.
- Ruled out: a lock of funds or rights: losing the signed ballot leaves the direct vote (castVote, castVoteWithReason), which does the same act without a signature.
- Ruled out: a rated issue under the change: ecrecover is Solidity's builtin, which forwards all gas (no fixed amount), and the dossier lists no replay or recovery for this code, so nothing fails on activation day.
- Ruled out: another root issue on the same path: the ECDSA-only check also lets a forged delegate key cast a vote, which is a quantum-exposure card of its own, not this notice.
- Ruled out: copies: the dossier lists no other address running this code; 0x00613f7e762124711c7647f9eab5c8a88632ee47 is the implementation this delegator runs, and this address is the one in use (142 proposals), not an implementation used alone.
- Ruled out: a second signed path: the verified source recovers a signature in one function only (ecrecover at line 244).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
