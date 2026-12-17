---
id: governoralpha-abb55d16-signed-shortcut-lost
format: 2
title: BaconCoin voters whose accounts take real code lose signed ballots
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed vote, but the direct vote stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0xabb55d166bb028d0d73c9aa31e294c88cfe29579#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell BACON holders to cast votes directly before moving their accounts to real code.
evidence_level: source
checks:
- id: name
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: name()(string)
  is: BaconCoin Governor Alpha
  says: the contract names itself BaconCoin Governor Alpha
  for:
  - what
- id: baconcoin
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: baconCoin()(address)
  is: '0xa54d2EBfD977ad836203c85F18db2F0a0cF88854'
  says: the governor reads voting power from this token contract
  for:
  - what
- id: symbol
  call: '0xa54d2ebfd977ad836203c85f18db2f0a0cf88854'
  fn: symbol()(string)
  is: BACON
  says: the token's symbol is BACON
  for:
  - what
- id: ecdsa
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  line: 267
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  line: 268
  has: 'require(signatory != address(0), "GovernorAlpha: invalid signature");'
  says: a zero recovered address makes the signed vote revert
  for:
  - evidence-1
  - justification
  - what
- id: sigcast
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  line: 269
  has: return _castVote(signatory, proposalId, support);
  says: castVoteBySig casts the recovered address's vote
  for:
  - evidence-1
  - what
- id: direct
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  lines:
  - 259
  - 261
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the caller's own vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  line: 277
  has: uint96 votes = baconCoin.getPriorVotes(voter, proposal.startBlock);
  says: a vote uses the voter's prior votes at the proposal start block
  for:
  - what
- id: active
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  line: 273
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha: voting is closed");'
  says: a vote counts only while the proposal is active
  for:
  - evidence-3
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for real code and still recovers a delegation
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 signature selector is absent from the runtime code
  for:
  - notes
- id: enum
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  lines:
  - 108
  - 117
  has: Pending, Active, Canceled, Defeated
  says: the proposal state enum lists Defeated after Active and Canceled
  for:
  - evidence-3
  - what
- id: count
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: proposalCount()(uint256)
  is: 11
  says: the governor has created eleven proposals
  for:
  - evidence-3
  - what
- id: state1
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 3
  says: proposal 1 is defeated at the block
  for:
  - evidence-3
  - what
- id: state2
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 3
  says: proposal 2 is defeated at the block
  for:
  - evidence-3
  - what
- id: state3
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 3
  says: proposal 3 is defeated at the block
  for:
  - evidence-3
  - what
- id: state4
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 4
  is: 3
  says: proposal 4 is defeated at the block
  for:
  - evidence-3
  - what
- id: state5
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 5
  is: 3
  says: proposal 5 is defeated at the block
  for:
  - evidence-3
  - what
- id: state6
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 6
  is: 3
  says: proposal 6 is defeated at the block
  for:
  - evidence-3
  - what
- id: state7
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 7
  is: 3
  says: proposal 7 is defeated at the block
  for:
  - evidence-3
  - what
- id: state8
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 8
  is: 3
  says: proposal 8 is defeated at the block
  for:
  - evidence-3
  - what
- id: state9
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 9
  is: 3
  says: proposal 9 is defeated at the block
  for:
  - evidence-3
  - what
- id: state10
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 10
  is: 3
  says: proposal 10 is defeated at the block
  for:
  - evidence-3
  - what
- id: state11
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: state(uint256)(uint8)
  args:
  - 11
  is: 3
  says: proposal 11 is defeated at the block
  for:
  - evidence-3
  - what
- id: guardian
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: guardian()(address)
  is: '0xa42f6FB68607048dDe54FCd53D2195cc8ca5F486'
  says: the guardian is this contract
  for:
  - evidence-3
  - what
- id: gcode
  code: '0xa42f6fb68607048dde54fcd53d2195cc8ca5f486'
  is: contract
  bytes: 170
  says: the guardian has contract code
  for:
  - evidence-3
  - what
- id: gthreshold
  call: '0xa42f6fb68607048dde54fcd53d2195cc8ca5f486'
  fn: getThreshold()(uint256)
  is: 3
  says: the guardian needs three owners to act
  for:
  - evidence-3
  - what
- id: gowners
  call: '0xa42f6fb68607048dde54fcd53d2195cc8ca5f486'
  fn: getOwners()(address[])
  is:
  - '0x1ECF03378E82858Fe1158F1cdA3Bb4Ce3f94B53e'
  - '0xab376293A4c30B8c7EEeAFd26d8A5f30083432aD'
  - '0x6764F11917dBc8d8D8c0DaDe66E0C088CE2AE825'
  - '0x8498713797Dba114ba6f0345DB699adFc68Ee27B'
  - '0xAd545bf1eC9621a0F85C624Fd14A7732dFa90976'
  says: the guardian has five owners
  for:
  - evidence-3
  - what
