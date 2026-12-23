---
id: offchainvotingcontract-8ce2ef99-rotate-signer-before-migrating
format: 2
title: DAO voting stops if its only member's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner's key is the DAO's only vote; if its account takes real code, voting stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  name: OffchainVotingContract
  code: verified
  code_url: https://etherscan.io/address/0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace this voting adapter by proposal before the owner's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: dao-voting
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getAdapterAddress(bytes32)(address)
  args:
  - '0x0e49311626a26ba5be58a3b13d239908e80ce0dffdd5c50bf1d9c82ff35d1ab3'
  is: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  says: the DAO registers this contract as its voting adapter
  for:
  - evidence-2
- id: dao-members
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getNbMembers()(uint256)
  is: 2
  says: the DAO has two members
  for:
  - notes
- id: owner
  call: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: owner()(address)
  is: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  says: the contract's owner is 0xc24f4dd1
  for:
  - notes
- id: units1
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: balanceOf(address,address)(uint160)
  args:
  - '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  - '0x00000000000000000000000000000000000ff1ce'
  is: 1
  says: the owner holds the only voting unit
  for:
  - evidence-2
  - justification
  - what
- id: units-total
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: balanceOf(address,address)(uint160)
  args:
  - '0x000000000000000000000000000000000000babe'
  - '0x00000000000000000000000000000000000ff1ce'
  is: 1
  says: the total voting units are one
  for:
  - evidence-2
  - justification
  - what
- id: bank
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getExtensionAddress(bytes32)(address)
  args:
  - '0xea0ca03c7adbe41dc655fec28a9209dc8e6e042f3d991a67765ba285b9cf73a0'
  is: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  says: the DAO's bank extension is 0xfc7f5ebe
  for:
  - notes
- id: bank-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  is: 0
  says: the DAO's bank holds no ETH
  for:
  - notes
- id: bank-tokens
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: nbTokens()(uint256)
  is: 0
  says: the DAO's bank has no external tokens
  for:
  - notes
- id: recover
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  line: 727
  has: return ECDSA.recover(voteHash, sig) == voter;
  says: _hasVoted recovers the vote signature with ECDSA and compares it with the voter
  for:
  - evidence-1
  - justification
  - what
- id: voter
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  line: 510
  has: address voter = dao.getPriorDelegateKey(account, blockNumber);
  says: the voter is the member's delegate key at the snapshot block
  for:
  - evidence-1
  - justification
  - what
- id: challenge
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 472
  - 484
  has: _challengeResult(dao, proposalId);
  says: challengeBadNode judges the node with getBadNodeError and challenges the result
  for:
  - notes
- id: submit
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 256
  - 278
  has: == BadNodeError.OK,
  says: submitting a result recovers the reporter and requires the last node to pass getBadNodeError
  for:
  - what
- id: lastnode
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 264
  - 266
  has: require(nbMembers - 1 == result.index, "index:member_count mismatch");
  says: the last node is the member at index nbMembers-1
  for:
  - notes
- id: start
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 354
  - 359
  has: require(bank.balanceOf(memberAddr, UNITS) > 0, "noActiveMember");
  says: starting a vote recovers the proposer and requires voting units
  for:
  - what
- id: ozrevert
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 67
  - 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the library reverts when ecrecover returns no address
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code; a delegation still recovers
  for:
  - action
  - what
- id: admin-fail
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 140
  - 148
  has: vote.forceFailed = true;
  says: the owner's only function marks a vote failed
  for:
  - notes
- id: no-proxy
  storage: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation slot is set
  for:
  - notes
- id: no-upgrade
  selector: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - notes
- id: no-upgrade2
  selector: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - notes
- id: acl
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: inverseAdapters(address)(bytes32,uint256)
  args:
  - '0xdc6b27afa6a6fa844102f2819c8c053c0bf9b4b8'
  is:
  - '0xb5d1b10526b91c1951e75295138b32c80917c8ba0b96f19926ef2008a82b6511'
  - 3
  says: the ManagingContract holds the replace-adapter and submit-proposal flags
  for:
  - notes
