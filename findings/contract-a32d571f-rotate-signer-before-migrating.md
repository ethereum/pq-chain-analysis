---
id: contract-a32d571f-rotate-signer-before-migrating
format: 2
title: Bridge batches stop once two of its four validators' accounts take real code
status: candidate
severity: CRITICAL
justification: Anyone submits the validators' signatures, so bridge users cannot make them vouch; no direct call replaces the set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  code: bytecode
  code_url: https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c'
value:
  usd: 23922
  basis: held
activity:
  txs_90d: 38
impact: funds-locked
unfixed: third-party
action: Rotate each validator key out of the set with a signed set update before that validator's account takes
  real code.
evidence_level: executed
checks:
- id: anyone-submits
  call: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  data: '0x2ba5ab6900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000440000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000019347bd0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000e1ad8f5e5183241f1f2dc99ab3d6dc6e4ce82b2b0000000000000000000000002bd81599f49b2fc5ec042ab82183a954850c1992000000000000000000000000e3ce654ff2604428eddbb49558fb21b3d63d11b0000000000000000000000000cf45559828212ebc0d690c6482e73f06fb9f5195000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c67c17895e1686b154d025da69aa88ff7dc3dcce67e8b519155a2c7609087847550a9beedf5febd49fd9abd3f3f6c370ab02e54d1fbc2a0764cbbfaf5779d80a0000000000000000000000000000000000000000000000000000000000000001bf6b218875b28c2185767c92ac96805223417b4616a4345f9504c3435043512b553343c314383bb6a3785f7b8f5a2dd8e078aeaa7a4472a82b64c5149b82c737f000000000000000000000000000000000000000000000000000000000000001ba855d5dc331171849b4f14fa1a0fcbb29eecf82b943be0470351e5574c59117a0f246c61ef0b2e06547044e496c8720bbd00abc5ff3f3d24e1fe6a0f42ebef38000000000000000000000000000000000000000000000000000000000000001cd59ede73850befd3af09b0d477d9cd496c63d8bb607099b405007a96844ec0755965e666acff0eb0674d43d74ade055ed4f523ea27455c7028299fcc4a61ee2f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000113e100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c52c1cd83ce0c055a79d125b361cba346c0fcae7'
  from: '0x1111111111111111111111111111111111111111'
  at: 26425860
  is: '0x'
  says: the batch that relayer 0xf7d4 submitted in block 26,425,861 also passes when an unrelated address submits it
  for: [what, justification]
- id: threshold
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 63aaaaaaaa
  says: the code uses the power threshold 0xaaaaaaaa, two thirds of a 2^32 total
  for:
  - evidence-1
  - justification
  - what
- id: set-update
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: '8060038190555084604001356005819055'
  says: after the signature check the code stores a new set checkpoint in slot 3 and the set nonce in slot 5
  for:
  - action
  - evidence-1
  - justification
  - what
- id: update-entry
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 63027ecf18
  says: the code dispatches selector 0x027ecf18, the signed set update
  for:
  - action
- id: set-nonce
  storage: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  slot: '0x5'
  is: 0
  says: the validator set has never been replaced
  for:
  - notes
- id: batch-tx
  tx: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  to: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  ok: true
  says: a batch signed by three validators went through
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  run: eip8151_signer_code
  ok: false
  says: with real code at a signing validator the same batch reverts
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  is: 23928294922
  says: the bridge holds about 23,928 USDC
  for:
  - what
