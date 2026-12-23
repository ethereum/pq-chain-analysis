---
id: blocksportdaov2-a8484853-sender-gas-limits
format: 2
title: Vote calls sent with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Its 2024 vote call left 4,257 gas spare; under EIP-8151 four cold recoveries add 11,600, so it runs
  out of gas.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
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
action: Tell the operator to re-estimate the gas limit for vote calls under EIP-8151 before activation, or to warm
  the signers in an access list.
evidence_level: onchain
checks:
- id: record-close
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  line: 189
  has: function recordVotesAndCloseProposal(uint256 proposalId, Vote[] calldata votesArray) public onlyRole(OPERATOR_ROLE)
    {
  says: recordVotesAndCloseProposal is restricted to the operator role
  for:
  - action
  - evidence-1
  - what
- id: record-loop
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 164
  - 168
  has: recordVote(proposalId, votesArray[i]);
  says: recordVotes, also restricted to the operator role, calls recordVote for each vote in the array
  for:
  - evidence-1
  - what
- id: record-verify
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 147
  - 150
  has: if (!verify(voter, proposalId, voteRecord.timestamp, voteRecord.nonce, voteRecord.signature)) {
  says: recordVote calls verify; on failure it emits InvalidSignature and returns without recording
  for:
  - evidence-1
  - what
- id: verify
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/EIP712DomainVoting.sol
  lines:
  - 85
  - 87
  has: return signer == upvote.voter;
  says: verify returns true when ecrecover's signer equals the voter named in the vote
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/EIP712DomainVoting.sol
  line: 113
  has: return ecrecover(_hash, v, r, s);
  says: the recovery calls the ecrecover builtin, given all remaining gas; no gas amount is set in code
  for:
  - evidence-1
  - justification
  - what
- id: proxy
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
- id: operator-role
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xa1f125c99c63f9155c15e1585e33bd9c1b492484'
  is: true
  says: the 2024 vote call's sender 0xa1f125c99c63f9155c15e1585e33bd9c1b492484 holds OPERATOR_ROLE at the block
  for:
  - action
  - what
- id: operator-code
  code: '0xa1f125c99c63f9155c15e1585e33bd9c1b492484'
  is: empty
  says: the operator account has no code at the block and sets its own gas limit
  for:
  - action
  - what
- id: operator-nonce
  nonce: '0xa1f125c99c63f9155c15e1585e33bd9c1b492484'
  is: 21
  says: the operator account has nonce 21 at the block
  for:
  - notes
- id: tx
  tx: '0x6bb471e5a55017338a786c64870491d6495ecd14256aa5d50e3f3cef47fd2646'
  to: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  ok: true
  says: 'the 2024 vote call to this address succeeded: block 19,142,465, gas limit 311,138, gas used 306,881'
  for:
  - evidence-2
  - justification
  - what
- id: logs-votes
  logs: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  topic: '0x30befe21dd895620c3a73403f6e63aea5c3c6729202dbdc8eef2e8f8bd78de80'
  from: 19142465
  to: 19142465
  count: 4
  has: d6bf8dce36636f796f3ba32b13081ab881820c92
  says: four VoteRecorded events were emitted in that block, one for each of the four votes
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text charges 5,900 for a cold recovery (2,900 more than 3,000) and 3,000 warm; a 7702 delegation
    still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: create
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 111
  - 112
  has: require(token.balanceOf(msg.sender) >= proposalThreshold, "Insufficient tokens to create proposal");
  says: createProposal is public and needs the caller to hold the proposal threshold
  for:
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
  says: proposal 0 is Cancelled with 1,284,495.5 BSPT of yes weight
  for:
  - what
- id: threshold
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: proposalThreshold()(uint256)
  is: '80000000000000000000000'
  says: a proposal needs 80,000 BSPT
  for:
  - what
- id: author-balance
  call: '0xa350da05405cc204e551c4eed19c3039646528d5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xD6Bf8dCe36636F796F3ba32B13081ab881820C92'
  is: '80000500000000000000000'
  says: proposal 0's author holds 80,000.5 BSPT at the block, above the threshold
  for:
  - what
- id: token
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: token()(address)
  is: '0xa350da05405cc204e551c4eed19c3039646528d5'
  says: voting weight is read from the BSPT token 0xa350da05405cc204e551c4eed19c3039646528d5
  for:
  - notes
- id: voter1-code
  code: '0x174ceb8c72bbbe2420ee05ba3a5b3a1d097443af'
  is: delegation
  bytes: 23
  target: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  says: one voter holds an EIP-7702 delegation at the block, which EIP-8151 still recovers
  for:
  - evidence-3
- id: voter2-code
  code: '0x5f260cbdf288ce0419c495e2bcc497677a6a87f7'
  is: empty
  says: a voter has no code at the block
  for:
  - notes
- id: voter3-code
  code: '0x6db2842ff2652a847422cca257a50e89fb3d63ca'
  is: empty
  says: a voter has no code at the block
  for:
  - notes
- id: voter4-code
  code: '0xd6bf8dce36636f796f3ba32b13081ab881820c92'
  is: empty
  says: a voter has no code at the block
  for:
  - notes
- id: no-1271
  selector: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the implementation code
  for:
  - notes
- id: owner
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: owner()(address)
  is: '0x9142f58115ab870a3915476ef242ab4600963abf'
  says: the owner is 0x9142f58115ab870a3915476ef242ab4600963abf
  for:
  - notes
- id: owner-role
  call: '0xa8484853a0d35fe07d02fe31708a925c8105ab3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9142f58115ab870a3915476ef242ab4600963abf'
  is: true
  says: the owner holds the default admin role
  for:
  - notes
- id: owner-code
  code: '0x9142f58115ab870a3915476ef242ab4600963abf'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x9142f58115ab870a3915476ef242ab4600963abf'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: upgrade
  source: '0x20a7f824c6fb025c0b70e879df76c628081ae01f'
  file: contracts/BlocksportDaoV2.sol
  lines:
  - 231
  - 235
  has: function _authorizeUpgrade(address newImplementation) internal onlyOwner
  says: only the owner can authorise an upgrade
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8484853, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BlocksportDaoV2 proxy: the operator''s 2024 vote call 0x6bb471e5... used 306,881 of its 311,138 gas
    limit for four votes; under the amended EIP-8151 four cold recoveries add 11,600 gas, so the call as sent runs
    out of gas at activation. PQ-18 LOW, covered by the amended text (the operator sends the call and can warm the
    signers in an access list or raise the gas limit), so no unfixed; the card is filed in findings/ and the sweep
    moves it to fixed/. Candidate: no replay run of the transaction is on record (a question asks for the runs)
    and whether other vote calls had tight limits is open. Refuter agreed, no objections; no corrections.'
- who: "reader-182"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the 2024 vote call used 306,881 of 311,138 gas (4,257 spare); four cold recoveries add 11,600 under the amended EIP-8151, so it runs out of gas; the operator can warm signers or raise the limit."
  claims: "dc094ad948d1a74bae18dfec20944088a1052587ceea15daa5c92f84f034ac17"
related: []
---

## What happens

This DAO's operator records votes; ecrecover returns the voter named. A 2024 vote call used 306,881 of 311,138 gas for four votes; under EIP-8151 four cold recoveries add 11,600, so it runs out of gas at activation. The operator can raise the limit or warm the signers; a new proposal can start.

## Evidence

- [recordVotesAndCloseProposal](https://etherscan.io/address/0x20a7f824c6fb025c0b70e879df76c628081ae01f#code) is restricted to the operator and recovers each voter's signature with ecrecover, given all gas.
- [The 2024 vote call](https://etherscan.io/tx/0x6bb471e5a55017338a786c64870491d6495ecd14256aa5d50e3f3cef47fd2646) recorded four votes and used 306,881 of its 311,138 gas limit.
- The [amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) makes a cold recovery cost 5,900 instead of 3,000, a warm one 3,000, and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

recordVotesAndCloseProposal (BlocksportDaoV2.sol 189-192), onlyRole(OPERATOR_ROLE), calls recordVotes (164-168), which loops and calls recordVote (129-162). recordVote requires the proposal Active (132), the voter not voted (137-140) and the timestamp in the window (142-145), then calls verify (147); on false it emits InvalidSignature and returns (148-149). verify (EIP712DomainVoting.sol 69-88) hashes the Upvote and calls _recoverSigner (90-114), the ecrecover builtin (113) with all remaining gas. Tx 0x6bb471e5... (block 19,142,465, sender 0xa1f125c9..., operator, no code, nonce 21) called it with four votes, type 0, no access list: four VoteRecorded logs, gasUsed 306,881 of gasLimit 311,138 (4,257 spare). The four voters are not sender, target or coinbase, so all four recoveries are cold. At the block three voters have no code; 0x174ceb... holds an EIP-7702 delegation, which still recovers. The amended text charges 5,900 cold instead of 3,000 (2,900 more): four add 11,600, so 318,481 > 311,138 and the call as sent halts out of gas (pinned: 3,100 each, 12,400). The sender sets the limit and can warm the signers or re-estimate. State: proposalIndex 1; proposal 0 Cancelled; createProposal is public (111-112), threshold 80,000 BSPT, author holds 80,000.5 BSPT; owner can upgrade (231-235).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: _recoverSigner calls the ecrecover builtin (EIP712DomainVoting.sol 113), given all remaining gas.
- Ruled out: ERC-1271: selectors 0x1626ba7e and 0x20c13b0b are absent from the implementation.
- Ruled out: a bundled step: tx 0x6bb471e5... calls this address directly; its logs all come from it.
- Ruled out: an unused implementation: the proxy's EIP-1967 slot names 0x20a7f824...; roles and proposals are read through the proxy.
- Ruled out: a closed path: proposalIndex is 1, createProposal is public, its author holds 80,000.5 BSPT above the 80,000 threshold, and the operator 0xa1f125... is live (no code, nonce 21).
- Ruled out: a signer with real code: three voters have no code and 0x174ceb... holds an EIP-7702 delegation, which still recovers.
- Ruled out: the pinned price adds 12,400 (3,100 each) against 11,600 amended (2,900 each); both exceed the 4,257 spare.
- Ruled out: the separate notice for voters with real code: blocksportdaov2-a8484853-entry-by-own-signature-only.
- Ruled out: a replay: neither the dossier nor the study's record holds a run of 0x6bb471e5...; the card stays a candidate.

### Questions

- Please add the today, eip8151 and eip8151_more_gas runs of 0x6bb471e5... (block 19,142,465): they would show the call halts at its 311,138 limit and how much more gas it uses.
- Whether the operator sent other vote calls with tight limits: the dossier holds no activity read, and only logs show calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