- id: gvotes
  call: '0xa54d2ebfd977ad836203c85f18db2f0a0cf88854'
  fn: getPriorVotes(address,uint256)(uint256)
  args:
  - '0xa42f6FB68607048dDe54FCd53D2195cc8ca5F486'
  - 26438998
  is: 126832558340294457957536304
  says: the guardian's prior votes exceed the proposal threshold
  for:
  - evidence-3
  - what
- id: pthreshold
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: proposalThreshold()(uint256)
  is: 2017264534033793739682247
  says: a proposer needs more votes than this threshold
  for:
  - evidence-3
  - what
- id: propose
  source: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  file: contracts/Governance/GovernorAlpha.sol
  line: 153
  has: require(baconCoin.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: propose requires the caller's prior votes to exceed the threshold
  for:
  - evidence-3
  - what
- id: latest
  call: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: latestProposalIds(address)(uint256)
  args:
  - '0xa42f6FB68607048dDe54FCd53D2195cc8ca5F486'
  is: 0
  says: the guardian has no live proposal of its own
  for:
  - evidence-3
  - what
- id: sel-sig
  selector: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the deployed code contains the castVoteBySig selector
  for:
  - notes
- id: sel-direct
  selector: '0xabb55d166bb028d0d73c9aa31e294c88cfe29579'
  fn: castVote(uint256,bool)
  says: the deployed code contains the castVote selector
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
- who: r-abb55d16, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BaconCoin Governor Alpha: castVoteBySig builds the EIP-712 ballot digest, recovers the signer with
    ecrecover and casts that address''s vote, while castVote casts the caller''s own vote directly; under EIP-8151
    the signed ballot stops for voters whose accounts take real code (an EIP-7702 delegation keeps working). Migration
    notice, PQ-19, INFORMATIONAL: nothing is locked, the contract holds $0. At the block all 11 proposals are Defeated
    (dormant, not closed: the guardian, a 3-of-5 Safe, holds prior votes above the proposal threshold and can propose
    again); no ERC-1271 selector is in the code. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GovernorAlpha's castVoteBySig uses ecrecover with no ERC-1271 branch while castVote votes directly; all 11 proposals are defeated and the guardian can propose again."
  claims: "6d8d7b6a067839c27d27a76808cd752fb800701433a9a8e9d9d3b4a6884e744e"
related: []
---

## What happens

BaconCoin Governor Alpha lets a voter cast a BACON ballot by ECDSA signature or by direct call. A voter whose account takes real code loses the signed ballot; an EIP-7702 delegation still signs, and the direct vote stays open. No proposal is open at the block; the guardian can propose again.

## Evidence

- [Verified source](https://etherscan.io/address/0xabb55d166bb028d0d73c9aa31e294c88cfe29579#code): castVoteBySig recovers the voter with ecrecover and casts that address's vote.
- [Verified source](https://etherscan.io/address/0xabb55d166bb028d0d73c9aa31e294c88cfe29579#code): castVote casts the caller's own vote, with no signature.
- [Contract](https://etherscan.io/address/0xabb55d166bb028d0d73c9aa31e294c88cfe29579): all eleven proposals are defeated at the block, and the guardian holds enough votes to propose.

## Reviewer notes

### Mechanism

castVoteBySig (contracts/Governance/GovernorAlpha.sol lines 263-270) builds the EIP-712 ballot digest, recovers the signer with ecrecover (line 267), requires it not to be the zero address (line 268), and calls _castVote(signatory, proposalId, support) (line 269). _castVote (lines 272-290) requires the proposal to be Active (line 273), reads the voter's prior votes at the proposal's start block from baconCoin (line 277), adds them to forVotes or againstVotes and records the receipt. castVote (lines 259-261) calls _castVote(msg.sender, ...) with no signature. Under EIP-8151 the precompile returns empty output, which this code reads as address(0), when the recovered account has real code (not an EIP-7702 delegation), so the require on line 268 reverts; the direct call is unchanged. The contract is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: castVoteBySig calls ecrecover directly (line 267) and never calls isValidSignature; the ERC-1271 selector is absent from the runtime code (no1271).
- Ruled out: Direct path: castVote (lines 259-261) calls the same _castVote with msg.sender, so the holder keeps voting directly and nothing is locked; this is the signed shortcut beside a direct call, not an own-signature-only exit.
- Ruled out: Later check (PQ-15): castVoteBySig checks the signature and uses it in the same call; no other party holds it and acts on it before the contract reads it.
- Ruled out: Path closed: all eleven proposals are defeated at the block (proposal 11 endBlock 16,206,622), but propose needs only prior votes above proposalThreshold (line 153), the guardian holds 126,832,558.34 BACON prior votes above that threshold and has no live proposal of its own (latestProposalIds is 0), and the guardian is a 3-of-5 Safe contract, so a new proposal can reopen voting. Dormant, not closed.
- Ruled out: Use and copies: copies is 1 and this address itself created eleven proposals, so the card is about this address in use, not an unused implementation.
- Ruled out: Value: the tool reads 0 ETH and no priced tokens at the block; the governor holds nothing, and BACON voters rely on it for voting.
- Ruled out: Rating: the study reported LOW; as a migration notice whose direct call stays open, the rating is INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
