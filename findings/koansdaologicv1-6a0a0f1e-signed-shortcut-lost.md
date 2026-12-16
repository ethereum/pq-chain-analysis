---
id: koansdaologicv1-6a0a0f1e-signed-shortcut-lost
format: 2
title: Koans DAO voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a voter whose account takes real code loses the signed vote, and direct voting still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  name: KoansDAOLogicV1
  code: verified
  code_url: https://etherscan.io/address/0x0533281fca4360bd97bc3b4d3832741979e95ae6#code
  proxy_of: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8130e52415493db75a426b7e644c056b6f8edc75'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell KOAN holders whose accounts take real code to vote with castVote from their own address; their signed
  votes stop counting.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  slot: '0x2'
  is: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  says: the proxy's slot 2 holds implementation 0x0533281fca4360bd97bc3b4d3832741979e95ae6
  for:
  - evidence-2
  - proxy_of
  - upgradeable
  - what
- id: impl-getter
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: implementation()(address)
  is: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  says: the proxy answers implementation() with 0x0533281fca4360bd97bc3b4d3832741979e95ae6
  for:
  - evidence-2
  - proxy_of
  - what
- id: admin-slot
  storage: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  slot: '0x0'
  is: '0x8130e52415493db75a426b7e644c056b6f8edc75'
  says: the proxy's slot 0 holds admin 0x8130e52415493db75a426b7e644c056b6f8edc75
  for:
  - upgradeable
- id: admin-getter
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: admin()(address)
  is: '0x8130e52415493db75a426b7e644c056b6f8edc75'
  says: the proxy answers admin() with the timelock 0x8130e52415493db75a426b7e644c056b6f8edc75
  for:
  - upgradeable
- id: set-impl-sel
  selector: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: _setImplementation(address)
  says: the proxy code contains the _setImplementation(address) selector
  for:
  - upgradeable
- id: set-impl-other
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: _setImplementation(address)()
  args:
  - '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'KoansDAOProxy::_setImplementation: admin only'
  says: a caller other than the admin is refused by _setImplementation
  for:
  - upgradeable
- id: set-impl-admin
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: _setImplementation(address)()
  args:
  - '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  from: '0x8130e52415493db75a426b7e644c056b6f8edc75'
  is: 0x
  says: the admin timelock can call _setImplementation at the block
  for:
  - upgradeable
