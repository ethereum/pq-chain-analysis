---
id: tellordatabridge-ffa3393b-rotate-signer-before-migrating
format: 2
title: Tellor data bridge validators should leave the set before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator's account takes real code; the other validators can sign a set update that
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  name: TellorDataBridge
  project: tellor
  code: verified
  code_url: https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Tellor Layer validators to get a set update that drops their address before they move that account
  to real code.
evidence_level: source
checks:
- id: team
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  line: 295
  has: '/// @title TellorDataBridge: Tellor Layer -> EVM, Oracle relay.'
  says: the verified source names it Tellor Layer's oracle relay
  for:
  - project
  - what
- id: signers
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 296
  - 299
  has: These signers are the validator set, who sign over every
  says: the source says the signers are Tellor Layer's validator set
  for:
  - action
- id: ecdsa
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  line: 192
  has: address signer = ecrecover(hash, v, r, s);
  says: signatures are recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 193
  - 195
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns the zero address is reported as an invalid signature
  for:
  - what
- id: match
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 559
  - 563
  has: return _signer == _recovered;
  says: a failed recovery reverts and a signature counts only when it recovers to the validator's address
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 513
  - 515
  has: revert InvalidSignature();
  says: a supplied signature that does not match its validator reverts the whole check
  for:
  - what
