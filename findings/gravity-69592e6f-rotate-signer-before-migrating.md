---
id: gravity-69592e6f-rotate-signer-before-migrating
format: 2
title: 'Gravity bridge users'' releases stop if a key validator''s account takes code'
status: confirmed
severity: CRITICAL
justification: Users can submit batches; a validator with code cannot vouch there, and only validators sign a new set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  name: Gravity
  code: verified
  code_url: https://etherscan.io/address/0x69592e6f9d21989a043646fe8225da2600e5a0f7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 42538
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: funds-locked
unfixed: third-party
action: Sign a new set with updateValset before any validator migrates, first replacing the one whose power alone
  exceeds the threshold.
evidence_level: source
checks:
- id: verify
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: Gravity.sol
  line: 1553
  has: return _signer == ECDSA.recover(messageDigest, _sig.v, _sig.r, _sig.s);
  says: each validator is compared with the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: Gravity.sol
  line: 1633
  has: if (cumulativePower <= _powerThreshold) {
  says: the signers must hold more than the power threshold
  for:
  - what
- id: rotate
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: Gravity.sol
  line: 1706
  has: checkValidatorSignatures(_currentValset, _sigs, newCheckpoint, state_powerThreshold);
  says: updateValset requires the current set's signatures over the new set
  for:
  - action
  - evidence-1
- id: store
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: Gravity.sol
  line: 1712
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset stores the new validator set
  for:
  - action
  - evidence-1
- id: deposit
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: Gravity.sol
  line: 1959
  has: IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);
  says: sendToCosmos takes users' tokens into the bridge
  for:
  - what
  - whose
- id: release
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: Gravity.sol
  line: 1822
  has: IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);
  says: a signed batch pays tokens out to destinations
  for:
  - what
  - whose
- id: nonce-now
  call: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  fn: state_lastValsetNonce()(uint256)
  args: []
  is: '227'
  says: the validator set nonce is 227 at the block
  for:
  - what
- id: nonce-before
  call: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  fn: state_lastValsetNonce()(uint256)
  args: []
  is: '226'
  at: 26000000
  says: the validator set nonce was 226 at block 26,000,000
  for:
  - what
- id: valset-227
  logs: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  topic: '0x76d08978c024a4bf8cbb30c67fd78fcaa1827cbc533e4e175f36d07e64ccf96a'
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000e3'
  from: 26090889
  to: 26090889
  count: 1
  has: 000000000000000000000000e1a9190c225300468826736adec52fd2577a6e1600000000000000000000000099e43230ecec926a7ffc2e4cd22153494d5a84a30000000000000000000000001f1a22cd7a33ddd5f4e8a3e7b2c8935cba851c7d00000000000000000000000019656304ae7c15c80dd2d1dbbebc0841e3eeee8e00000000000000000000000000f6d94826560001aa8d7b1fd1328e31a068eac000000000000000000000000045f14c084967babc4657a60328060c06fdb4b0fc000000000000000000000000a536f28628527f281ad5540da3264f4a8f288ff9000000000000000000000000b62e202a0963d670320b664f1333d41c69b57b26000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000bcf7a7bd000000000000000000000000000000000000000000000000000000002f05d52f000000000000000000000000000000000000000000000000000000000f16b769000000000000000000000000000000000000000000000000000000000369d2f00000000000000000000000000000000000000000000000000000000001250ef200000000000000000000000000000000000000000000000000000000005ca5410000000000000000000000000000000000000000000000000000000000002d220000000000000000000000000000000000000000000000000000000000001762
  says: 'set 227 (block 26,090,889): 0xe1a9190c has power 3,170,346,941; the other seven 1,124,620,351 together'
  for:
  - action
  - justification
  - what
- id: threshold
  call: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  fn: state_powerThreshold()(uint256)
  args: []
  is: '2834678415'
  says: 'the power threshold is 2,834,678,415: 0xe1a9190c alone is above it, the other seven together are below
    it'
  for:
  - action
  - justification
  - what
