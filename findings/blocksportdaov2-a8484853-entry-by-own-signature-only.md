---
id: blocksportdaov2-a8484853-entry-by-own-signature-only
format: 2
title: Voters whose accounts take real code cannot have their votes recorded
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the operator sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  name: BlocksportDaoV2
  code: verified
  code_url: https://etherscan.io/address/0x20a7f824c6fb025c0b70e879df76c628081ae01f#code
  proxy_of: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9142f58115ab870a3915476ef242ab4600963abf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell voters to cast their votes before moving their accounts to real code, or upgrade to also accept ERC-1271
  signatures.
evidence_level: source
checks:
- id: proxy-code
  code: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  is: contract
  bytes: 708
  says: the address is a contract with 708 bytes of proxy code
  for:
  - notes
- id: impl-slot
  storage: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000020a7f824c6fb025c0b70e879df76c628081ae01f'
  says: the EIP-1967 implementation slot names 0x20a7f824c6fb025c0b70e879df76c628081ae01f
  for:
  - notes
- id: recordvote-internal
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  line: 129
  has: function recordVote(uint256 proposalId, Vote calldata voteRecord) internal {
  says: recordVote is internal and takes the vote record
  for:
  - notes
- id: recordvote-body
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  line: 135
  has: uint256 weight = token.balanceOf(voter);
  says: recordVote reads the voter's weight from token.balanceOf
  for:
  - what
- id: recordvote-check
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 147
  - 150
  has: if (!verify(voter, proposalId, voteRecord.timestamp, voteRecord.nonce, voteRecord.signature)) {
  says: a failed signature check emits InvalidSignature and returns without recording
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recordvote-writes
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 157
  - 161
  has: votes[proposalId][voter] = weight;
  says: a passing vote is stored, added to the yes total and pays the operator nothing
  for:
  - justification
  - what
- id: verify
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/EIP712DomainVoting.sol
  lines:
  - 85
  - 87
  has: return signer == upvote.voter;
  says: verify accepts the signature only when the recovered signer equals the voter named
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: ecrecover
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/EIP712DomainVoting.sol
  line: 113
  has: return ecrecover(_hash, v, r, s);
  says: the recovered signer comes from ecrecover with no gas limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  line: 164
  has: function recordVotes(uint256 proposalId, Vote[] calldata votesArray) public onlyRole(OPERATOR_ROLE) {
  says: only an operator role holder can send recordVotes
  for:
  - evidence-2
  - justification
  - what
- id: close-gate
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  line: 189
  has: function recordVotesAndCloseProposal(uint256 proposalId, Vote[] calldata votesArray) public onlyRole(OPERATOR_ROLE)
    {
  says: the other function that records votes is also restricted to the operator role
  for:
  - what
- id: create
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 111
  - 112
  has: require(token.balanceOf(msg.sender) >= proposalThreshold, "Insufficient tokens to create proposal");
  says: createProposal is public and needs the caller to hold proposalThreshold tokens
  for:
  - what
- id: upgrade
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 231
  - 235
  has: function _authorizeUpgrade(address newImplementation) internal onlyOwner
  says: only the owner can authorise an upgrade
  for:
  - action
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text returns nothing for real code and still recovers an EIP-7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: proposal-index
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: proposalIndex()(uint256)
  is: '1'
  says: one proposal has been created
  for:
  - what
- id: proposal0
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: proposal(uint256)((uint256,address,uint40,uint40,uint256,uint8))
  args:
  - 0
  is:
  - 0
  - '0xD6Bf8dCe36636F796F3ba32B13081ab881820C92'
  - 1704305291
  - 1706897291
  - '1284495500000000000000000'
  - 3
  says: proposal 0 is Cancelled with a yes weight of 1,284,495.5 BSPT
  for:
  - what
- id: threshold
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: proposalThreshold()(uint256)
  is: '80000000000000000000000'
  says: a new proposal needs 80,000 BSPT
  for:
  - what
- id: author-balance
  call: '0xa350da05405cc204e551c4eed19c3039646528d5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xD6Bf8dCe36636F796F3ba32B13081ab881820C92'
  is: '80000500000000000000000'
  says: the proposal author holds 80,000.5 BSPT at the block
  for:
  - what
- id: token
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: token()(address)
  is: '0xa350da05405cc204e551c4eed19c3039646528d5'
  says: voting weight is read from the BSPT token contract
  for:
  - notes
- id: owner
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: owner()(address)
  is: '0x9142f58115ab870a3915476ef242ab4600963abf'
  says: the owner is 0x9142f58115ab870a3915476ef242ab4600963abf
  for:
  - action
- id: owner-role
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9142f58115ab870a3915476ef242ab4600963abf'
  is: true
  says: the owner holds the default admin role
  for:
  - action
- id: role-admin
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role can grant the operator role
  for:
  - notes
- id: owner-code
  code: '0x9142f58115ab870a3915476ef242ab4600963abf'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x9142f58115ab870a3915476ef242ab4600963abf'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: operator-role
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xa1f125c99c63f9155c15e1585e33bd9c1b492484'
  is: true
  says: the operator role is held at the block by 0xa1f125c99c63f9155c15e1585e33bd9c1b492484
  for:
  - notes
- id: operator-code
  code: '0xa1f125c99c63f9155c15e1585e33bd9c1b492484'
  is: empty
  says: the operator account holds no code at the block
  for:
  - notes
- id: operator-nonce
  nonce: '0xa1f125c99c63f9155c15e1585e33bd9c1b492484'
  min: 1
  says: the operator account has sent transactions
  for:
  - notes
- id: no-1271
  selector: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the implementation code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the implementation code
  for:
  - notes
- id: tx-votes
  tx: '0x6bb471e5a55017338a786c64870491d6495ecd14256aa5d50e3f3cef47fd2646'
  to: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  ok: true
  says: a 2024 transaction to the proxy succeeded
  for:
  - evidence-2
- id: logs-votes
  logs: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  topic: '0x30befe21dd895620c3a73403f6e63aea5c3c6729202dbdc8eef2e8f8bd78de80'
  from: 19142465
  to: 19142465
  count: 4
  has: d6bf8dce36636f796f3ba32b13081ab881820c92
  says: four VoteRecorded events were emitted in that block, one for the proposal author
  for:
  - evidence-2
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8484853, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the 2024 vote call 0x6bb471e5... used 306,881 of 311,138 gas; four cold recoveries
    add 11,600 gas under the amended EIP-8151 (12,400 pinned), so it fails with nobody migrating; a sender-gas-limits
    finding is missing.; justification: ''Works until a voter moves its account to real code'' should be scoped
    to the signature path, since the cited 2024 call fails at activation on its sender''s gas limit. (the card was
    edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BlocksportDaoV2 proxy: recordVotes and recordVotesAndCloseProposal are operator-only and record a
    vote only when ecrecover returns the voter named in it, so a voter whose account takes real code cannot be recorded
    and cannot vouch first. PQ-21 INFORMATIONAL migration notice, unfixed: no-vouch. The path is open (proposal
    0 Cancelled; proposalIndex 1; its author holds 80,000.5 BSPT above the 80,000 threshold) and the owner (no code)
    can upgrade. Corrected after the refuter: justification scoped to the signature path, since the 2024 vote call
    0x6bb471e5... used 306,881 of 311,138 gas and its four cold recoveries add 11,600 gas at activation; added the
    companion row sender-gas-limits|0xa8484853a0d35fe07d02fe31708a925c8105ab3b for that issue. Refuter''s other
    points held.'
- who: "reader-182"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recordVotes is operator-only and verify compares ecrecover with the voter (EIP712DomainVoting 87, 113); owner can upgrade; proposal 0 cancelled, a new one can start; PQ-21 no-vouch."
  claims: "df294e794b9de47598afb12b5a36716b395c08400d88121b18eab1660da54207"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the operator role holder sends recordVotes and earns nothing, so no-vouch stays; recording a vote moves no assets; checks ok on node"
  claims: "7c69a197b7d1b509e7dfa79311baa219fff4ed8eaed1f4dbd92866c03761ccf6"
related: []
---

## What happens

This DAO records a vote only when ecrecover returns the voter named in it. An operator, a set role that earns nothing, sends the call, so a voter whose account takes real code cannot be recorded and cannot vouch first. An EIP-7702 delegation still works. The one proposal is cancelled.

## Evidence

- [recordVote](https://etherscan.io/address/0x20a7f824c6fb025c0b70e879df76c628081ae01f#code) emits InvalidSignature and records nothing when the recovered signer is not the named voter.
- [This 2024 call](https://etherscan.io/tx/0x6bb471e5a55017338a786c64870491d6495ecd14256aa5d50e3f3cef47fd2646) recorded four votes, all recovered to the voters named in them.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

recordVotes (BlocksportDaoV2.sol 164-168), onlyRole(OPERATOR_ROLE), loops over the Vote array and calls recordVote (129-162). recordVote requires the proposal Active (132), the voter not yet voted (137-140) and the timestamp in the window (142-145), then calls verify (147). verify (EIP712DomainVoting.sol 69-88) hashes the Upvote and calls _recoverSigner (90-114), which calls ecrecover (113); it returns signer == upvote.voter (87). A passing vote writes votes[proposalId][voter] = weight and adds it to _yesVotesTotalWeight (157-160). recordVotesAndCloseProposal (189-192) is also operator-only. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a voter fails verify; the operator role holder sends the call and earns nothing (recording a vote moves no assets; checks gate, recordvote-writes); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. At the block proposalIndex is 1, proposal 0 is Cancelled, and its author holds 80,000.5 BSPT above the 80,000 threshold, so createProposal (111-127) can start a new one. The owner 0x9142f581...3abf is an account without code with DEFAULT_ADMIN_ROLE; _authorizeUpgrade (231-235) is onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the final 0x1626ba7e nor the legacy 0x20c13b0b selector is in the implementation code.
- Ruled out: a direct way for a voter to vote: recordVote is internal (129) and both recording functions are onlyRole(OPERATOR_ROLE); no other function writes votes.
- Stays no-vouch: the operator role holder sends recordVotes and earns nothing (checks gate, recordvote-writes).
- Ruled out: a fixed gas amount: _recoverSigner calls ecrecover with all gas (EIP712DomainVoting.sol 113).
- Ruled out: a signature rechecked after reliance: the signature is checked in the same call that records the vote (147), a relayed call.
- Ruled out: an unused implementation: the implementation slot names 0x20a7f824... and owner, token, proposals and roles are read through the proxy.
- Ruled out: a closed path: proposalIndex is 1 and createProposal (111) is public; the operator role is held by an account without code.
- Ruled out: locked funds: recording a vote moves no assets; the contract holds 0 ETH at the block.
- Ruled out: the amended text covering it: the voter cannot send the operator's call (onlyRole(OPERATOR_ROLE)) and recordVote never calls the voter, so no vouch; a warm signer only changes gas.
- Ruled out: The 2024 vote call's gas limit: tx 0x6bb471e5... used 306,881 of 311,138 gas; four cold recoveries add 11,600 gas; a sender-gas-limits row.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the operator sends and earns nothing; stays no-vouch.
