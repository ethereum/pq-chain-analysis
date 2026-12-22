---
id: keeprandombeaconoperator-df708431-rotate-signer-before-migrating
format: 2
title: Random beacon groups fail to form if selected members move accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if selected members move their accounts to real code; the submitter can call their accounts
  to vouch first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  name: KeepRandomBeaconOperator
  code: verified
  code_url: https://etherscan.io/address/0xdf708431162ba247ddae362d2c919e0fbafcf9de#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 30154
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell selected members to keep their operator accounts on EIP-7702 delegations, or to call a migrated member's
  account before submitting.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  line: 100
  has: address recoveredAddress = resultHash.toEthSignedMessageHash().recover(current);
  says: each DKG result signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  line: 101
  has: require(members[memberIndex - 1] == recoveredAddress, "Invalid signature");
  says: the recovered address must equal the selected member at that index
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  line: 82
  has: require(signaturesCount >= self.signatureThreshold, "Too few signatures");
  says: at least signatureThreshold signatures are required
  for:
  - evidence-1
  - what
- id: thr48
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: 24
  is: 48
  says: signatureThreshold is 48
  for:
  - evidence-1
  - what
- id: gsize64
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: groupSize()(uint256)
  is: 64
  says: the group size is 64
  for:
  - evidence-1
  - what
- id: oz
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: openzeppelin-solidity/contracts/cryptography/ECDSA.sol
  line: 66
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover precompile, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: members
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  line: 337
  has: address[] memory members = selectedParticipants();
  says: the trusted members are the participants selected in the current group selection
  for:
  - evidence-1
  - justification
  - what
- id: submit
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 339
  - 350
  has: groups.addGroup(groupPubKey);
  says: submitDkgResult verifies the signatures and registers the group in the same call
  for:
  - what
- id: tickets
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 296
  - 301
  has: msg.sender, address(this)
  says: operators enter a selection by submitting tickets from their own address with eligible stake
  for:
  - action
  - justification
