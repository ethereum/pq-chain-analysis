---
id: validatoroperationsextlib-723be41f-signature-rechecked
format: 2
title: A migrating attester lets anyone drop the checkpoint it signed
status: confirmed
severity: MEDIUM
justification: A migrating attester lets anyone drop the checkpoint it signed; only the proposer's own fee is lost.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  name: ValidatorOperationsExtLib
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x723be41f7477a1129b516b150603fe745fee9e0e#code
  copies: 2
  family: ea14cf9bac7081402a9c0acaba29153b
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Have each attester's withdrawer exit it and stake a new key before that account takes real code; a null
  recovery still strands the epoch.
evidence_level: source
checks:
- id: recover
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 110
  has: (recovered,,) = ECDSA.tryRecover(digest, signature.v, signature.r, signature.s);
  says: the invalidation recovers the attestation's signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 113
  has: require(recovered != _committee[_invalidIndex], Errors.Rollup__AttestationsAreValid());
  says: a recovery that differs from the committee member invalidates the checkpoint
  for:
  - evidence-1
  - justification
  - what
- id: drop
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: src/core/libraries/rollup/InvalidateLib.sol
  line: 264
  has: rollupStore.tips = rollupStore.tips.updatePending(_checkpointNumber - 1);
  says: the pending tip goes back to the checkpoint before the invalid one
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: a recovery that returns nothing becomes address zero
  for:
  - action
  - evidence-3
  - what
- id: permissionless
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  data: '0xae895581000000000000000000000000000000000000000000000000000000000001c7f6000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x228ce7ec'
  says: an arbitrary caller reaches the checkpoint check, so invalidation has no access control
  for:
  - what
- id: rollup-calls
  bytecode: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  has: 73723be41f7477a1129b516b150603fe745fee9e0e90630a554ed4
  says: the rollup pushes this address and the library selector of invalidateBadAttestation
  for:
  - evidence-2
- id: attesters
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getActiveAttesterCount()(uint256)
  is: '0'
  says: no attester is active on the rollup at the block
  for:
  - what
- id: pending
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getPendingCheckpointNumber()(uint256)
  is: '116725'
  says: the pending tip is 116725
  for:
  - what
- id: proven
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getProvenCheckpointNumber()(uint256)
  is: '116725'
  says: the proven tip equals the pending tip, so no checkpoint is pending
  for:
  - what
- id: flush
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getAvailableValidatorFlushes()(uint256)
  is: '1'
  says: one validator flush is available to admit a new attester
  for:
  - notes