- id: checkpoint-4x
  storage: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  slot: '0x3'
  is: '0x7516339915171118da38ba021b400d3016c2076cbf9407d3ac0946baf6466a65'
  says: the stored checkpoint is that of four validators of equal power (2^30 each), set nonce 0
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a32d571f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: four validators of equal power, three must sign;
    if two migrate unprepared no batch or set update passes and the held USDC has no other exit (no owner withdrawal,
    not upgradeable) (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified bridge (decompiled): USDC batches and validator-set updates pass only when validators
    holding over two thirds of the power sign with ECDSA; the stored checkpoint (slot 3) is of four validators of
    equal power (2^30 each), the set has never been replaced (nonce 0), and all four have no code. A validator that
    takes real code stops counting: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate
    on bytecode evidence. In use: a batch went through at block 26,382,034. The refuter objected to impact liveness:
    if two of the four migrate unprepared nothing passes, and no unsigned path moves the 23,928 USDC held (owner
    functions only set the guardian, pause, windows and limits); the reader agreed, set impact funds-locked, rewrote
    the justification with the refuter''s checkpoint check, and updated the open question with the refuter''s reading.
    The replay''s sender gas failure is this address''s filed sender-gas-limits card.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has selector 0x027ecf18 (set-update) gated only on the 0xaaaaaaaa/2^32 threshold over slot 3's stored validator set; slot 5 (nonce) is 0, so rotation is still open"
  claims: "e0b825092e30594b52662532cf4732d1c61ec21e7e1aebd2a7d2d5c239e2474c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs as stated at the block: the batch input submitted from an unrelated address returns success (anyone-submits), the 0xaaaaaaaa threshold over a 2^32 total with four equal validators (checkpoint-4x) means two validators with real code leave only half the power, the set update 0x027ecf18 is itself signed by the validators (set-update, update-entry) and has never run (set-nonce), and the replay with real code at a signing validator fails. unfixed: third-party fits: the users who wait on batches cannot make the validators vouch. INFORMATIONAL migration notice, impact funds-locked with no unsigned exit for the 23,928 USDC."
  claims: "0571aa4e699cb50fe23d5d8be386422ba9de891d7f989328cc5b44e1289c708e"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 9 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (0x027ecf18), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "6ce47fbf0af7e66e00707d1888db3ec6ce79901fd9bcd70def899b3deddc2cb1"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 9 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (selector 0x027ecf18); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "c5bea2d7a678957d9acd3adefc917d4d014fb9e7c3ebe89f6a701e150ecd2926"
related: []
---

## What happens

This bridge sends out USDC batches that validators holding over two thirds of the power sign with ECDSA, and anyone submits them. A validator whose account takes real code stops counting, and users waiting on a batch cannot make it vouch: two of the four equal validators stop every batch.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code) checks validator signatures against a stored set with a two-thirds power threshold.
- A [batch signed by three validators](https://etherscan.io/tx/0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54) fails when one of them has real code.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Selector 0x2ba5ab69 takes the current validator set (addresses, powers), signatures and a batch; it hashes the set against the checkpoint in slot 3, recovers each signature with ecrecover (all gas forwarded) and requires summed power above 0xaaaaaaaa of a 2^32 total. The batch then waits a dispute window and is executed by 0x035c6886 without signatures. Selector 0x027ecf18 (new set, current set, signatures) is guarded only by the pause check, verifies the current set the same way with the 0xaaaaaaaa threshold, then stores the new checkpoint in slot 3 and the new set nonce in slot 5. Slot 5 is 0 at the block, so the set was never replaced. The traced batch passed four validators of equal power with three signatures. The owner (an account without code) can pause, set the guardian, the dispute window and rate limits; no owner path replaces the set. Slot 6, the event counter, is 11 and batches ran in the last two weeks before the block.

### Checks

- Amended EIP-8151: the batch replayed from an unrelated address at block 26,425,860 succeeds, so the submitter need not be a
  validator and the users who lose cannot make a validator vouch (unfixed: third-party); the set changes only by
  validators' signatures (0x027ecf18).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount: every STATICCALL in the code forwards GAS.
- Ruled out: beside this notice, the replay under EIP-8151 alone runs out of gas at the sender's limit of 159,104 (it used 153,393 today): a sender-gas-limits issue for the reader to file as its own card.

### Questions

- Selectors 0x621b2fa5 and 0xb53f5227 (two uint256 arguments, names unknown): a refuter's disassembly found the only outbound USDC transfers in executeBatch and its retry, so neither should move the held USDC without validator signatures; a reading of the decompiled functions would confirm it.
- Who holds the four validator keys is not shown on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3437: kept with unfixed: third-party; anyone submits the batch (check anyone-submits).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (0x027ecf18).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
