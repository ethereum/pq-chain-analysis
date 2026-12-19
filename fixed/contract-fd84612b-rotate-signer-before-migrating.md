---
id: contract-fd84612b-rotate-signer-before-migrating
format: 2
title: Swap pool signers must be replaced before their keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  code: decompiled
  code_url: code/0x4e64ae91c7e528d39239a131c214156c6a07b0b6bf1d3fd491e802f34d1f66e4.sol
  copies: 28
  family: 008d5e1f49ff03fefce8204499bc6c09
  upgradeable: 'no'
  admin: '0xd79ee932cae422adb5df10ac5590d8205de63395'
value:
  usd: 34489
  basis: held
activity:
  txs_90d: 11375
impact: liveness
action: 'Owner: replace a signer with updateSigner before it takes real code; relayers drop its signatures and others
  re-sign pending payouts.'
evidence_level: executed
checks:
- id: tx
  tx: '0xec8e0349c5d4d2539f0ef95d5c0ad1c954973b968adff80923fd41c0ed3d2413'
  to: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  ok: true
  says: a relayer's payout call to this pool succeeded on chain
  for:
  - evidence-1
- id: replay-code
  replay: '0xec8e0349c5d4d2539f0ef95d5c0ad1c954973b968adff80923fd41c0ed3d2413'
  run: eip8151_signer_code
  ok: false
  says: with code at signer 0x0ef9ca24...d6a2 the payout reverts
  for:
  - evidence-1
  - what
- id: replay-deleg
  replay: '0xec8e0349c5d4d2539f0ef95d5c0ad1c954973b968adff80923fd41c0ed3d2413'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that signer the payout succeeds
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0xec8e0349c5d4d2539f0ef95d5c0ad1c954973b968adff80923fd41c0ed3d2413'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the payout succeeds
  for:
  - evidence-1
- id: relayer
  bytecode: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  has: 336000908152600960205260409020549097915060ff1615611bb057
  says: the payout reverts unless the caller is set in the relayer mapping
  for:
  - what
- id: ecdsa
  bytecode: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  has: 60015afa156138e7576000516001600160a01b031680156142e05760ff604060008381526007602052205416156142d7
  says: each signature goes to ecrecover; the result counts only if set in the signer mapping
  for:
  - evidence-2
  - justification
  - what
- id: thr-cmp
  bytecode: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  has: 61398c565b60055411611b1857
  says: the payout reverts if the count of signers is below the threshold in slot 5
  for:
  - what
- id: no1271
  bytecode: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - what
- id: signers
  call: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  fn: getSigners()(address[])
  is:
  - '0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2'
  - '0xf9dd704b12701f93f6411c52faaef1367ce7c395'
  - '0xd69249093b55c45c2dfb5ad52640d757e2b1d291'
  says: three signers are stored at the block
  for:
  - action
  - what
- id: threshold
  call: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two signatures are needed at the block
  for:
  - action
  - what
- id: signer-slot
  storage: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  slot: '0x8117bbe3d47282db87825190fca9791e2fc9595203819bd534dcf6d77ac91e84'
  is: 1
  says: signer 0x0ef9ca24...d6a2 is set in the slot-7 mapping the payout reads
  for:
  - evidence-2
  - what
- id: owner
  call: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  fn: owner()(address)
  is: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  says: the owner at the block is 0xd79ee932...3395
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 426
  says: the owner account has nonce 426
  for:
  - justification
- id: update-owner
  call: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  data: '0xf460590b0000000000000000000000000ef9ca24badc9f1d47a97485c2e77637fd2dd6a20000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner can remove a signer with updateSigner
  for:
  - action
  - justification
  - what
- id: update-other
  call: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  data: '0xf460590b0000000000000000000000000ef9ca24badc9f1d47a97485c2e77637fd2dd6a20000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: updateSigner reverts for any caller but the owner
  for:
  - action
  - what
