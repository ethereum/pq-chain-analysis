---
id: blobstreamo-c69f4374-rotate-signer-before-migrating
format: 2
title: 'Dormant Tellor relay: validators must rotate keys before taking real code'
status: candidate
severity: INFORMATIONAL
justification: "Dormant; if revived, a validator with real code stops counting until the guardian or deployer sets a new set."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  name: BlobstreamO
  project: tellor
  code: verified
  code_url: https://etherscan.io/address/0xc69f43741d379ce93bdaac9b5135ea3e697df1f8#code
  copies: 3
  family: db7d5d36d6e70d409db122e2361d39bf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: "If this relay is revived, take a validator out of the set before its account moves to real code; the guardian can reset a stale set."
evidence_level: source
checks:
- id: name
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  line: 296
  has: contract BlobstreamO is ECDSA {
  says: the verified contract is named BlobstreamO
  for:
  - name
- id: team
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  line: 291
  has: '/// @title BlobstreamO: Tellor Layer -> EVM, Oracle relay.'
  says: the verified source names it Tellor Layer's oracle relay
  for:
  - project
  - what
- id: ecdsa
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  line: 174
  has: address signer = ecrecover(hash, v, r, s);
  says: signatures are recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  lines:
  - 554
  - 559
  has: return _signer == _recovered;
  says: a signature counts only when the recovered address equals the validator's address
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  lines:
  - 509
  - 520
  has: if (_cumulativePower < _powerThreshold) {
  says: the powers of matching validators are summed and must reach the threshold
  for:
  - what
- id: stale
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  lines:
  - 499
  - 501
  has: revert StaleValidatorSet();
  says: every signature check reverts once the set is older than the unbonding period
  for:
  - evidence-2
  - what
- id: unbonding
  call: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  fn: unbondingPeriod()(uint256)
  is: 0
  says: the unbonding period is zero
  for:
  - evidence-2
  - what
- id: vtime
  call: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  fn: validatorTimestamp()(uint256)
  is: 1752850447854
  says: the validator set's timestamp is 2025-07-18 in milliseconds
  for:
  - what
- id: init
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  lines:
  - 346
  - 356
  has: unbondingPeriod = _unbondingPeriod;
  says: init, callable once by the deployer, sets the threshold, timestamp, unbonding period and checkpoint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialized
  call: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  fn: initialized()(bool)
  is: false
  says: init has never been called, so it is still open
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployer
  call: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  fn: deployer()(address)
  is: '0xf5c4c75b0876bee6930220a008362c208ea35ed0'
  says: the deployer that can call init
  for:
  - what
- id: deployer-live
  nonce: '0xf5c4c75b0876bee6930220a008362c208ea35ed0'
  is: 44
  says: the deployer has sent 44 transactions, so its key is presumed live
  for:
  - action
  - what
- id: rotate
  source: '0xc69f43741d379ce93bdaac9b5135ea3e697df1f8'
  file: BlobstreamO.sol
  lines:
  - 424
  - 431
  has: lastValidatorSetCheckpoint = _newCheckpoint;
  says: updateValidatorSet installs a new validator set signed by the current one
  for:
  - action
  - justification
- id: guardian-gate
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  line: 369
  has: "if (msg.sender != guardian) {"
  says: "the guardian's reset checks only who calls"
  for: [action, notes]
- id: guardian-resets
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  from: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  data: "0x185bf52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001981e073def0101010101010101010101010101010101010101010101010101010101010101"
  is: "0x"
  says: "the guardian can install a new validator set by a direct call, without the validators"
  for: [what, justification, action, evidence-2, notes]
- id: guardian-only
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  from: "0x00000000000000000000000000000000000a77ac"
  data: "0x185bf52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001981e073def0101010101010101010101010101010101010101010101010101010101010101"
  reverts_with: "0xef6d0f02"
  says: "nobody else can"
  for: [notes]
- id: deployer-inits
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  from: "0xf5c4c75b0876bee6930220a008362c208ea35ed0"
  data: "0x4394f6f30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001981e073def00000000000000000000000000000000000000000000000000000000009896800101010101010101010101010101010101010101010101010101010101010101"
  is: "0x"
  says: "the deployer can do the same once, through init"
  for: [what, justification, notes]
- id: deployer-only
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  from: "0x00000000000000000000000000000000000a77ac"
  data: "0x4394f6f30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001981e073def00000000000000000000000000000000000000000000000000000000009896800101010101010101010101010101010101010101010101010101010101010101"
  reverts_with: "0x8b906c97"
  says: "nobody else can"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c69f4374, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tellor BlobstreamO relay: validator signatures recovered with ECDSA; dormant (stale validator
    set, zero unbonding period) but the live deployer can still init. PQ-17 INFORMATIONAL. The deployment 0xffa3393b
    where the replay ran is added as a row of its own. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified BlobstreamO: validator signatures recovered with ECDSA; dormant (stale set, zero unbonding) but the live deployer can init; updateValidatorSet replaces the set. PQ-17 INFORMATIONAL fits."
  claims: "64872e84c92a0da11a822ea76f151618551f744237cc0ed765125917d9542180"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the guardian, a live contract with three owners, and the deployer each replace the validator set by a direct call behind a plain caller check, run from both and refused to a stranger; no validator has to vouch"
related: []
---

## What happens

This Tellor relay accepts oracle data when validators with enough stored power sign with ECDSA. It is dormant: its unbonding period is zero, so all checks revert. If it is revived, a validator with real code stops counting. The guardian and the deployer can set new validators without signatures.

## Evidence

- [_verifySig](https://etherscan.io/address/0xc69f43741d379ce93bdaac9b5135ea3e697df1f8#code) recovers each validator signature with ecrecover and counts it only when it matches that validator's address.
- [init](https://etherscan.io/address/0xc69f43741d379ce93bdaac9b5135ea3e697df1f8#code) was never called here and the unbonding period is zero, so signature checks revert as stale. The [guardian](https://etherscan.io/address/0x39e419ba25196794b595b2a595ea8e527ddc9856#code) can set new validators by a direct call.

## Reviewer notes

### Mechanism

verifyOracleData and updateValidatorSet check that the supplied validator set hashes to the stored checkpoint, then call _checkValidatorSignatures (lines 492-521). It first reverts StaleValidatorSet when block.timestamp minus validatorTimestamp/1000 exceeds unbondingPeriod (lines 499-501), then for each non-empty signature calls _verifySig (lines 549-560), which recovers with ecrecover through tryRecover (line 174) and returns true only when the recovered address equals the validator's address; a mismatch reverts InvalidSignature. Power is summed until powerThreshold. At the block, unbondingPeriod is 0 and validatorTimestamp is 1752850447854 (2025-07-18), so every check reverts as stale. init (lines 340-357) is still open: initialized is false and only the deployer, an account with 44 transactions, can call it to set a new checkpoint, threshold and unbonding period. The guardian (a contract) can reset the set without signatures (lines 364-381); with a zero unbonding period that reset is allowed at any time but leaves the set fresh only within its own block. After a revival, updateValidatorSet replaces the set when the current set signs the new checkpoint.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for validators with real code: _verifySig compares the recovered address only (lines 549-560).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call (line 174) forwards the gas it needs.
- Ruled out: the family's replayed transaction calls 0xffa3393be1e4b442fff6cd0df0794b0031e9cf65, another BlobstreamO deployment with different code and its own live state, not this address; it is not cited here.
- Ruled out: a closed path: unbonding period zero makes every check stale, but initialized is false and the deployer, an account with 44 transactions and no code, can still call init.
- Who loses if a validator migrates unprepared: nobody today, since every signature check reverts and nothing on chain reads this contract. After a revival, users of its data wait until the guardian resets the set, which it can once the set is older than the unbonding period.
- Who can change the signers: the guardian 0x39e419ba, a contract with three owners, and once more the deployer, both by a direct call behind a plain caller check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-30: the open question answered (#6168): guardian and deployer replace the set without the validators, so the card is covered and returns to fixed/.