- id: gas-all
  bytecode: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  has: 6020604051602081039080840390855afa
  says: the recovery forwards all gas, so no fixed amount fails with nobody migrating
  for:
  - notes
- id: no-1271
  bytecode: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  has: 1626ba7e
  absent: true
  says: the contract has no ERC-1271 selector
  for:
  - notes
- id: threshold
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getConfiguration(bytes32)(uint256)
  args:
  - '0x7781b80638de1bad375fa02f17b809bb0037ecfaca3f762ca34d55e5b2968732'
  is: 10
  says: the fallback threshold is 10
  for:
  - notes
- id: fallback
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 370
  - 378
  has: fallbackVotesCount >
  says: the fallback needs more requests than members times 100 over the threshold
  for:
  - notes
- id: request
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 590
  - 593
  has: votes[address(dao)][proposalId].fallbackVotes[msg.sender] == false
  says: each member can request a fallback once
  for:
  - notes
- id: owner-nonce
  nonce: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  is: 764
  says: the owner's account has sent 764 transactions in total
  for:
  - evidence-3
- id: owner-nonce-old
  nonce: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  at: 15669501
  is: 764
  says: the owner's account had sent 764 transactions by block 15,669,501
  for:
  - evidence-3
- id: owner-code
  code: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  is: empty
  says: the owner is an account without code at the block
  for:
  - action
  - evidence-3
- id: member1
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getMemberAddress(uint256)(address)
  args:
  - 1
  is: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  says: member 1 is the contract's owner
  for:
  - evidence-2
  - justification
  - what
- id: r-reporter-active
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 256
  - 262
  has: require(isActiveMember(dao, memberAddr), "not active member");
  says: submitVoteResult requires the recovered reporter to be an active member
  for:
  - justification
  - what
- id: r-active-member
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: MemberGuard.sol
  lines:
  - 49
  - 61
  has: return BankExtension(bankAddress).balanceOf(memberAddr, UNITS) > 0;
  says: an active member is an account whose UNITS balance is above zero
  for:
  - what
- id: r-units-owner
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: balanceOf(address,address)(uint160)
  args:
  - '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  - '0x00000000000000000000000000000000000ff1ce'
  is: 1
  says: the owner holds one voting unit
  for:
  - notes
- id: r-units-total
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: balanceOf(address,address)(uint160)
  args:
  - '0x000000000000000000000000000000000000babe'
  - '0x00000000000000000000000000000000000ff1ce'
  is: 1
  says: the total voting units are one, all held by the owner
  for:
  - notes
- id: r-units-f44e
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: balanceOf(address,address)(uint160)
  args:
  - '0xF44e53E7474588494B3BeC75898278050d99a8Ce'
  - '0x00000000000000000000000000000000000ff1ce'
  is: 0
  says: the second member holds no voting units
  for:
  - what
- id: r-delegate-owner
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getPriorDelegateKey(address,uint256)(address)
  args:
  - '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  - 26438998
  is: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  says: the owner's delegate key at a prior block is the owner itself
  for:
  - evidence-2
  - justification
  - what
- id: r-member0
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getMemberAddress(uint256)(address)
  args:
  - 0
  is: '0xf44e53e7474588494b3bec75898278050d99a8ce'
  says: member index 0 is 0xF44e...
  for:
  - notes
- id: r-member1
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getMemberAddress(uint256)(address)
  args:
  - 1
  is: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  says: member index 1, the last node, is the owner
  for:
  - notes
- id: r-nbmembers
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: getPriorAmount(address,address,uint256)(uint256)
  args:
  - '0x000000000000000000000000000000000000babe'
  - '0x00000000000000000000000000000000DeCAfBAd'
  - 26438998
  is: 2
  says: the member count at the snapshot is two, so the last node index is 1
  for:
  - notes