- id: dominant-eoa
  code: '0xe1a9190c225300468826736adec52fd2577a6e16'
  is: empty
  says: the dominant validator's account has no code yet
  for:
  - action
- id: open-batch
  source: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
  file: 'Gravity.sol'
  line: 1753
  has: ') external nonReentrant {'
  says: submitBatch has no sender check, only a reentrancy guard
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69592e6f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: 0xe1a9190c holds 3,170,346,941 of 4,294,967,292 power in the current set (nonce
    227), above the 2,834,678,415 threshold by itself; the other seven hold 1,124,620,351 together; once 0xe1a9190c
    moves to real code the rest cannot sign a new set; the card should say this validator must be rotated out (or
    its power cut below the threshold) before it moves; impact: funds-locked, not liveness: if 0xe1a9190c migrates
    unprepared, no batch, logic call or set update can pass and the bridge h (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gravity bridge: batches, logic calls and validator-set updates pass when validators above state_powerThreshold
    sign with ECDSA (verifySig, lines 1545-1554), and updateValset stores a set the current one signs; no admin
    or upgrade. A validator that takes real code stops counting: a migration notice (PQ-17), re-rated from the old
    LOW to INFORMATIONAL. The refuter objected that one validator, 0xe1a9190c, alone holds 3,170,346,941 of the
    power, above the 2,834,678,415 threshold, while the other seven hold 1,124,620,351 together, so if it migrates
    unprepared nothing passes and the bridge''s funds are locked. The reader agreed and corrected the card: impact
    funds-locked (the rating stays INFORMATIONAL, a key holder''s own migration), the justification, the action
    (replace that validator first) and the second sentence, with the refuter''s three checks. The set changed at
    block 26,090,889 (nonce 226 to 227).'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig/ECDSA.recover (Gravity.sol:1553) gates validators; one validator (0xe1a9190c) alone exceeds the 2,834,678,415 power threshold and has no code yet"
  claims: "e9d19a1c916999ca4d738fa565b51961b25acebd6e66152cb4af6de1d82f5d60"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "bbca14cb377b8429f3349f99621e4b46892cf023b1198b03ec2685227405356d"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "137d24482f2111f57957e67ba58aa9529ce90c785d14a5bb63b4f82c0914e94b"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and header facts re-ran ok, no other card covers this issue; one validator holds more than the threshold, so no new set can be signed after it migrates: CRITICAL by R3/R4."
  claims: "137d24482f2111f57957e67ba58aa9529ce90c785d14a5bb63b4f82c0914e94b"
related: []
---

## What happens

This bridge releases users' deposits when validators above the power threshold sign with ECDSA; anyone submits the batch. A validator whose account takes real code stops counting there, and a new set needs the same signatures; one validator alone holds more than the threshold, so nothing passes.

## Evidence

- [verifySig](https://etherscan.io/address/0x69592e6f9d21989a043646fe8225da2600e5a0f7#code) compares each validator with the address ECDSA recovers; updateValset stores a new set the current one signs.

## Reviewer notes

### Mechanism

submitBatch, submitLogicCall and updateValset check that the supplied set matches state_lastValsetCheckpoint, then checkValidatorSignatures (lines 1602-1637) calls verifySig (lines 1545-1554) for each signature whose v is not zero: it compares the listed validator with ECDSA.recover over the eth-signed hash and reverts on mismatch, summing power until it exceeds state_powerThreshold. Under EIP-8151 a validator with real code recovers nothing, so its signature must be left out (v = 0) and its power stops counting. updateValset (lines 1643-1733) is open to anyone with signatures of the current set over the new checkpoint, and stores the new checkpoint (line 1712), which removes a validator before it migrates. Amended text: submitBatch takes any caller (open-batch); the validator's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: verifySig has none (lines 1545-1554).
- Ruled out: a closed path: the valset nonce moved from 226 at block 26,000,000 to 227 at block 26,438,999, and the dossier lists 7 calls in the 90 days to the block.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover through the ECDSA library, with no gas argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
