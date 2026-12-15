---
id: governorbravodelegator-408ed635-forged-delegation-treasury
format: 2
title: Forged Uniswap delegations pass proposals that move the treasury
status: candidate
severity: MEDIUM
justification: A forged delegation passes any proposal and moves the timelock's UNI; the fix is a governor upgrade through governance.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  name: "GovernorBravoDelegator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x408ed6354d4973f66138c91495f2f2fcbd8724c3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
value:
  usd: 1029302350
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the governor and token to post-quantum signatures for votes and delegations before a CRQC can forge large delegate keys.
evidence_level: source
checks:
- id: sigvote
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 239
  - 245
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed ballot is counted for the address ecrecover returns, with no ERC-1271 step
  for:
  - what
  - evidence-1
  - justification
- id: directvote
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  line: 221
  has: function castVote(uint proposalId, uint8 support) external {
  says: the same act works by a direct call, so a migrated voter can still vote from their own address
  for:
  - action
- id: threshold
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  line: 77
  has: uni.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold
  says: a proposal needs voting power above the threshold, read from the token
  for:
  - what
- id: quorum
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 203
  - 204
  has: proposal.forVotes < quorumVotes
  says: a proposal fails unless votes for reach the quorum
  for:
  - what
- id: delegateby
  source: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  file: Uni.sol
  lines:
  - 442
  - 450
  has: address signatory = ecrecover(digest, v, r, s);
  says: the token's signed delegation recovers the holder with ECDSA and moves their votes to the delegatee the signature names
  for:
  - what
  - evidence-1
- id: call-sig-delegatesig
  selector: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token's runtime code carries the signed-delegation entry point
  for:
  - what
- id: queue
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 121
  - 134
  has: timelock.queueTransaction(target, value, signature, data, eta);
  says: a passed proposal is queued on the timelock by the governor
  for:
  - what
- id: execute
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  lines:
  - 141
  - 146
  has: timelock.executeTransaction.value(proposal.values[i])(proposal.targets[i], proposal.values[i], proposal.signatures[i], proposal.calldatas[i], proposal.eta);
  says: the governor executes the queued proposal through the timelock
  for:
  - what
- id: tlexec
  source: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  file: Timelock.sol
  lines:
  - 267
  - 286
  has: (bool success, bytes memory returnData) = target.call.value(value)(callData);
  says: the timelock releases value to a proposal's target once its delay has passed, only for its admin
  for:
  - what
- id: tladmin
  call: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  fn: admin()(address)
  is: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  says: the timelock's admin is the governor, so its whole balance answers to passed proposals
  for:
  - what
  - whose
- id: tldelay
  call: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  fn: delay()(uint256)
  is: 172800
  says: the timelock's delay is 48 hours
  for:
  - notes
- id: treasury
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: balanceOf(address)(uint256)
  args:
  - "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  is: 262247996305835021033106178
  says: the timelock holds 262,247,996.31 UNI, the treasury a forged delegation could steer
  for:
  - what
  - whose
- id: uniprice
  call: "0x553303d460ee0afb37edff9be42922d8ff63220e"
  data: "0xfeaf968c"
  is: "0x0000000000000000000000000000000000000000000000070000000000007097000000000000000000000000000000000000000000000000000000001764f3cb000000000000000000000000000000000000000000000000000000006b201dd7000000000000000000000000000000000000000000000000000000006b201de30000000000000000000000000000000000000000000000070000000000007097"
  says: the UNI / USD feed answers 3.92491979 at the block, which prices the escrow
  for:
  - notes
- id: qvotes
  call: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  fn: quorumVotes()(uint256)
  is: 40000000000000000000000000
  says: the quorum is 40,000,000 UNI of votes for
  for:
  - notes
- id: pthresh
  call: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  fn: proposalThreshold()(uint256)
  is: 1000000000000000000000000
  says: proposing needs 1,000,000 UNI of voting power
  for:
  - notes
- id: top1
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x11da8ae234edd16b135edc47e5d9becc8717ecdc"
  is: 15001041322203679221551644
  says: the largest delegate held 15,001,041 votes at the block
  for:
  - notes
- id: top2
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x465f39229c30d8171c540a9411d1b6bd894f8aa3"
  is: 14986054404196080000000000
  says: the second delegate held 14,986,054 votes
  for:
  - notes
- id: top3
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x53689948444cfd03d2ad77266b05e61b8eed3132"
  is: 9002692824705263302625717
  says: the third delegate held 9,002,693 votes
  for:
  - notes
- id: top4
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x6d714455d4b28595d4085aa7c8e4f499492875c3"
  is: 8007589795165787805339870
  says: the fourth delegate held 8,007,590 votes
  for:
  - notes
sources:
- who: "skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the signed vote and the token's signed delegation recover with ecrecover only, the quorum arithmetic holds (top3 38,989,788 under 40M, top4 46,997,378 over), and the escrow is the timelock's UNI at the feed's 3.92491979."
  claims: "705a542df039229778c3d8bfddcb81fede7a86ee57a19e627b6da88892b460a7"
related:
- governorbravodelegator-408ed635-signed-shortcut-lost
---

## What happens

The governor counts a ballot the delegate sends or one signed with ECDSA, and the token moves voting power on a signed message the same way. Forged delegate keys pass any proposal, and the governor then moves the timelock's 262,247,996 UNI, the DAO treasury, after its 48-hour delay.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x53a328f4086d7c0f1fa19e594c9b842125263026#code) recovers the voter with ecrecover; [delegateBySig](https://etherscan.io/address/0x1f9840a85d5aF5bf1D1762F925BDADdC4201F984#code) moves voting power on a signed message; the timelock answers to the governor alone.

## Reviewer notes

### Mechanism

The delegator 0x408ed635 forwards to the Bravo implementation 0x53a328f4, where the checks run. castVoteBySig (239-246) rebuilds the EIP-712 digest of (proposalId, support), recovers the signatory with ecrecover, and castVoteInternal (255-262) records the receipt with the signatory's votes at the proposal's start block (uni.getPriorVotes, 261). castVote (221) is the same act from the caller. propose (74-92) needs getPriorVotes above 1,000,000 UNI (77). state (194-213) defeats a proposal unless forVotes reaches quorumVotes (203-204); queue (121-134) hands the passed proposal to the timelock, execute (141-146) runs it through timelock.executeTransaction, and the timelock (Timelock.sol 267-292) calls the target only for its admin, the governor, after `delay` (172,800 seconds, tldelay).

The second signature path is the token: delegateBySig (Uni.sol 442-451) recovers the holder with ecrecover and _delegate moves their whole voting power to the delegatee the signature names, so forged holder keys build any delegation without holding the tokens.

A proposal passes with 40,000,000 votes for (qvotes) plus a proposer with 1,000,000 votes (pthresh). The largest delegations at the block were 15,001,041, 14,986,054, 9,002,693 and 8,007,590 votes (top1-top4; found by a DelegateVotesChanged scan of the token over the 2.63M blocks to the pinned block, then read back at the block). The three largest fall just short of the quorum; the four largest cross it, so forging four delegate keys plus one proposer key passes any proposal.

The escrow is the timelock's UNI (treasury), priced by the registry's UNI / USD feed (uniprice): 262,247,996.31 UNI at 3.92491979 is 1,029,302,350 dollars. The timelock also held 0.24 ETH, left out as immaterial.

### Checks

- Header facts: this address alone, at block 26,630,000; the scaffold read the name GovernorBravoDelegator from verified source, admin() = the timelock, and 0.01 ETH held.
- Ruled out: a veto or guardian: the Bravo source has no cancel authority beyond the proposer's own cancel; no one else stops a live proposal.
- Ruled out: copies: the dossier lists one address for this code.
- Who can change the rules: the voting constants live in the implementation's storage and a proposal through the governor itself can change them, which an attacker who forges the delegate keys also controls; the delegator's upgrade path is the open question below.

### Questions

- Who can upgrade the delegator's implementation (the EIP-1967-style slot the scaffold read as empty is not the delegator's storage layout): if the timelock controls it, the forged-delegation attacker controls the fix too.
- The UNI treasury's USD uses the registry's feed; no other pot the governor could reach was priced.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
