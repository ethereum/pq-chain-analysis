---
id: governorbravodelegator-408ed635-forged-delegation-treasury
format: 2
title: Forged Uniswap delegations pass proposals that move the treasury
status: confirmed
severity: MEDIUM
justification: A forged delegation passes any proposal and moves the timelock's UNI; the fix is a governor upgrade through governance.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  name: GovernorBravoDelegator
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
  usd: 1029303831
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the governor, by a vote, to count UNI locked in a new vote escrow that takes no ECDSA signatures, not UNI's own votes."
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
  - notes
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
  says: one delegate held 15,001,041 votes at the block
  for:
  - what
  - notes
- id: top2
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x465f39229c30d8171c540a9411d1b6bd894f8aa3"
  is: 14986054404196080000000000
  says: a second delegate held 14,986,054 votes
  for:
  - what
  - notes
- id: top3
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x53689948444cfd03d2ad77266b05e61b8eed3132"
  is: 9002692824705263302625717
  says: a third delegate held 9,002,693 votes
  for:
  - what
  - notes
- id: top4
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x6d714455d4b28595d4085aa7c8e4f499492875c3"
  is: 8007589795165787805339870
  says: a fourth delegate held 8,007,590 votes
  for:
  - what
  - notes
- id: code1
  code: "0x11da8ae234edd16b135edc47e5d9becc8717ecdc"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: code2
  code: "0x465f39229c30d8171c540a9411d1b6bd894f8aa3"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: code3
  code: "0x53689948444cfd03d2ad77266b05e61b8eed3132"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: code4
  code: "0x6d714455d4b28595d4085aa7c8e4f499492875c3"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: dadmin
  call: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  fn: admin()(address)
  is: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  says: the delegator's admin, the only caller of _setImplementation, is the timelock, so a new implementation needs a passed proposal
  for:
  - justification
  - action
  - notes
- id: tl-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  is: 237652245462629109
  says: the timelock holds 0.2377 ETH
  for:
  - whose
  - notes
- id: tl-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  is: 1002280283
  says: the timelock holds 1,002.28 USDT
  for:
  - whose
  - notes
- id: tl-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  is: 135383008
  says: the timelock holds 135.38 USDC
  for:
  - whose
  - notes
- id: ethprice
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: latestAnswer()(int256)
  is: 144219255059
  says: the ETH / USD feed answers 1,442.19 at the block
  for:
  - notes
- id: cancel
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  line: 159
  has: 'require(msg.sender == proposal.proposer || uni.getPriorVotes(proposal.proposer, sub256(block.number, 1)) < proposalThreshold, "GovernorBravo::cancel: proposer above threshold");'
  says: a proposal is cancelled by its proposer, or by anyone once the proposer's votes fall below the threshold
  for:
  - notes
- id: impl
  call: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  fn: implementation()(address)
  is: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  says: the delegator runs the Bravo implementation 0x53a328f4
  for:
  - notes
- id: qconst
  source: "0x53a328f4086d7c0f1fa19e594c9b842125263026"
  file: contracts/GovernorBravoDelegate.sol
  line: 30
  has: uint public constant quorumVotes = 40000000e18;
  says: the quorum is a constant in the implementation code
  for:
  - notes
- id: nonce1
  nonce: "0x11da8ae234edd16b135edc47e5d9becc8717ecdc"
  min: 1
  says: that delegate has sent a transaction, so its public key is on chain
  for:
  - what
  - notes
- id: nonce2
  nonce: "0x465f39229c30d8171c540a9411d1b6bd894f8aa3"
  min: 1
  says: that delegate has sent a transaction, so its public key is on chain
  for:
  - what
  - notes
- id: nonce3
  nonce: "0x53689948444cfd03d2ad77266b05e61b8eed3132"
  min: 1
  says: that delegate has sent a transaction, so its public key is on chain
  for:
  - what
  - notes
- id: nonce4
  nonce: "0x6d714455d4b28595d4085aa7c8e4f499492875c3"
  min: 1
  says: that delegate has sent a transaction, so its public key is on chain
  for:
  - what
  - notes
- id: fix-upgrade
  call: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  data: "0xbb913f410000000000000000000000000000000000000000000000000000000000000abc"
  from: "0x1a9c8182c09f50c8318d769245bea52c32be35bc"
  is: "0x"
  says: "called by the timelock, a change of the governor implementation succeeds"
  for: [action, justification, notes]
- id: fix-other
  call: "0x408ed6354d4973f66138c91495f2f2fcbd8724c3"
  data: "0xbb913f410000000000000000000000000000000000000000000000000000000000000abc"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same call from another account is refused"
  for: [action, notes]
