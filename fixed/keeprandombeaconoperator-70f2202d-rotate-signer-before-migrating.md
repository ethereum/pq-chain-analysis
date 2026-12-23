---
id: keeprandombeaconoperator-70f2202d-rotate-signer-before-migrating
format: 2
title: Random beacon groups fail to form if members move accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if selected members move their accounts to real code; each new selection picks its members
  anew.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  name: KeepRandomBeaconOperator
  code: verified
  code_url: https://etherscan.io/address/0x70f2202d85a4f0cad36e978976f84e982920a624#code
  copies: 2
  family: c50bddbefe72d6aa374c7a384cfd2ffb
value:
  usd: 6636
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop submitting tickets here from an operator account before moving it to real code; it could not sign the
  group result.
evidence_level: source
checks:
- id: ecdsa
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  line: 91
  has: address recoveredAddress = resultHash.toEthSignedMessageHash().recover(current);
  says: each DKG result signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  line: 93
  has: require(members[signingMemberIndices[i] - 1] == recoveredAddress, "Invalid signature");
  says: the recovered address must be the selected member at the given index
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/libraries/operator/DKGResultVerification.sol
  line: 80
  has: require(signaturesCount >= self.signatureThreshold, "Too few signatures");
  says: at least signatureThreshold signatures are required
  for:
  - evidence-1
  - what
- id: thr48
  storage: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  slot: 24
  is: 48
  says: signatureThreshold is 48 (of a group of 64)
  for:
  - evidence-1
  - what
- id: oz
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: openzeppelin-solidity/contracts/cryptography/ECDSA.sol
  line: 66
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover precompile, with no ERC-1271 path
  for:
  - what
- id: members
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  line: 333
  has: address[] memory members = selectedParticipants();
  says: the trusted members are the participants selected in the current group selection
  for:
  - justification
  - what
- id: tickets
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 292
  - 296
  has: msg.sender, address(this)
  says: operators enter a selection by submitting tickets from their own address with eligible stake
  for:
  - action
  - justification
- id: genesis
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 143
  - 153
  has: function genesis() public payable {
  says: anyone can start a new group selection once no group is active
  for:
  - what
- id: possible
  call: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  fn: isGroupSelectionPossible()(bool)
  is: true
  says: a new group selection may start at the block
  for:
  - what
- id: inprog
  storage: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  slot: 6
  is: 0
  says: no group selection is in progress
  for:
  - evidence-2
  - what
- id: notickets
  call: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  fn: selectedParticipants()(address[])
  reverts_with: Not enough tickets submitted
  says: no tickets are submitted at the block
  for:
  - what
- id: lastsel
  storage: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  slot: 5
  is: 10092040
  says: the last group selection started at block 10,092,040
  for:
  - evidence-2
- id: g2reg
  storage: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c402'
  is: 10092198
  says: the third and last group was registered at block 10,092,198
  for:
  - evidence-2
- id: activetime
  storage: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  slot: 11
  is: 80640
  says: groups stay active 80,640 blocks after registration
  for:
  - evidence-2
- id: withdraw
  source: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  file: solidity/contracts/KeepRandomBeaconOperator.sol
  lines:
  - 663
  - 666
  has: stakingContract.beneficiaryOf(operator).call.value(accumulatedRewards)
  says: the ETH held is group member rewards paid to the operators' beneficiaries
  for:
  - whose
- id: reward0
  call: '0x70f2202d85a4f0cad36e978976f84e982920a624'
  fn: getGroupMemberRewards(bytes)(uint256)
  args:
  - '0x2e490c9c6d822341a23a2c37c203cff8530345ce59c8f3d218cd7f2a21bf5ac51c3ed77e1f7e756a517ec62b259c274b21a4111e6f09ce1c207d7aa9e3144591081d6f6a60b6417e0522ea8316b2320ac68bd7dc2daff8aaf72d25e4865341c92bf2273997a8b44c4fdb1098f2ccccd38ec3a36aa4c327abf779b9351344d827'
  is: 38814114040798597
  says: the first group's members each have about 0.039 ETH of rewards accrued
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-70f2202d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The Keep random beacon operator forms a signing
    group only when 48 of 64 selected members sign the DKG result with plain ecrecover, with no ERC-1271 path; a
    member whose account takes real code can no longer sign. The reader checked the choice against PQ-15: the members''
    signatures are checked in the same submitDkgResult call that uses them, and no payout or penalty rests on a
    held signature, so patterns.md puts it outside PQ-15. Dormant since block 10,092,040 but restartable: a simulated
    genesis() with 0.06 ETH succeeds. The 3.677 ETH is members'' unwithdrawn rewards (users), withdrawn without
    a signature. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DKGResultVerification.sol:91-93 requires ECDSA recovery of each selected member, threshold 48 (slot 24); no selection in progress, genesis reopens it (isGroupSelectionPossible true)"
  claims: "fd4d15992614b7e39ab3473e29ab4c7e4155d0e5a1088cd33814deb45d581249"
related: []
---

## What happens

This random beacon operator forms a signing group only when at least 48 of the 64 selected members sign the group's key with ECDSA. No selection runs at the block; one can be started again. A member whose account has real code cannot sign; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x70f2202d85a4f0cad36e978976f84e982920a624#code) recovers each signature with ECDSA and requires the selected member at its index; 48 are needed.
- [State](https://etherscan.io/address/0x70f2202d85a4f0cad36e978976f84e982920a624#readContract): the last selection started at block 10,092,040, the last group formed at 10,092,198; groups stay active 80,640 blocks.

## Reviewer notes

### Mechanism

submitDkgResult (KeepRandomBeaconOperator.sol lines 326-350) takes the members from selectedParticipants(), the ticket submitters of the current group selection, and calls DKGResultVerification.verify (lines 47-95). verify recovers each 65-byte signature over the result hash with OpenZeppelin ECDSA (plain ecrecover, line 66 of ECDSA.sol) and requires it to equal members[index-1] (line 93); at least signatureThreshold = 48 signatures (storage slot 24, constructor line 213). Members enter by submitTicket (lines 292-297) as msg.sender with eligible stake, so the trusted set is replaced at every selection. At block 26,438,999 no selection is in progress (slot 6 is 0, no tickets, selectedParticipants reverts); the last started at block 10,092,040 and the three groups registered up to block 10,092,198 are past their 80,640-block active time. genesis() (lines 143-153) is public and starts a new selection once no group is active, with a fee of at least 0.0522 ETH; a service contract can also call createGroup. The registry still lists this operator contract as approved (status 1).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signature checked again after others relied on it: the members' signatures are first checked on chain in the same submitDkgResult call that uses them; nothing is paid or punished on a failed submission, and a member that migrates is no worse than a member that does not sign, which it can already do.
- Ruled out: an ERC-1271 path for members with code: verify and OpenZeppelin ECDSA.recover have none (DKGResultVerification.sol lines 87-94, ECDSA.sol line 66).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover through OpenZeppelin ECDSA with all gas forwarded.
- Ruled out: the ETH held (about 3.68 ETH) is unwithdrawn group member rewards; withdrawGroupMemberRewards (lines 663-670) pays operators' beneficiaries without any signature, so it is not at stake here.
- Ruled out: relay entries are BLS-signed by the group key and use no ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