- id: ewd-owner
  call: '0xfd84612b395da9459ef47f9f4598a0be6d9f3e29'
  data: '0x95ccea6700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner can withdraw ETH from the pool without any signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fd84612b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and evidence-2: a signer whose account has real code does not just stop counting. The
    code zeroes memory 0 before the ecrecover call and reverts with 0x8baa579f when the recovered address is zero
    (0x4253-0x4258, 0x42e0), so any payout that carries that signer''s signature reverts; only non-signers'' signatures
    are skipped. The card should say: ''A payout carrying a signature from a signer whose account has real code
    reverts; an EIP-7702 delegation still counts.'' and the action should add tha (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap pool (28 copies): a listed relayer pays out only with ECDSA signatures from 2
    of 3 stored signers (no ERC-1271; a zero recovery reverts the payout, non-signers are skipped). The owner 0xd79e...3395
    (live) can updateSigner; emergencyWithdraw pays only the owner. A payout carrying a migrated signer''s signature
    reverts; the other two can re-sign: PQ-17 not PQ-15. Replay fails with code at a signer, passes with a delegation.
    19.11 ETH of pool liquidity. Re-rated LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected that ''stops counting''
    understated (it reverts the payout); the reader corrected what-2, evidence-2 and the action and resubmitted
    ACCEPTED.'
related: []
---

## What happens

A listed relayer pays out a swap from this pool only with ECDSA signatures of 2 of its 3 stored signers. A payout carrying a signature from a signer whose account has real code reverts; an EIP-7702 delegation still counts. The owner can replace a signer with updateSigner.

## Evidence

- [A real payout](https://etherscan.io/tx/0xec8e0349c5d4d2539f0ef95d5c0ad1c954973b968adff80923fd41c0ed3d2413) reverts when replayed with code at one signer; with a delegation it succeeds.
- [The code](https://etherscan.io/address/0xfd84612b395da9459ef47f9f4598a0be6d9f3e29#code) reverts on a zero recovery and skips non-signers; it has no ERC-1271 call.

## Reviewer notes

### Mechanism

Function 0x8e208caf (unverified code, read from the bytecode) first requires the caller to be a relayer (mapping at slot 9; getRelayers lists three) and the pool unpaused. It builds an EIP-712 hash of the payout (domain name LibertySwap, version 1) and passes the signatures to a routine that takes 1 to 10 signatures of 65 bytes, recovers each with ecrecover (all gas forwarded), reverts on a zero result, and counts each distinct recovered address whose entry in the signer mapping (slot 7) is set. The payout reverts unless the count reaches signatureThreshold (slot 5, 2 at the block); it then marks the swap id used, calls the registry and pays the recipient. updateSigner(address,bool) and setSignatureThreshold(uint256) are owner-only (owner in slot 0: 0xd79ee932cae422adb5df10ac5590d8205de63395, nonce 426). The routine has no code-size branch and no ERC-1271 call. With 3 signers and a threshold of 2, one migrated signer leaves two that can still sign; payouts it co-signed need a signature from another signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-first path: the selector 0x1626ba7e is absent from the bytecode, and the verify routine (around pc 0x419d-0x4290) reads only the signer mapping after ecrecover.
- Ruled out: a direct route for the same act: the payout always needs the threshold of signatures, whoever calls it. The owner's emergencyWithdraw moves the pool's funds without signatures, so nothing is locked.
- Ruled out: a failure with nobody migrating: the replay's eip8151 run succeeds (143,719 gas used against a limit of 171,649).
- Ruled out: the old card fd84612b-rotate-signer-before-migrating (LOW) is this row's own card; it is a migration notice under the rulings, so INFORMATIONAL.
- Ruled out: copies: 28 addresses run this code with their own signers and owners; the richest, 0x78f63fe16c83728c16c0ae44b0c19d7dd105c215 (about $48,000 by the study's table), is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