- id: r-isactive-owner
  call: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: isActiveMember(address,address)(bool)
  args:
  - '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  - '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  is: true
  says: the owner is an active member
  for:
  - notes
- id: r-isactive-f44e
  call: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: isActiveMember(address,address)(bool)
  args:
  - '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  - '0xf44e53e7474588494b3bec75898278050d99a8ce'
  is: false
  says: the second member is not an active member
  for:
  - notes
- id: r-voting-acl
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: inverseAdapters(address)(bytes32,uint256)
  args:
  - '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  is:
  - '0x0e49311626a26ba5be58a3b13d239908e80ce0dffdd5c50bf1d9c82ff35d1ab3'
  - 0
  says: the voting adapter's registered DAO ACL is zero, with no flags set
  for:
  - notes
- id: r-submit-denied
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: submitProposal(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  reverts_with: accessDenied
  says: a call from the voting adapter to the DAO's submitProposal reverts accessDenied
  for:
  - notes
- id: r-challenge-submit
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  line: 693
  has: dao.submitProposal(challengeProposalId);
  says: _challengeResult submits the challenge proposal through the DAO, which needs SUBMIT_PROPOSAL access
  for:
  - notes
- id: r-dao-submit
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: DaoRegistry.sol
  line: 456
  has: hasAccess(this, AclFlag.SUBMIT_PROPOSAL)
  says: DaoRegistry.submitProposal requires the caller to hold the SUBMIT_PROPOSAL ACL flag
  for:
  - notes
- id: r-dao-replace
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: DaoRegistry.sol
  line: 324
  has: hasAccess(this, AclFlag.REPLACE_ADAPTER)
  says: DaoRegistry.replaceAdapter requires the caller to hold the REPLACE_ADAPTER ACL flag
  for:
  - action
  - evidence-3
- id: r-managing-acl
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: inverseAdapters(address)(bytes32,uint256)
  args:
  - '0xDC6B27aFA6a6Fa844102F2819c8C053c0BF9b4B8'
  is:
  - '0xb5d1b10526b91c1951e75295138b32c80917c8ba0b96f19926ef2008a82b6511'
  - 3
  says: the ManagingContract holds REPLACE_ADAPTER and SUBMIT_PROPOSAL on the DAO
  for:
  - action
  - evidence-3
- id: r-managing-submit
  source: '0xdc6b27afa6a6fa844102f2819c8c053c0bf9b4b8'
  file: Managing.sol
  line: 89
  has: dao.submitProposal(proposalId);
  says: the ManagingContract submits a proposal to the DAO
  for:
  - action
  - evidence-3
- id: r-managing-replace
  source: '0xdc6b27afa6a6fa844102f2819c8c053c0bf9b4b8'
  file: Managing.sol
  line: 139
  has: dao.replaceAdapter(
  says: the ManagingContract's processProposal calls dao.replaceAdapter after the vote passes
  for:
  - action
  - evidence-3
- id: r-state-ready
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: state()(uint8)
  is: 1
  says: the DAO is in READY state, not CREATION
  for:
  - notes
- id: r-owner-code
  code: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: r-owner-nonce
  nonce: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  is: 764
  says: the owner's account has sent 764 transactions in total
  for:
  - notes
- id: r-owner-nonce-old
  nonce: '0xc24f4dd1fbdb58933a8c227235abb80a9560c536'
  at: 15669501
  is: 764
  says: the owner's account had sent 764 transactions by block 15,669,501
  for:
  - notes
- id: r-no-1271
  bytecode: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: r-gas-all
  bytecode: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  has: 6020604051602081039080840390855afa
  says: the recovery forwards all remaining gas to ecrecover
  for:
  - notes
- id: r-fallback-threshold
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getConfiguration(bytes32)(uint256)
  args:
  - '0x7781b80638de1bad375fa02f17b809bb0037ecfaca3f762ca34d55e5b2968732'
  is: 10
  says: the fallback threshold is 10
  for:
  - notes
- id: r-fallback-cond
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 370
  - 378
  has: fallbackVotesCount >
  says: fallback voting starts only above members times 100 over the threshold
  for:
  - notes
- id: r-fallback-request
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 590
  - 595
  has: votes[address(dao)][proposalId].fallbackVotes[msg.sender] == false
  says: each member can request a fallback once
  for:
  - notes
- id: r-dao-voting
  call: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  fn: getAdapterAddress(bytes32)(address)
  args:
  - '0x0e49311626a26ba5be58a3b13d239908e80ce0dffdd5c50bf1d9c82ff35d1ab3'
  is: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  says: the DAO registers this contract as its voting adapter
  for:
  - notes
- id: r-oz-revert
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 67
  - 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns no address
  for:
  - notes
- id: r-recover
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  line: 727
  has: return ECDSA.recover(voteHash, sig) == voter;
  says: _hasVoted recovers the vote signature with ECDSA and compares it with the voter
  for:
  - notes
- id: r-voter
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  line: 510
  has: address voter = dao.getPriorDelegateKey(account, blockNumber);
  says: the voter is the member's delegate key at the snapshot
  for:
  - notes
- id: r-lastnode
  source: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  file: OffchainVoting.sol
  lines:
  - 264
  - 266
  has: require(nbMembers - 1 == result.index, "index:member_count mismatch");
  says: the submitted result's last node must be member index nbMembers - 1
  for:
  - notes
- id: r-bank-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  is: 0
  says: the DAO's bank holds no ETH
  for:
  - notes
- id: r-bank-tokens
  call: '0xfc7f5ebea5e811153fa7d3431d9c0ee8a21b8fa3'
  fn: nbTokens()(uint256)
  is: 0
  says: the DAO's bank has no external tokens
  for:
  - notes
- id: r-numcheckpoints
  storage: '0x9a9bcafe481f697299d66293fbccf6b02091ef01'
  slot: '0xd9a4bd12665cf5210cbf4aa741b8c3b58d2f90b0c37952ac750006ba6aba4422'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner has no delegate-key checkpoint, so its delegate key stays itself
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ce2ef99, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: not PQ-15 - submitVoteResult requires the reporter to be an active member (UNITS > 0)
    and only the owner holds UNITS (1 of 1), its delegate key is itself and the last node is member index 1 = the
    owner, so the reporter who relied on the vote signature is the signer itself; the holder''s own key stopping
    when it migrates is a migration notice (PQ-17), not PQ-15.; what-2 / justification: challenges already revert
    at the block - _challengeResult calls dao.submitProposal from the voting adap (the card was edited after this
    answer)'
- who: reader-171, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: OffchainVotingContract (verified source, no proxy or upgrade) is the voting adapter of DAO
    0x9a9bcafe. It recovers vote and proposal signatures with ECDSA against the member''s stored delegate key (getPriorDelegateKey);
    only the owner 0xc24f4dd1 holds UNITS (1 of 1), its delegate key is itself, and the second member holds 0, so
    the reporter and the only voter are the same account. PQ-17 rotate-signer-before-migrating, migration notice,
    INFORMATIONAL, liveness: if the owner''s account takes real code its signatures stop recovering and voting stops
    (a delegation still recovers); the DAO''s bank holds 0 ETH and no tokens. Corrected per refuter: (1) pattern
    PQ-15 to PQ-17, since no other party relies on the signature; (2) challenges already revert at the block (adapter
    DAO ACL 0, dao.submitProposal accessDenied), so that claim is removed; (3) ''no update path'' replaced by the
    live ManagingContract (acl 3) replacing the voting adapter by proposal, so INFORMATIONAL not MEDIUM; (4) What
    happens and Evidence now state the dormancy (no recovery since block 15,669,501, owner nonce 764 unchanged,
    live owner). Fix: replace the voting adapter by proposal before the owner''s account takes real code. Confirmed
    (source), candidate (open question on other DAOs registering this adapter).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the adapter recovers votes and proposals with ECDSA against the member's delegate key, the owner holds the only UNITS (1 of 1) with itself as delegate, the path is dormant with a live owner, and the ManagingContract can replace the adapter by proposal."
  claims: "81c9b5297d7bccaa5544057b54f826c0d61870c72e4c1b35e8e4f2a4eca29b1e"
related: []
---

## What happens

The voting adapter recovers vote and proposal signatures with ECDSA against the member's stored delegate key. Only the owner holds voting units (1 of 1) and its delegate key is itself. If its account takes real code, its signatures stop recovering and voting stops; a delegation keeps working.

## Evidence

- [OffchainVotingContract](https://etherscan.io/address/0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e#code) recovers each vote with ECDSA and compares it with the member's delegate key at the snapshot.
- [The DAO](https://etherscan.io/address/0x9a9bcafe481f697299d66293fbccf6b02091ef01) registers this contract as its voting adapter; only the owner holds a voting unit, and its delegate key is itself.
- [The contract](https://etherscan.io/address/0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e) is dormant since block 15,669,501, the owner's key is live, and the DAO's ManagingContract can replace this adapter by proposal.

## Reviewer notes

### Mechanism

Voting adapter of DAO 0x9a9bcafe. startNewVotingForProposal (called by the DAO through submitProposal) recovers the proposer from proposal.sig and requires its delegate key to hold UNITS (lines 353-359). submitVoteResult recovers the reporter from rootSig, requires an active member (lines 256-262) and the last node at index nbMembers-1 (lines 264-266), then getBadNodeError calls _hasVoted: ECDSA.recover(voteHash, sig) == voter = dao.getPriorDelegateKey(account, blockNumber) (lines 510, 727); ECDSA.recover reverts when ecrecover returns address(0) (ECDSA.sol 67-68). The owner 0xc24f4dd1 holds the only UNITS (1 of 1), its delegate key is itself and the second member holds 0, so reporter and voter are the same account. Under EIP-8151 a signer with real code recovers nothing, so the owner's signatures fail and this DAO's voting stops (a delegation still recovers). Challenges already revert at the block: _challengeResult calls dao.submitProposal from this adapter whose DAO ACL is 0 (accessDenied). The contract is dormant since block 15,669,501 with a live owner; the ManagingContract (acl 3) can replace the voting adapter by proposal. The DAO's bank holds 0 ETH and no tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-15: the reporter must be an active member; only the owner holds UNITS (1 of 1), its delegate key is itself and the last node is member index 1 = the owner, so reporter and voter are the same account.
- Ruled out: Challenges: _challengeResult calls dao.submitProposal from this adapter, whose DAO ACL is 0 (no SUBMIT_PROPOSAL), so a successful challenge already reverts accessDenied at the block.
- Ruled out: A direct vote: the fallback VotingContract needs more than 20 requests with two members and one per member, so it never activates; requestFallback and adminFailProposal do not record votes.
- Ruled out: An update path: the DAO's ManagingContract holds REPLACE_ADAPTER|SUBMIT_PROPOSAL (acl 3) and calls dao.replaceAdapter, so the sole unit holder can replace this adapter before migrating; updateDelegateKey writes the delegate key.
- Ruled out: Dormancy: no recovery since block 15,669,501; the owner's nonce is 764 at block 15,669,501 and at the block, and it has no code, so a live owner could restart it.
- Ruled out: ERC-1271: _hasVoted only compares the ECDSA-recovered address with the voter; no ERC-1271 selector is in the bytecode.
- Ruled out: A fixed gas amount: the recovery forwards all gas, so the amended price does not break it.
- Ruled out: Funds: the DAO's bank holds 0 ETH and has no external tokens; the only voting unit belongs to the owner.

### Questions

- Whether any DAO other than 0x9a9bcafe registers this voting adapter: the adapter mapping is per DAO and the logs were not read; only 0x9a9bcafe is shown here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