- id: uni-fixed
  selector: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "upgradeTo(address)"
  absent: true
  says: "UNI has no upgrade function, so its delegateBySig stays as it is"
  for: [action, notes]
- id: uni-slot
  storage: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "nor does it name an implementation: it is no proxy"
  for: [action, notes]
sources:
- who: skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c, Claude
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the signed vote and the token''s signed delegation recover with ecrecover only, the quorum arithmetic holds (top3 38,989,788 under 40M, top4 46,997,378 over), and the escrow is the timelock''s UNI at the feed''s 3.92491979.'
  claims: 705a542df039229778c3d8bfddcb81fede7a86ee57a19e627b6da88892b460a7
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (239-245) and Uni delegateBySig (442-450) use ecrecover only; top1-top4 sum 46,997,378 > 40M quorum; timelock admin is the governor; escrow sum 1,029,303,831 recomputes"
  claims: "aec207de379a43fc0afedb15ca03390651ad6b00953622668003cc61cdd572a1"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix, the timelock (the delegator's admin) installing a new governor implementation, is read and simulated (dadmin, fix-upgrade; refused for others). usd 1.03B matches the UNI price and feeds."
  claims: "69d766418b86fe9ccdbb5797300f7da82928b6c8027eca8653d0f0582fe0d7d4"
related:
- governorbravodelegator-408ed635-signed-shortcut-lost
---

## What happens

The governor counts a ballot the delegate sends or one signed with ECDSA, and the token moves voting power on a signed message the same way. Forged keys of four delegates reach the quorum, so a proposal passes unless more votes oppose it, and then moves the timelock's 262,247,996 UNI after 48 hours.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x53a328f4086d7c0f1fa19e594c9b842125263026#code) recovers the voter with ecrecover; [delegateBySig](https://etherscan.io/address/0x1f9840a85d5aF5bf1D1762F925BDADdC4201F984#code) moves voting power on a signed message; the timelock answers to the governor alone.

## Reviewer notes

### Mechanism

The delegator forwards to the Bravo implementation 0x53a328f4. castVoteBySig (239-246) recovers the signatory with ecrecover, and castVoteInternal (255-262) records the receipt with the signatory's votes at the proposal's start block (uni.getPriorVotes, 261). propose (74-92) needs getPriorVotes above 1,000,000 UNI (77). state (194-213) defeats a proposal unless forVotes reaches quorumVotes (203-204); queue (121-134) hands the passed proposal to the timelock, execute (141-146) runs it through timelock.executeTransaction, and the timelock (Timelock.sol 267-292) calls the target only for its admin, the governor, after 172,800 seconds (tldelay).

The second signature path is the token: delegateBySig (Uni.sol 442-451) recovers the holder with ecrecover and _delegate moves their whole voting power to the delegatee the signature names.

A proposal passes when its votes for reach 40,000,000 (qvotes) and exceed the votes against; its proposer needs more than 1,000,000 votes (pthresh). Four delegates, each an account without code, held 15,001,041, 14,986,054, 9,002,693 and 8,007,590 votes at the block (top1-top4, code1-code4), and each has sent a transaction, so its public key is on chain (nonce1-nonce4): 46,997,378 together, above the quorum, and any one of them can propose. Forging those four keys passes a proposal that fewer votes oppose.

The escrow is what the timelock holds in ETH and priced tokens: 262,247,996.31 UNI at 3.92491979, 0.2377 ETH at 1,442.19 (tl-eth, ethprice), 1,002.28 USDT and 135.38 USDC (tl-usdt, tl-usdc): 1,029,303,831 dollars.

### Checks

- Header facts: this address alone, at block 26,630,000; admin() is the timelock.
- Ruled out: a guardian or veto: cancel (159) works for the proposer, or for anyone once the proposer's votes fall below the threshold, which a forged proposer avoids unless its delegators move first.
- Who can change the rules: the quorum is a code constant (qconst), the delegator runs that implementation (impl), and only its admin, the timelock (dadmin), installs a new one, so every fix passes through a proposal the forger also votes on. UNI can't be upgraded (uni-fixed, uni-slot), so its delegateBySig stays forgeable, and UNI's checkpoints don't show which votes a signature moved. So the new governor can't read votes from UNI. It can count UNI that holders lock in a new vote escrow, where ballots and delegations are direct calls or post-quantum signatures.
- The delegates come from the token's delegation history, each read back at the block.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: second reading (casparschwa): delegates' code and nonces, the delegator's admin and the full escrow read; question settled.
- 2026-12-28: the action no longer asks to upgrade UNI, which has no upgrade path; the timelock's upgrade of the governor simulated (#6124). MEDIUM kept.
- 2026-12-28: the action names the votes the new governor counts (#6194).
