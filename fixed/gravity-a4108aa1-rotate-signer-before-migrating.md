---
id: gravity-a4108aa1-rotate-signer-before-migrating
format: 2
title: Gravity bridge validators must replace keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A validator key whose account takes real code stops counting; the remaining validators can replace
  it with updateValset.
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
  basis: held
activity:
  txs_90d: 578
impact: liveness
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
related: [gravity-a4108aa1-sender-gas-limits]
---

## What happens

The Gravity bridge approves batches and validator set changes when validators holding enough power sign with ECDSA. A validator whose account takes real code stops counting; the others can still install a new set.

## Evidence

- [verifySig](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) stores a new set once enough of the current set signs it.

## Reviewer notes

### Mechanism

checkValidatorSignatures (Gravity.sol 206-240) loops over the supplied validator set; for each signature with v != 0 it calls verifySig, which recovers with OpenZeppelin ECDSA.recover (line 161) and compares to the stored validator address; a mismatch or a failed recovery reverts. There is no ERC-1271 path. Under EIP-8151 a validator whose account has real code recovers nothing, so its signature cannot be submitted; the caller passes v = 0 for it (line 220) and the others must reach the power threshold, a constant. updateValset (248-320) installs a new set (checkpoint) when the current set signs it, so a set without the migrating key can replace the old one. The contract is not upgradeable; the set is the only thing that changes. The three validators recovered in recent transactions are plain accounts at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifySig (lines 153-162) only compares the ECDSA-recovered address.
- Ruled out: an owner or admin: the contract has no owner; only updateValset changes the validator set.
- Ruled out: a fixed gas amount for ecrecover: ECDSA.recover calls the precompile with no gas cap, so no fixed-gas fault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