- id: impl-name
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  line: 289
  has: contract KoansDAOLogicV1 is KoansDAOStorageV1, KoansDAOEvents {
  says: the verified source names the implementation contract KoansDAOLogicV1
  for:
  - name
- id: bysig-rec
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  line: 709
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: bysig-count
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  lines:
  - 710
  - 711
  has: 'require(signatory != address(0), ''KoansDAO::castVoteBySig: invalid signature''); emit VoteCast(signatory,
    proposalId, support, castVoteInternal(signatory, proposalId, support), '''');'
  says: a zero recovered address reverts; a non-zero one casts that signer's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  lines:
  - 675
  - 676
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reason-vote
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  line: 690
  has: castVoteInternal(msg.sender, proposalId, support), reason);
  says: castVoteWithReason counts the caller's own vote with a reason
  for:
  - what
- id: vote-active
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  line: 726
  has: 'require(state(proposalId) == ProposalState.Active, ''KoansDAO::castVoteInternal: voting is closed'');'
  says: a vote is counted only while its proposal is Active
  for:
  - what
- id: proposal-count
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: proposalCount()(uint256)
  is: 4
  says: four proposals have been created
  for:
  - evidence-2
  - what
- id: state1
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 2
  says: proposal 1 is Canceled
  for:
  - evidence-2
  - what
- id: state2
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 7
  says: proposal 2 is Executed
  for:
  - evidence-2
  - what
- id: state3
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 7
  says: proposal 3 is Executed
  for:
  - evidence-2
  - what
- id: state4
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: state(uint256)(uint8)
  args:
  - 4
  is: 7
  says: proposal 4 is Executed
  for:
  - evidence-2
  - what
- id: koans
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: koans()(address)
  is: '0x363b936661bd8efb51173680cf5eb66b93a4bafe'
  says: the voting token is 0x363b936661bd8efb51173680cf5eb66b93a4bafe
  for:
  - evidence-3
- id: supply
  call: '0x363b936661bd8efb51173680cf5eb66b93a4bafe'
  fn: totalSupply()(uint256)
  is: 5
  says: the KOAN token has 5 tokens
  for:
  - evidence-3
- id: threshold
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: proposalThreshold()(uint256)
  is: 0
  says: the proposal threshold is 0
  for:
  - evidence-3
- id: quorum
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: quorumVotes()(uint256)
  is: 0
  says: the quorum is 0
  for:
  - notes
- id: thresh-bps
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: proposalThresholdBPS()(uint256)
  is: 100
  says: the proposal threshold is 100 basis points
  for:
  - notes
- id: vetoer
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: vetoer()(address)
  is: '0xd85f206282906c0fd759649736de0d27e3c25403'
  says: the vetoer is 0xd85f206282906c0fd759649736de0d27e3c25403
  for:
  - evidence-3
- id: holder-votes
  call: '0x363b936661bd8efb51173680cf5eb66b93a4bafe'
  fn: getPriorVotes(address,uint256)(uint96)
  args:
  - '0xd85f206282906c0fd759649736de0d27e3c25403'
  - 26438998
  is: 1
  says: the vetoer held 1 vote one block before the block
  for:
  - evidence-3
- id: propose-check
  source: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  file: KoansDAOLogicV1.sol
  lines:
  - 410
  - 413
  has: koans.getPriorVotes(msg.sender, block.number - 1) > temp.proposalThreshold
  says: proposing needs more votes than the threshold
  for:
  - evidence-3
- id: propose-sim
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: propose(address[],uint256[],string[],bytes[],string)(uint256)
  args:
  - - '0x363b936661bd8efb51173680cf5eb66b93a4bafe'
  - - 0
  - - ''
  - - 0x
  - test
  from: '0xd85f206282906c0fd759649736de0d27e3c25403'
  is: 5
  says: a propose call from the vetoer succeeds and returns proposal id 5
  for:
  - evidence-3
- id: safe-threshold
  call: '0xd85f206282906c0fd759649736de0d27e3c25403'
  fn: getThreshold()(uint256)
  is: 2
  says: the vetoer Safe requires 2 of its 3 owners
  for:
  - evidence-3
- id: safe-owners
  call: '0xd85f206282906c0fd759649736de0d27e3c25403'
  fn: getOwners()(address[])
  is:
  - '0x066ea4963c2ee8DC1A1233Ab5E7335a3a587cF11'
  - '0xe9a45A0EAE7B9a4bEE015D8Ea8c24159CEc584c1'
  - '0x2c9b1A4e342686FD60Eb9B6079c39d3bbe9513dF'
  says: the vetoer Safe has three owners
  for:
  - evidence-3
- id: timelock
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: timelock()(address)
  is: '0x8130e52415493db75a426b7e644c056b6f8edc75'
  says: the timelock is 0x8130e52415493db75a426b7e644c056b6f8edc75
  for:
  - notes
- id: timelock-admin
  call: '0x8130e52415493db75a426b7e644c056b6f8edc75'
  fn: admin()(address)
  is: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  says: the timelock's admin is this proxy
  for:
  - notes
- id: timelock-delay
  call: '0x8130e52415493db75a426b7e644c056b6f8edc75'
  fn: delay()(uint256)
  is: 172800
  says: the timelock delays execution by 172800 seconds
  for:
  - notes
- id: no1271
  selector: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no1271legacy
  selector: '0x0533281fca4360bd97bc3b4d3832741979e95ae6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: voting-delay
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: votingDelay()(uint256)
  is: 13140
  says: the voting delay is 13,140 blocks
  for:
  - notes
- id: voting-period
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: votingPeriod()(uint256)
  is: 19710
  says: the voting period is 19,710 blocks
  for:
  - notes
- id: name-getter
  call: '0x6a0a0f1e1992dc338b752869c2959c803f6f669c'
  fn: name()(string)
  is: Koans DAO
  says: the proxy answers name() with Koans DAO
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
- who: r-6a0a0f1e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: Koans DAO proxy (unverified; slot 2 names verified KoansDAOLogicV1
    0x0533281f) castVoteBySig recovers voter with ECDSA and no ERC-1271, direct castVote stays open; voting dormant
    at block (proposals canceled/executed) but threshold 0 and vetoer Safe can propose'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; Koans DAO proxy slot 2 names verified KoansDAOLogicV1, castVoteBySig uses ecrecover with no ERC-1271, castVote is direct; voting dormant but reopenable via threshold 0 and vetoer Safe."
  claims: "3bac39ae002b25bb6fdee02b2552712c61436827b316b68c8fb972b2d641244c"
related: []
---

## What happens

Koans DAO's governance counts votes on proposals. castVoteBySig recovers the voter from an ECDSA signature; castVote counts the caller's own vote. An account that takes real code loses the signed vote; an EIP-7702 delegation keeps it and a direct call still votes. No proposal is active at the block.

## Evidence

- The [implementation](https://etherscan.io/address/0x0533281fca4360bd97bc3b4d3832741979e95ae6#code) recovers the voter with ecrecover in castVoteBySig; castVote counts the caller's own vote.
- The [proxy](https://etherscan.io/address/0x6a0a0f1e1992dc338b752869c2959c803f6f669c#code) stores this implementation in slot 2; its four proposals are canceled or executed and none is active.
- The [KOAN token](https://etherscan.io/address/0x363b936661BD8eFB51173680CF5Eb66B93A4BAfE#code) has 5 tokens and a zero proposal threshold; the vetoer, a 2-of-3 Safe, holds 1 vote and can propose.

## Reviewer notes

### Mechanism

Proxy 0x6a0a0f1e1992dc338b752869c2959c803f6f669c (903 bytes, unverified) delegates calls to its slot 2 implementation 0x0533281fca4360bd97bc3b4d3832741979e95ae6 (KoansDAOLogicV1, verified). Slot 0 admin is the timelock 0x8130e52415493db75a426b7e644c056b6f8edc75, whose admin() is this proxy; the admin-only _setImplementation(address) (selector 0xbb913f41) writes slot 2. In KoansDAOLogicV1.sol, castVoteBySig (lines 697-712) builds an EIP-712 digest, recovers the signer with ecrecover (line 709), requires it non-zero (line 710), and casts that signer's vote via castVoteInternal (line 711). castVote (675-677) and castVoteWithReason (685-691) call castVoteInternal(msg.sender, ...); castVoteInternal (721-748) requires the proposal Active (line 726) and weights votes with getPriorVotes (line 733). Under EIP-8151 ecrecover returns nothing for an account with real code, so line 710 reverts; an EIP-7702 delegation still recovers, and a direct castVote uses msg.sender. At the block proposalCount is 4: proposals 1-4 are Canceled or Executed, none Active. KOAN supply is 5 and proposalThresholdBPS is 100, so the threshold and quorum are 0; propose requires getPriorVotes(msg.sender, block.number - 1) > bps2Uint(proposalThresholdBPS, totalSupply) (lines 409-414). The vetoer 0xd85f206282906c0fd759649736de0d27e3c25403 (a 2-of-3 Safe) holds 1 vote and a propose call from it returns id 5, so voting can reopen. No ERC-1271 selector in the implementation bytecode (0x1626ba7e, 0x20c13b0b absent).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: both ERC-1271 selectors are absent from the implementation bytecode, and castVoteBySig calls ecrecover directly (line 709).
- Ruled out: a fixed gas amount: castVoteBySig forwards all remaining gas to ecrecover; the dossier lists no replay for this address.
- Ruled out: a signature another party holds and acts on later: castVoteBySig checks the signature and counts the vote in the same call (line 711).
- Ruled out: a closed direct path: castVote and castVoteWithReason count the caller's own vote without a signature (lines 675-677, 685-691).
- Ruled out: a live proposal at the block: proposalCount is 4 and proposals 1-4 are Canceled or Executed; voting can reopen because the threshold is 0 and a propose call from the vetoer returns id 5.
- Ruled out: the implementation as the address in use: this row is the proxy; slot 2 names the implementation, and the four proposals were created and reached final states. The dossier lists no copies.
- Ruled out: another signed function: the verified source's only ecrecover is line 709 in castVoteBySig.
- Ruled out: a closed upgrade path: the admin timelock can call _setImplementation, and the timelock's admin is this proxy, so an upgrade needs a governance proposal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
