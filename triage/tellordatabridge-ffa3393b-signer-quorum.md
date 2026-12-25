---
id: tellordatabridge-ffa3393b-signer-quorum
format: 2
title: "Tellor's data bridge trusts forgeable signatures of its validators"
status: candidate
severity: MEDIUM
justification: "Forged keys pass any withdrawal; the code is fixed, but the validators still sign and can move funds."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  name: "TellorDataBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a data bridge that checks post-quantum signatures and move the token bridge to it."
evidence_level: source
checks:
- id: "team"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  line: 295
  has: "/// @title TellorDataBridge: Tellor Layer -> EVM, Oracle relay."
  says: "the verified source names it Tellor Layer's oracle relay"
  for: [what]
- id: "signers"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [296, 299]
  has: "These signers are the validator set, who sign over every"
  says: "the source says the signers are Tellor Layer's validator set"
  for: [justification]
- id: "ecdsa"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  line: 192
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "signatures are recovered with the ecrecover precompile"
  for: [evidence-1, what, justification, action]
- id: "zero"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [193, 195]
  has: "return (address(0), RecoverError.InvalidSignature, bytes32(0));"
  says: "a recovery that returns the zero address is reported as an invalid signature"
  for: [what]
- id: "match"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [559, 563]
  has: "return _signer == _recovered;"
  says: "a failed recovery reverts and a signature counts only when it recovers to the validator's address"
  for: [evidence-1, what, justification, action]
- id: "mismatch"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [513, 515]
  has: "revert InvalidSignature();"
  says: "a supplied signature that does not match its validator reverts the whole check"
  for: [what]
- id: "nil"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [509, 511]
  has: "if (_sigs[_i].r == 0 && _sigs[_i].s == 0 && _sigs[_i].v == 0) { continue;"
  says: "a validator whose signature is left empty is skipped and adds no power"
  for: [what]
- id: "power"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [516, 524]
  has: "if (_cumulativePower < _powerThreshold) { revert InsufficientVotingPower();"
  says: "the powers of the validators that signed are summed and must reach the threshold"
  for: [evidence-1, what]
- id: "checkpoint"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [458, 466]
  has: ") != lastValidatorSetCheckpoint ) { revert SuppliedValidatorSetInvalid();"
  says: "the supplied validator set must hash to the stored checkpoint"
  for: [what]
- id: "stale"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [503, 505]
  has: "if (block.timestamp - (validatorTimestamp / MS_PER_SECOND) > unbondingPeriod) { revert StaleValidatorSet();"
  says: "every signature check reverts once the set is older than the unbonding period"
  for: [what]
- id: "rotate"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [428, 434]
  has: "_checkValidatorSignatures( _currentValidatorSet, _sigs, _newCheckpoint, powerThreshold ); lastValidatorSetCheckpoint = _newCheckpoint;"
  says: "updateValidatorSet stores a new set's checkpoint once the current set has signed it"
  for: [evidence-3, what, justification]
- id: "reset-guard"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [373, 378]
  has: "if (block.timestamp - (validatorTimestamp / MS_PER_SECOND) < unbondingPeriod) { revert ValidatorSetNotStale();"
  says: "only the guardian can reset the set, and only once it is stale"
  for: [evidence-3]
- id: "reset"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [382, 384]
  has: "lastValidatorSetCheckpoint = _validatorSetCheckpoint;"
  says: "the guardian's reset stores a new checkpoint without signatures"
  for: [evidence-3]
- id: "initialized"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "initialized()(bool)"
  is: true
  says: "init has been called, so it cannot run again"
  for: [what]
- id: "unbonding"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "unbondingPeriod()(uint256)"
  is: 1814400
  says: "the unbonding period is 1,814,400 seconds, 21 days"
  for: [what]
- id: "guardian"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "guardian()(address)"
  is: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  says: "the guardian at the block"
  for: [evidence-3]
- id: "guardian-code"
  code: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  is: "contract"
  bytes: 9021
  says: "the guardian is a contract of 9,021 bytes"
  for: [evidence-3]