- id: deposit-open
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: src/core/libraries/rollup/ValidatorOperationsExtLib.sol
  lines:
  - 47
  - 58
  has: bool _moveWithLatestRollup ) external {
  says: deposit is an external function with no access control
  for:
  - notes
- id: project
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: src/core/libraries/rollup/ValidatorOperationsExtLib.sol
  line: 19
  has: '@author Aztec Labs'
  says: the verified source names Aztec Labs as the author
  for:
  - project
- id: canonical
  call: '0x3d6a1b00c830c5f278fc5dfb3f6ff0b74db6dfe0'
  fn: canonicalRollup()(address)
  is: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
  says: the reward distributor's canonical rollup is 0xe37a2663, not the one that runs this library
  for:
  - notes
- id: latest-no-lib
  bytecode: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
  has: 723be41f7477a1129b516b150603fe745fee9e0e
  absent: true
  says: the canonical rollup's code does not hold this library's address
  for:
  - notes
- id: fee
  source: '0x723be41f7477a1129b516b150603fe745fee9e0e'
  file: src/core/libraries/rollup/RewardLib.sol
  line: 245
  has: rewardStorage.sequencerRewards[v.sequencer] += toSequencer;
  says: the fee and reward go to the checkpoint's sequencer, the party at stake
  for:
  - whose
- id: no-proxy
  storage: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the rollup that runs this library has no EIP-1967 implementation slot, so no upgrade proxy
  for:
  - action
- id: rollup-entry
  source: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  file: src/core/RollupCore.sol
  line: 572
  has: ValidatorOperationsExtLib.invalidateBadAttestation(_checkpointNumber, _attestations, _committee, _invalidIndex);
  says: the rollup's own invalidateBadAttestation calls this library
  for:
  - evidence-2
  - what
- id: proof-fee
  source: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  file: src/core/libraries/rollup/EpochProofLib.sol
  line: 135
  has: RewardLib.handleRewardsAndFees(_args, endEpoch);
  says: sequencer rewards and fees are handled when the epoch proof is submitted
  for:
  - justification
  - whose
- id: window
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getProofSubmissionEpochs()(uint256)
  is: '1'
  says: a checkpoint can stay pending for two epochs (64 checkpoints) before its proof is due
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-723be41f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the proposed new invalidation leaves a checkpoint with an unrecoverable attestation in
    the pending chain; the epoch proof recovers the end checkpoint''s attestations with ECDSA.recover, which reverts
    on a null recovery, so an epoch whose end checkpoint carries it cannot be proven and the whole pending chain
    is pruned (STFLib line 179), and the invalidation is the only check of a mid-epoch checkpoint''s attestations.
    Say instead: have each attester''s withdrawer exit it and stake a new key b (the card was edited after this
    answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: ValidatorOperationsExtLib, verified, moved from rotate-signer-before-migrating to signature-rechecked
    (PQ-15, MEDIUM). Its only ecrecover re-checks a committee attestation when a mid-epoch checkpoint is invalidated
    (RollupCore:572 into the library; InvalidateLib 110/113/264): a mismatch drops a checkpoint another party already
    submitted. Under EIP-8151 an attester whose account takes real code recovers nothing, so its own valid attestation
    counts as invalid and anyone can drop the checkpoint it signed. The only rollup running this code, 0xae2001f7,
    is dormant (0 active attesters, pending = proven = 116725, distributor canonicalRollup is 0xe37a2663) but reopens
    because deposit is permissionless. MEDIUM: the loss is the proposer''s own sequencer fee, credited only at epoch-proof
    time, not user funds. The refuter''s objection is resolved: the action no longer proposes a new invalidation
    that would leave an unrecoverable attestation in the pending chain (EpochProofLib 324 -> ValidatorSelectionLib
    363 re-recovers with the reverting recover, so the epoch could not be proven and STFLib.prune would wind the
    chain back); it now tells each attester''s withdrawer to exit and stake a new key before that account takes
    real code.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified library: its only ecrecover re-checks a committee attestation when a mid-epoch checkpoint is invalidated, so an attester taking real code makes its own valid attestation count invalid and anyone can drop the checkpoint. The only rollup running it is dormant but reopenable; the loss is the proposer's fee, so MEDIUM PQ-15. The action now tells each withdrawer to exit and re-stake, not to deploy a fix that would strand the epoch."
  claims: "7516eb80f6e269c30b93a419be2ee0f6db0c4054e4c4ef570b2d2f3ad2590e7b"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Invalidation (110-113) uses tryRecover over plain ecrecover, is permissionless, and only the attester's code could vouch; the proposer loses its fee (RewardLib 245) and cannot force it."
  claims: "bc0b9a3bdd8ae7e89d4e94b26e8d09faf97492055152212028c21589fd528df0"
related: []
---

## What happens

This library runs the rollup's checkpoint invalidation. An attester that takes real code recovers to nothing, so anyone can drop its checkpoint. Only the attester's own code could vouch, which the proposer cannot make it do. No attester is active and no checkpoint is pending.

## Evidence

- [InvalidateLib](https://etherscan.io/address/0x723be41f7477a1129b516b150603fe745fee9e0e#code) recovers the attester's signature and drops the checkpoint if the recovery is not the committee member.
- [The rollup that runs this code](https://etherscan.io/address/0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962#code) delegate-calls this library's invalidation function.
- [ECDSA.tryRecover](https://etherscan.io/address/0x723be41f7477a1129b516b150603fe745fee9e0e#code) turns a recovery that returns nothing into address zero.

## Reviewer notes

### Mechanism

ValidatorOperationsExtLib is an external library: the rollup instance 0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962 delegate-calls it from RollupCore.invalidateBadAttestation (line 572), its code pushing this address with the library-style selector 0x0a554ed4. In the caller's storage, InvalidateLib.invalidateBadAttestation (lines 88-116) requires the supplied attestations to hash to the stored hash (line 212) and the supplied committee to hash to the epoch's stored commitment (lines 230-235), recovers the attestation at _invalidIndex with ECDSA.tryRecover (line 110), requires recovered != _committee[_invalidIndex] (line 113) and sets the pending tip to _checkpointNumber - 1 (line 264), which drops that checkpoint and every later pending one. Under EIP-8151 ecrecover returns nothing for an account with real code, so tryRecover gives address(0) (ECDSA.sol lines 148-150) and the require passes: an attester that takes real code makes its own valid attestation count as invalid, and anyone can then invalidate the checkpoint. A checkpoint stays pending until its epoch proof lands, up to 64 checkpoints (proofSubmissionEpochs 1, epochDuration 32), and the sequencer fee is credited only when that proof is submitted (EpochProofLib.sol line 135, RewardLib.sol line 245), so the dropped checkpoint's proposer is never paid for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an attester with code: the invalidation recovers with ECDSA only (InvalidateLib.sol lines 103-111).
- Ruled out: the attester can take its attestation back without migrating: nothing withdraws a submitted attestation; the invalidation is the only way to drop it, and only a migrated attester makes it pass.
- Ruled out: the path is closed for good: the rollup has 0 active attesters and no pending checkpoint, but deposit is open to anyone (lines 47-58) and one flush is available, so an attester can join again.
- Ruled out: another rollup runs this code: the canonical rollup 0xe37a2663 does not hold this address; only 0xae2001f7 does.
- Ruled out: user funds: 0xae2001f7 is not canonical (its reward distributor names 0xe37a2663), so it pays no checkpoint reward; what is lost is the dropped checkpoint and its sequencer fee.
- Ruled out: the attester's own loss (an account with real code can no longer attest) is the rollup's separate notice.
- Ruled out: a fault usable today: none seen; the effect needs an attester whose account has real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