- id: nil
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 509
  - 511
  has: if (_sigs[_i].r == 0 && _sigs[_i].s == 0 && _sigs[_i].v == 0) { continue;
  says: a validator whose signature is left empty is skipped and adds no power
  for:
  - what
- id: power
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 516
  - 524
  has: if (_cumulativePower < _powerThreshold) { revert InsufficientVotingPower();
  says: the powers of the validators that signed are summed and must reach the threshold
  for:
  - evidence-1
  - what
- id: checkpoint
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 458
  - 466
  has: ) != lastValidatorSetCheckpoint ) { revert SuppliedValidatorSetInvalid();
  says: the supplied validator set must hash to the stored checkpoint
  for:
  - what
- id: stale
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 503
  - 505
  has: if (block.timestamp - (validatorTimestamp / MS_PER_SECOND) > unbondingPeriod) { revert StaleValidatorSet();
  says: every signature check reverts once the set is older than the unbonding period
  for:
  - what
- id: rotate
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 428
  - 434
  has: _checkValidatorSignatures( _currentValidatorSet, _sigs, _newCheckpoint, powerThreshold ); lastValidatorSetCheckpoint
    = _newCheckpoint;
  says: updateValidatorSet stores a new set's checkpoint once the current set has signed it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: reset-guard
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 373
  - 378
  has: if (block.timestamp - (validatorTimestamp / MS_PER_SECOND) < unbondingPeriod) { revert ValidatorSetNotStale();
  says: only the guardian can reset the set, and only once it is stale
  for:
  - evidence-3
- id: reset
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 382
  - 384
  has: lastValidatorSetCheckpoint = _validatorSetCheckpoint;
  says: the guardian's reset stores a new checkpoint without signatures
  for:
  - evidence-3
- id: init-once
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  lines:
  - 350
  - 356
  has: if (initialized) { revert AlreadyInitialized(); } initialized = true;
  says: init runs once, and only for the deployer
  for:
  - notes
- id: ecdsa-lib
  source: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  file: TellorDataBridge.sol
  line: 22
  has: // OpenZeppelin Contracts (last updated v5.0.0) (utils/cryptography/ECDSA.sol)
  says: the recovery code is a copy of OpenZeppelin ECDSA 5.0.0, which has no ERC-1271 path
  for:
  - notes
- id: initialized
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: initialized()(bool)
  is: true
  says: init has been called, so it cannot run again
  for:
  - what
- id: checkpoint-set
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: lastValidatorSetCheckpoint()(bytes32)
  is: '0x553f5aa27b5147a151a4b4c46b292b129ba8e4d94d134c6dd31d11974d2c9faa'
  says: a validator set checkpoint is stored
  for:
  - what
- id: threshold
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: powerThreshold()(uint256)
  is: 51356
  says: the power threshold at the block is 51,356
  for:
  - what
- id: vtime
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: validatorTimestamp()(uint256)
  is: 1794899560990
  says: the validator set's timestamp is 2026-11-17 in milliseconds
  for:
  - what
- id: unbonding
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: unbondingPeriod()(uint256)
  is: 1814400
  says: the unbonding period is 1,814,400 seconds, 21 days
  for:
  - what
- id: guardian
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: guardian()(address)
  is: '0x39e419ba25196794b595b2a595ea8e527ddc9856'
  says: the guardian at the block
  for:
  - evidence-3
- id: guardian-code
  code: '0x39e419ba25196794b595b2a595ea8e527ddc9856'
  is: contract
  bytes: 9021
  says: the guardian is a contract of 9,021 bytes
  for:
  - evidence-3
- id: guardian-src
  source: '0x39e419ba25196794b595b2a595ea8e527ddc9856'
  file: MultiSigWalletWithDailyLimit.sol
  line: 412
  has: contract MultiSigWalletWithDailyLimit is MultiSigWallet {
  says: the guardian's verified source is a multisig wallet
  for:
  - evidence-3
- id: fresh
  call: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  fn: guardianResetValidatorSet(uint256,uint256,bytes32)()
  args:
  - 1
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x39e419ba25196794b595b2a595ea8e527ddc9856'
  reverts_with: '0x1c36ced2'
  says: a reset by the guardian reverts ValidatorSetNotStale, so the set is younger than the unbonding period
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the bytecode
  for:
  - notes
- id: no1271s
  bytecode: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the bytecode
  for:
  - notes
- id: tb-author
  source: '0x6ec401744008f4b018ed9a36f76e6629799ee50e'
  file: TokenBridgeV2.sol
  line: 8
  has: /// @author Tellor Inc.
  says: the token bridge's verified source names Tellor Inc. as its author
  for:
  - evidence-2
  - project
  - what
- id: tb-withdraw
  source: '0x6ec401744008f4b018ed9a36f76e6629799ee50e'
  file: TokenBridgeV2.sol
  lines:
  - 275
  - 284
  has: _verifyWithdraw(_attestData, _valset, _sigs, _withdrawId);
  says: the token bridge's withdrawFromLayer first verifies the withdrawal attestation
  for:
  - evidence-2
  - what
- id: tb-verify
  source: '0x6ec401744008f4b018ed9a36f76e6629799ee50e'
  file: TokenBridgeV2.sol
  line: 395
  has: dataBridge.verifyOracleData(_attestData, _valset, _sigs);
  says: that verification is the data bridge's check of validator signatures
  for:
  - evidence-2
  - what
- id: tb-bridge
  call: '0x6ec401744008f4b018ed9a36f76e6629799ee50e'
  fn: dataBridge()(address)
  is: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  says: the token bridge's data bridge at the block is this address
  for:
  - evidence-2
  - project
  - what
- id: bank-author
  source: '0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5'
  file: TellorDataBank.sol
  line: 8
  has: '@author Tellor Inc.'
  says: the data bank's verified source names Tellor Inc. as its author
  for:
  - evidence-2
  - what
- id: bank-update
  source: '0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5'
  file: TellorDataBank.sol
  lines:
  - 41
  - 50
  has: _verifyOracleData( _attestData, _currentValidatorSet, _sigs );
  says: the data bank's updateOracleData verifies the attestation before it stores the data
  for:
  - evidence-2
  - what
- id: bank-verify
  source: '0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5'
  file: TellorDataBank.sol
  line: 139
  has: dataBridge.verifyOracleData(_attestData, _currentValidatorSet, _sigs);
  says: the data bank's only signature check is the data bridge's verifyOracleData
  for:
  - evidence-2
  - what
- id: bank-bridge
  call: '0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5'
  fn: dataBridge()(address)
  is: '0xffa3393be1e4b442fff6cd0df0794b0031e9cf65'
  says: the data bank's data bridge is this address
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ffa3393b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tellor data bridge in use (the token bridge and the data bank verify through it): a validator
    counts only when ecrecover returns its address from the stored set; the current set signs a set update that
    replaces a validator, and the guardian, a multisig wallet contract, can reset the set only once it is stale.
    Live at the block: initialized, the set is fresh. PQ-17 INFORMATIONAL: a validator leaves the set before its
    account takes real code. The team name rests on the verified sources of this contract and of the token bridge
    that names it. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig counts a validator only when ecrecover returns its stored address; updateValidatorSet replaces the set on the current set's signatures; stated live: initialized, set fresh, not stale"
  claims: "48ae0089b551d81b2d4edf0faae4be96a96575771a15719890e205b31977f165"
related: []
---

## What happens

Tellor's data bridge verifies oracle data for its token bridge and data bank when validators holding enough stored power sign with ECDSA. It is live: its validator set is fresh. A validator whose account takes real code stops counting until the set is replaced; an EIP-7702 delegation still counts.

## Evidence

- [_verifySig](https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code) recovers each validator signature with ecrecover and counts it only when it equals that validator's address.
- Tellor's [token bridge](https://etherscan.io/address/0x6ec401744008f4b018ed9a36f76e6629799ee50e#code) and [data bank](https://etherscan.io/address/0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5#code) verify withdrawals and oracle data through this contract.
- [updateValidatorSet](https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code) installs a new set that the current one signs; the guardian, a multisig wallet contract, can reset the set only once it is stale.

## Reviewer notes

### Mechanism

verifyOracleData (lines 449-487) and updateValidatorSet (395-442) require the supplied set to hash, with the threshold and timestamp, to lastValidatorSetCheckpoint, then call _checkValidatorSignatures (496-525). It reverts StaleValidatorSet when block.timestamp minus validatorTimestamp/1000 exceeds unbondingPeriod (503-505), skips empty signatures (509-511) and passes the others to _verifySig (553-564): sha256 of the digest, then ecrecover (192) in a copy of OpenZeppelin ECDSA 5.0.0. A zero result or a mismatch reverts InvalidSignature; powers are summed up to powerThreshold (516-524). A validator with real code recovers to zero: its signature reverts the call, and left empty its power is missing. At the block: initialized true, a checkpoint stored, powerThreshold 51,356, validatorTimestamp 1794899560990 (2026-11-17), unbondingPeriod 1,814,400 seconds (21 days); the guardian's reset call reverts ValidatorSetNotStale, so the set is fresh. updateValidatorSet replaces the set when the current set signs the new checkpoint (428-436). The guardian 0x39e4...9856, a MultiSigWalletWithDailyLimit whose owners were not read, can reset it through guardianResetValidatorSet (368-386) only once it is stale; if the validators left cannot reach the threshold, only that reset remains. init runs once (350-360) and has run. No function sets guardian or unbondingPeriod. TokenBridgeV2 0x6ec4...e50e (line 395) and TellorDataBank 0x5526...8fe5 (line 139) call verifyOracleData here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with real code: no isValidSignature in the source, _verifySig compares the recovered address only (lines 553-564), and neither form of the ERC-1271 selector is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover at line 192 forwards the gas left.
- Ruled out: a rated signature re-check: attestations are requested when relayed (the data bank takes one under 10 minutes old, the token bridge under 12 hours), and a validator can stop signing at any time.
- Ruled out: a closed or dormant path: init has run, a checkpoint is stored, the threshold is not zero, and the guardian's reset call reverts as not stale, so the set is inside its 21-day window.
- Ruled out: paths without signatures: init (once, by the deployer) and guardianResetValidatorSet (the guardian, a stale set only) store a checkpoint; neither verifies oracle data.
- Ruled out: citing the code family's replayed transaction: it is listed under the other deployment's row and this row's record lists no replay, so the card rests on the source.
- Ruled out: the copy 0xc69f4374...df1f8: other code (BlobstreamO) with its own state and its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
