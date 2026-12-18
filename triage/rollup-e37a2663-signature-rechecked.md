---
id: rollup-e37a2663-signature-rechecked
format: 2
title: Aztec checkpoints can be voided by an attester moving to real code before proof
status: candidate
severity: HIGH
justification: "Attestations are checked again after a proposer relied on them; one attester with real code voids the checkpoint."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  name: "Rollup"
  project: aztec
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe37a2663cc9c119ba41572c40fab0bbb23a5402f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x1102471eb3378fee427121c9efcea452e4b6b75e"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ship a rollup version that checks attestations once, when a checkpoint is proposed, and move stake to it before the fork.
evidence_level: source
checks:
- id: propose-hash
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/ProposeLib.sol
  line: 309
  has: v.attestationsHash = keccak256(abi.encode(_attestations));
  says: propose keeps only a hash of the committee's attestations
  for:
  - what
  - evidence-2
- id: propose-proposer
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/ProposeLib.sol
  line: 259
  has: ValidatorSelectionLib.verifyProposer(
  says: at proposal the rollup verifies the proposer's own signature
  for:
  - evidence-2
- id: proof-recheck
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/EpochProofLib.sol
  line: 273
  has: return ValidatorSelectionLib.verifyAttestations(epoch, _attestations, checkpointLog.payloadDigest);
  says: the epoch proof checks the attestations of the last checkpoint
  for:
  - what
  - evidence-2
  - justification
- id: recover
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 375
  has: stack.reconstructedCommittee[i] = ECDSA.recover(_digest, v, r, s);
  says: verifyAttestations recovers each attestation with ECDSA
  for:
  - what
  - justification
- id: ecrecover
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the ecrecover precompile, with no ERC-1271 path
  for:
  - what
  - notes
- id: inv-recover
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 108
  has: (recovered,,) = ECDSA.tryRecover(digest, signature.v, signature.r, signature.s);
  says: an invalidation recovers the attestation it names
  for:
  - what
  - evidence-1
- id: inv-anyone
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 63
  has: Anyone can call this function to remove checkpoints with invalid attestations.
  says: the source documents invalidateBadAttestation as open to anyone
  for:
  - what
  - evidence-1
- id: inv-mismatch
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 111
  has: require(recovered != _committee[_invalidIndex], Errors.Rollup__AttestationsAreValid());
  says: the invalidation goes through when the recovered address is not the committee member
  for:
  - evidence-1
  - justification
- id: inv-prune
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 262
  has: rollupStore.tips = rollupStore.tips.updatePending(_checkpointNumber - 1);
  says: an invalidation removes the checkpoint and every pending one after it
  for:
  - what
  - evidence-1
- id: inv-external
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/RollupCore.sol
  line: 620
  has: ValidatorOperationsExtLib.invalidateBadAttestation(_checkpointNumber, _attestations, _committee, _invalidIndex);
  says: the rollup's invalidateBadAttestation runs the check in a linked library
  for:
  - evidence-1
  - notes
- id: reward
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/RewardLib.sol
  line: 274
  has: rewardStorage.sequencerRewards[v.sequencer] += toSequencer;
  says: a checkpoint's proposer is credited its reward and fees when the epoch is proven
  for:
  - notes
  - whose
- id: project
  source: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 2
  has: Copyright 2024 Aztec Labs.
  says: the verified source names Aztec Labs
  for:
  - project
- id: attesters
  call: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  fn: getActiveAttesterCount()(uint256)
  is: "3525"
  says: 3,525 active attesters at the block
  for:
  - evidence-3
  - notes
- id: pending
  call: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  fn: getPendingCheckpointNumber()(uint256)
  is: "59861"
  says: the pending chain reaches checkpoint 59,861
  for:
  - evidence-3
- id: proven
  call: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  fn: getProvenCheckpointNumber()(uint256)
  is: "59836"
  says: the proven chain reaches checkpoint 59,836, so 25 checkpoints wait for a proof
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Anthropic Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A proposer posts a checkpoint with the committee's signed attestations, and the rollup keeps only their hash. They are recovered later, at the epoch proof or by anyone's invalidation call. If an attester's account has real code by then, its signature fails and the checkpoint is removed.

## Evidence

- [invalidateBadAttestation](https://etherscan.io/address/0xe37a2663cc9c119ba41572c40fab0bbb23a5402f#code) removes a pending checkpoint and those after it when one attestation does not recover to its committee member.
- [propose](https://etherscan.io/address/0xe37a2663cc9c119ba41572c40fab0bbb23a5402f#code) checks only the proposer's own signature and stores a hash of the attestations; the epoch proof recovers them again.
- [The rollup](https://etherscan.io/address/0xe37a2663cc9c119ba41572c40fab0bbb23a5402f) has 3,525 active attesters, and 25 checkpoints wait for a proof at the block.

## Reviewer notes

### Mechanism

propose (ProposeLib) verifies the proposer's signature (line 259) and stores keccak256 of the attestations (line 309); the attesters' signatures are not recovered then. The epoch proof calls verifyAttestations for the last checkpoint (EpochProofLib line 273), which recovers each one with ECDSA.recover (ValidatorSelectionLib line 375) and reverts on a mismatch. Before the proof, anyone may call invalidateBadAttestation (RollupCore line 620, through a linked library): it recovers the named attestation with tryRecover (InvalidateLib line 108) and, if the result is not the committee member (line 111), rolls the pending tip back to the checkpoint before it (line 262). Under EIP-8151 an attester whose account has real code recovers to nothing, so a checkpoint its signature helped pass, which the proposer built and published in good faith, is removed, and the proposer's reward and fees, credited only when the epoch is proven (RewardLib line 274), are lost. The proposer cannot vouch for another account, and an attester who migrates gains from the failure. An EIP-7702 delegation keeps recovery working.

### Checks

- Header facts: this address alone, at block 26,650,000.
- Scan: the rollup reaches ECDSA through linked external libraries (DELEGATECALL to fixed addresses); not a row of review/ under this pattern. Its PQ-5, PQ-8 and PQ-17 cards cover other issues.
- Ruled out: an attester taking back its attestation without migrating: invalidation needs a signature that does not recover to the committee member, which a key holder without code cannot produce for an attestation already made.
- Ruled out as cards: Rollup 0x91ff8bbd (25 attesters, last proposal at block 26,539,019) and Rollup 0xae2001f7 (no attesters, nothing pending) cannot fill a 48-member committee, so neither takes new checkpoints.
- No CheckpointInvalidated event in this rollup's logs from block 26,400,000 to the block.

### Questions

- Whether staking an attester is open to anyone, and whether the nodes' slashing votes also punish the proposer of an invalidated checkpoint: both decide how much the proposer loses.
- How Aztec governance would move stake to a rollup version that checks attestations once.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged for discover task #3460.