- id: genesis
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 146
  - 158
  has: function genesis() public payable {
  says: genesis is the public entry that starts a group selection
  for:
  - notes
- id: genesis-revert
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: genesis()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'SafeMath: subtraction overflow'
  says: genesis reverts at the block with a subtraction overflow
  for:
  - notes
- id: create-group
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 236
  - 245
  has: function createGroup(uint256 _newEntry, address payable submitter) public payable onlyServiceContract {
  says: only a service contract can start a selection through createGroup
  for:
  - notes
- id: add-svc
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 218
  - 225
  has: registry.serviceContractUpgraderFor(address(this)) == msg.sender
  says: only the registry's service-contract upgrader can add a service contract
  for:
  - notes
- id: inprog
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: 6
  is: 0
  says: no group selection is in progress
  for:
  - evidence-2
  - what
- id: lastsel
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: 5
  is: 11234061
  says: the last group selection started at block 11,234,061
  for:
  - evidence-2
  - what
- id: g70reg
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c4d0'
  is: 11234218
  says: the last group was registered at block 11,234,218
  for:
  - evidence-2
  - what
- id: activetime
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: 11
  is: 80640
  says: groups stay active 80,640 blocks after registration
  for:
  - notes
- id: notickets
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: selectedParticipants()(address[])
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not enough tickets submitted
  says: no tickets are submitted at the block
  for:
  - what
- id: status
  call: '0x1a9589f56c969d6b0d3787ea02322476ead3fb05'
  fn: operatorContracts(address)(uint8)
  args:
  - '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  is: 2
  says: the registry lists the operator contract as disabled (status 2)
  for:
  - evidence-2
  - evidence-3
  - what
- id: reg-slot
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: 26
  is: '0x0000000000000000000000001a9589f56c969d6b0d3787ea02322476ead3fb05'
  says: the contract's registry is 0x1a9589f5
  for:
  - evidence-3
- id: upgrader
  call: '0x1a9589f56c969d6b0d3787ea02322476ead3fb05'
  fn: serviceContractUpgraderFor(address)(address)
  args:
  - '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  is: '0xB3726E69Da808A689F2607939a2D9E958724FC2A'
  says: the service-contract upgrader is the governance Safe 0xB3726E69
  for:
  - evidence-3
- id: safe-nonce
  nonce: '0xb3726e69da808a689f2607939a2d9e958724fc2a'
  min: 1
  says: the governance Safe has sent transactions and is live
  for:
  - notes
- id: svc-list
  storage: '0x50510e691c90ea098e3fdd23c311731bf394aafd'
  slot: 9
  is: 1
  says: the service contract's operator list holds one address
  for:
  - notes
- id: svc-elem
  storage: '0x50510e691c90ea098e3fdd23c311731bf394aafd'
  slot: '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af'
  is: '0x000000000000000000000000df708431162ba247ddae362d2c919e0fbafcf9de'
  says: that address is this operator contract
  for:
  - notes
- id: svc-refuse
  call: '0x50510e691c90ea098e3fdd23c311731bf394aafd'
  data: '0xefc4971f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Total number of groups must be greater than zero.
  says: the service contract's group count over approved operators is zero
  for:
  - notes
- id: svc-impl-slot
  storage: '0x50510e691c90ea098e3fdd23c311731bf394aafd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000009959798b95d00a3183d20fac298e4594e599eab'
  says: the service proxy runs implementation 0x09959798
  for:
  - notes
- id: svc-impl-sel
  bytecode: '0x09959798b95d00a3183d20fac298e4594e599eab'
  has: 6384d57689
  says: the service implementation calls isApprovedOperatorContract before counting groups
  for:
  - notes
- id: no-impl-slot
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-admin-slot
  storage: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-upgrade-sel
  selector: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - upgradeable
- id: not-upgradeable
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  line: 41
  has: The contract is not upgradeable.
  says: the source says the contract is not upgradeable
  for:
  - upgradeable
- id: withdraw
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 668
  - 674
  has: stakingContract.beneficiaryOf(operator).call.value(accumulatedRewards)
  says: withdrawGroupMemberRewards pays the rewards to the operator's staking beneficiary
  for:
  - whose
- id: reward0
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: getGroupMemberRewards(bytes)(uint256)
  args:
  - '0x18c488a50356411f188e9183f8393d9636f625ff7d2bca0047e5869cdf3550310b1abdd2ece476e5e587228d086ae2d545968797dc5a7ea913b20aad7e2a86842a355912d2b87e09ecdca97eeb8c47b7473a781c0d51b978eb8fb330e85e1d3c0a2e0c790adfcbc9ed20145f11997879a986a0942234ceefac6fe081e3adf2fb'
  is: 51166035970052065
  says: group 0's members each have 0.0512 ETH of rewards accrued
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  is: 16710095623535151394
  says: the contract holds 16.71 ETH at the block
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches; an EIP-7702
    delegation recovers
  for:
  - action
  - justification
  - what
- id: entry-progress
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: isEntryInProgress()(bool)
  is: true
  says: a relay entry request is still marked in progress
  for:
  - notes
- id: req-start
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: currentRequestStartBlock()(uint256)
  is: 11236033
  says: the pending relay request started at block 11,236,033
  for:
  - notes
- id: timeout-revert
  call: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  fn: reportRelayEntryTimeout()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Operator contract unapproved
  says: reportRelayEntryTimeout reverts because the staking contract requires an approved operator contract
  for:
  - notes
- id: safe-version
  call: '0xb3726e69da808a689f2607939a2d9e958724fc2a'
  fn: VERSION()(string)
  is: 1.1.1
  says: the service-contract upgrader is a Gnosis Safe (version 1.1.1)
  for:
  - evidence-3
- id: safe-threshold
  call: '0xb3726e69da808a689f2607939a2d9e958724fc2a'
  fn: getThreshold()(uint256)
  is: 2
  says: the governance Safe needs 2 signatures
  for:
  - notes
- id: reg-gov
  call: '0x1a9589f56c969d6b0d3787ea02322476ead3fb05'
  fn: governance()(address)
  is: '0xB3726E69Da808A689F2607939a2D9E958724FC2A'
  says: the registry's governance is the same Safe
  for:
  - evidence-3
- id: submitter
  source: '0xdf708431162ba247ddae362d2c919e0fbafcf9de'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  lines:
  - 60
  - 63
  has: members[submitterMemberIndex - 1] == msg.sender
  says: one selected member submits the group result and supplies the other members' signatures
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df708431, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is marked Fixed by: vouch, but the card has no unfixed; the DKG result signatures
    are submitted by a selected member (members[submitterMemberIndex-1] == msg.sender), so a migrated signer''s
    account cannot vouch in the submitter''s transaction and the submitter/group loses — the card should say unfixed:
    third-party and stay in findings/. (the card was edited after this answer)'
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KeepRandomBeaconOperator (verified source): submitDkgResult verifies each 65-byte DKG result signature
    with OpenZeppelin ECDSA against members[index-1], requiring 48 of 64 (slot 24), and one selected member submits
    it (members[submitterMemberIndex-1] == msg.sender, DKGResultVerification.sol lines 60-63). Migration notice
    PQ-17, INFORMATIONAL, liveness; the refuter agreed on all parts except the missing unfixed, which the first
    verify_card check then rejected as false because the submitter is itself a selected member (a signer): the amended
    vouch covers the card, since the submitter can call a migrated member''s account first so its code vouches in
    the same transaction, and an EIP-7702 delegation works. Removed unfixed and corrected the What happens, justification,
    action and ruled_out; submit ACCEPTED. State at the block: no selection in progress, no tickets, last selection
    block 11,234,061, last group 11,234,218, registry status 2 (disabled), genesis reverts, governance Safe 0xB3726E69
    can add a service contract that calls createGroup.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DKG result check recovers 48-of-64 selected members' ECDSA signatures and only a selected member can submit, so the amended vouch covers it; node state reads match."
  claims: "7d99d527c84112942c72671b641571efe084dfde942337def659e68d77aded97"
related: []
---

## What happens

Groups form on 48 of 64 selected members' ECDSA signatures; one selected member submits them. The submitter can call a migrated member's account first, so its code can vouch in the same transaction; an EIP-7702 delegation works. No selection runs; the registry lists it disabled.

## Evidence

- [verify](https://etherscan.io/address/0xdf708431162ba247ddae362d2c919e0fbafcf9de#code) recovers each DKG result signature with ECDSA and requires the selected member at its index; 48 of 64 are needed.
- [State](https://etherscan.io/address/0xdf708431162ba247ddae362d2c919e0fbafcf9de#readContract): the last selection started at block 11,234,061 and the last group formed at 11,234,218; no selection is in progress and the registry lists it disabled.
- [Registry](https://etherscan.io/address/0x1a9589f56c969d6b0d3787ea02322476ead3fb05#readContract) lists the operator contract as disabled and names the governance Safe as its service-contract upgrader.

## Reviewer notes

### Mechanism

submitDkgResult (KeepRandomBeaconOperator.sol lines 330-354) takes selectedParticipants() (line 337) and calls DKGResultVerification.verify (lines 49-103): one selected member submits the result (members[submitterMemberIndex-1] == msg.sender, lines 60-63) and each 65-byte signature over keccak256(groupPubKey, misbehaved) is recovered with OpenZeppelin ECDSA (plain ecrecover, ECDSA.sol line 66) and must equal members[index-1] (line 101); signatureThreshold is 48 of 64 (line 82; slot 24 is 48). Members enter by submitTicket (lines 296-301) with eligible stake, so each selection replaces the signer set. At the block no selection is in progress (slot 6 is 0), no tickets exist, the last selection started at block 11,234,061 (slot 5) and the last group at 11,234,218; groups stay active 80,640 blocks, so all are expired. genesis() reverts 'SafeMath: subtraction overflow': expireOldGroups leaves activeTerminatedGroups at length 1 while expiredGroupOffset becomes 71. The registry lists the contract as disabled (status 2), so the service contract 0x50510e69 refuses it; only the governance Safe 0xB3726E69 (serviceContractUpgraderFor) can add a service contract that calls createGroup (lines 236-245). Not upgradeable (line 41); the ETH held is unwithdrawn rewards paid to stakingContract.beneficiaryOf(operator) (lines 668-674). Under the amended EIP-8151 the submitter can call a migrated member's account first so its code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not PQ-15: the signatures are checked in the same submitDkgResult call that uses them; a failed submission reverts and pays or punishes nobody.
- Ruled out: the amended vouch covers it: the submitter is a selected member (a signer) and can call a migrated member's account first so its code vouches; no unfixed reason applies.
- Ruled out: no ERC-1271 path and no fixed gas amount: no 1626ba7e selector; plain ecrecover gets all gas (DKGResultVerification.sol lines 91-102, ECDSA.sol line 66).
- Ruled out: a proxy or upgrade: EIP-1967 slots are zero, no upgradeTo selector, and the source says the contract is not upgradeable.
- Ruled out: the ETH held (16.71 ETH): unwithdrawn rewards paid to the operators' beneficiaries without a signature (lines 668-674).
- Ruled out: the stuck request from block 11,236,033: reportRelayEntryTimeout reverts 'Operator contract unapproved'; sign() reverts 'Beacon is busy'.
- Ruled out: a closed path: genesis() reverts, but the governance Safe can add a service contract (lines 218-225) that calls createGroup (lines 236-245), so a live key can restart a selection.
- Ruled out: the service contract: it calls isApprovedOperatorContract (0x84d57689 in 0x09959798) and reverts 'Total number of groups must be greater than zero'.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