- id: "guardian-src"
  source: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 412
  has: "contract MultiSigWalletWithDailyLimit is MultiSigWallet {"
  says: "the guardian's verified source is a multisig wallet"
  for: [evidence-3]
- id: "fresh"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "guardianResetValidatorSet(uint256,uint256,bytes32)()"
  args: [1, 1, "0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  reverts_with: "0x1c36ced2"
  says: "a reset by the guardian reverts ValidatorSetNotStale, so the set is younger than the unbonding period"
  for: [what]
- id: "tb-author"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 8
  has: "/// @author Tellor Inc."
  says: "the token bridge's verified source names Tellor Inc. as its author"
  for: [evidence-2, what]
- id: "tb-withdraw"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  lines: [275, 284]
  has: "_verifyWithdraw(_attestData, _valset, _sigs, _withdrawId);"
  says: "the token bridge's withdrawFromLayer first verifies the withdrawal attestation"
  for: [evidence-2, what]
- id: "tb-verify"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 395
  has: "dataBridge.verifyOracleData(_attestData, _valset, _sigs);"
  says: "that verification is the data bridge's check of validator signatures"
  for: [evidence-2, what]
- id: "tb-bridge"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "dataBridge()(address)"
  is: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  says: "the token bridge's data bridge at the block is this address"
  for: [evidence-2, what]
- id: "bank-author"
  source: "0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5"
  file: "TellorDataBank.sol"
  line: 8
  has: "@author Tellor Inc."
  says: "the data bank's verified source names Tellor Inc. as its author"
  for: [evidence-2, what]
- id: "bank-update"
  source: "0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5"
  file: "TellorDataBank.sol"
  lines: [41, 50]
  has: "_verifyOracleData( _attestData, _currentValidatorSet, _sigs );"
  says: "the data bank's updateOracleData verifies the attestation before it stores the data"
  for: [evidence-2, what]
- id: "bank-verify"
  source: "0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5"
  file: "TellorDataBank.sol"
  line: 139
  has: "dataBridge.verifyOracleData(_attestData, _currentValidatorSet, _sigs);"
  says: "the data bank's only signature check is the data bridge's verifyOracleData"
  for: [evidence-2, what]
- id: "bank-bridge"
  call: "0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5"
  fn: "dataBridge()(address)"
  is: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  says: "the data bank's data bridge is this address"
  for: [evidence-2, what]
- id: "recent"
  tx: "0xcc2c926ffcf14455079bf5667d1892883a1ade691410e5fd0e784810d959a998"
  to: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  ok: true
  says: "the validators signed a new set in block 26,615,138"
  for: [evidence-3, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- tellordatabridge-ffa3393b-rotate-signer-before-migrating
---

## What happens

Tellor's token bridge and data bank ask this contract whether validators with enough power signed a statement with ECDSA. A quantum attacker who derives those keys can report withdrawals that never happened and take the token bridge's funds.

## Evidence

- [_verifySig](https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code) recovers each validator signature with ecrecover and counts it only when it equals that validator's address.
- Tellor's [token bridge](https://etherscan.io/address/0x6ec401744008f4b018ed9a36f76e6629799ee50e#code) and [data bank](https://etherscan.io/address/0x5526e7e7cf982f5d3045daf18b7e813e4b7a8fe5#code) verify withdrawals and oracle data through this contract.
- [updateValidatorSet](https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code) installs a new set that the current one signs; the guardian, a multisig wallet contract, can reset the set only once it is stale.

## Reviewer notes

### Mechanism

verifyOracleData (449-487) and updateValidatorSet (395-442) require the given set to hash to the stored checkpoint, then _checkValidatorSignatures (496-525) recovers each signature with ecrecover over a sha256 digest and adds the power of each match up to powerThreshold. A set signed with forged keys also replaces the validators. No proxy. The guardian resets the set only once it is stale. Rated MEDIUM (exposure rubric, step 3): new contracts, which the live validators can move the funds to.

### Checks

- eth_getCode at block 26,700,000: 3,681 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xffa3393be1e4b442fff6cd0df0794b0031e9cf65: verified, name TellorDataBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: the summed power is checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
