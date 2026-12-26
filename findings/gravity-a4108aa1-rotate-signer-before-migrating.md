---
id: gravity-a4108aa1-rotate-signer-before-migrating
format: 2
title: Gravity bridge validators must replace keys before their accounts take real code
status: confirmed
severity: CRITICAL
justification: If validators' accounts take real code, users' batches stop; only the validators' own signatures replace them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  name: Gravity
  code: verified
  code_url: https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10838
  whose: users
  basis: held
activity:
  txs_90d: 578
impact: funds-locked
unfixed: third-party
action: Have validators whose Ethereum keys will take real code sign updateValset with a set that replaces those
  keys first.
evidence_level: source
checks:
- id: recover
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 161
  has: return _signer == ECDSA.recover(messageDigest, _sig.v, _sig.r, _sig.s);
  says: a validator signature counts only if ECDSA recovers the stored validator address
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 220
  has: if (_sigs[i].v != 0) {
  says: a validator whose signature is not supplied (v = 0) is skipped and adds no power
  for:
  - justification
  - what
- id: check
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  lines:
  - 236
  - 239
  has: if (cumulativePower <= _powerThreshold) {
  says: the call reverts unless the signing validators' power exceeds the threshold
  for:
  - evidence-1
  - what
- id: update
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  lines:
  - 311
  - 317
  has: checkValidatorSignatures(_currentValset, _sigs, newCheckpoint, constant_powerThreshold);
  says: updateValset stores a new validator set after the current set's signatures pass the threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: 'contracts/Gravity.sol'
  lines:
  - 309
  - 317
  has: 'checkValidatorSignatures(_currentValset, _sigs, newCheckpoint, constant_powerThreshold);'
  says: 'updateValset stores a new checkpoint only after the current set''s signatures pass the threshold'
  for:
  - notes
- id: open-submit
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: 'contracts/Gravity.sol'
  lines:
  - 344
  - 359
  has: ') external nonReentrant {'
  says: 'submitBatch has no caller check, only a reentrancy guard'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: deposit-held
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: 'contracts/Gravity.sol'
  lines: [555, 564]
  has: 'IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);'
  says: "sendToCosmos pulls the user's tokens into the bridge: users' deposits are held here"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4108aa1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gravity bridge (verified): batches and validator-set changes need validators holding enough power
    to sign with plain ECDSA (verifySig 153-162); no owner; updateValset installs a new set, so the others can replace
    a migrated key. whose and project unestablished; a PQ-18 card for the same address covers the replay that runs
    out of gas. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gravity.sol:161 ECDSA.recover vs stored validator, 220 skip v=0, 311-317 updateValset replaces set; PQ-18 card is a different issue"
  claims: "1baad43859c5adb2430f668cf29e889acc767d4c6e16613039e183ef8b61173c"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gravity.sol:161 ECDSA vs stored validator, 311-317 updateValset only on the current set's signatures, 344-359 submitBatch open; deposit-held backs whose for users' locked deposits"
  claims: "a55f17b36a53993bf52d4cbba94b436b18d8ee42a41ace3c83186097954b6876"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (updateValset), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "8355cf64ea1730e8e2500c6c8e3e3aba8a816413f74005324eae90f75f8aee0d"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and header facts re-ran ok: ecrecover-only validator quorum over 2,863,311,530 power, updateValset rotates the set, no owner or upgrade; no other card covers it."
  claims: "8355cf64ea1730e8e2500c6c8e3e3aba8a816413f74005324eae90f75f8aee0d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (updateValset); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "118bd7255359cbfeee0031dd41b575cec1a31a517712c6b5719c98fe1005d0b0"
related: [gravity-a4108aa1-sender-gas-limits]
---

## What happens

The Gravity bridge runs batches anyone submits when validators holding enough power sign with ECDSA. A validator whose account takes real code cannot vouch there: its code does not run in that transaction. Only the current validators' signatures replace the set, so users' batches can stop.

## Evidence

- [verifySig](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) stores a new set once enough of the current set signs it.

## Reviewer notes

### Mechanism

checkValidatorSignatures (Gravity.sol 206-240) loops over the supplied validator set; for each signature with v != 0 it calls verifySig, which recovers with OpenZeppelin ECDSA.recover (line 161) and compares to the stored validator address; a mismatch or a failed recovery reverts. There is no ERC-1271 path. Under EIP-8151 a validator whose account has real code recovers nothing, so its signature cannot be submitted; the caller passes v = 0 for it (line 220) and the others must reach the power threshold, a constant. updateValset (248-320) installs a new set (checkpoint) when the current set signs it, so a set without the migrating key can replace the old one. The contract is not upgradeable; the set is the only thing that changes. Amended text: submitBatch takes any caller (open-submit); the validator's code never runs there to vouch, and only updateValset signed by the current set (setter) replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifySig (lines 153-162) only compares the ECDSA-recovered address.
- Ruled out: an owner or admin: the contract has no owner; only updateValset changes the validator set.
- Ruled out: a fixed gas amount for ecrecover: ECDSA.recover calls the precompile with no gas cap, so no fixed-gas fault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (updateValset).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
