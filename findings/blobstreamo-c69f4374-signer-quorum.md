---
id: blobstreamo-c69f4374-signer-quorum
format: 2
title: "Oracle relay trusts forgeable signatures of its validators"
status: confirmed
severity: MEDIUM
justification: "Forged keys would report any data; its deployer still controls the set-up."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  name: "BlobstreamO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc69f43741d379ce93bdaac9b5135ea3e697df1f8#code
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
action: "Don't initialize this relay; use one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "team"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  line: 291
  has: "/// @title BlobstreamO: Tellor Layer -> EVM, Oracle relay."
  says: "the verified source names it Tellor Layer's oracle relay"
  for: [what]
- id: "ecdsa"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  line: 174
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "signatures are recovered with the ecrecover precompile"
  for: [evidence-1, what, justification, action, notes]
- id: "match"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  lines: [554, 559]
  has: "return _signer == _recovered;"
  says: "a signature counts only when the recovered address equals the validator's address"
  for: [evidence-1, what, justification, action, notes]
- id: "power"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  lines: [509, 520]
  has: "if (_cumulativePower < _powerThreshold) {"
  says: "the powers of matching validators are summed and must reach the threshold"
  for: [what, notes]
- id: "stale"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  lines: [499, 501]
  has: "revert StaleValidatorSet();"
  says: "every signature check reverts once the set is older than the unbonding period"
  for: [evidence-2, what, notes]
- id: "unbonding"
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  fn: "unbondingPeriod()(uint256)"
  is: 0
  says: "the unbonding period is zero"
  for: [evidence-2, what, notes]
- id: "vtime"
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  fn: "validatorTimestamp()(uint256)"
  is: 1752850447854
  says: "the validator set's timestamp is 2025-07-18 in milliseconds"
  for: [what]
- id: "init"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  lines: [346, 356]
  has: "unbondingPeriod = _unbondingPeriod;"
  says: "init, callable once by the deployer, sets the threshold, timestamp, unbonding period and checkpoint"
  for: [evidence-2, what, justification, notes]
- id: "initialized"
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  fn: "initialized()(bool)"
  is: false
  says: "init has never been called, so it is still open"
  for: [evidence-2, what, justification, notes]
- id: "deployer"
  call: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  fn: "deployer()(address)"
  is: "0xf5c4c75b0876bee6930220a008362c208ea35ed0"
  says: "the deployer that can call init"
  for: [what, notes]
- id: "rotate"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  lines: [424, 431]
  has: "lastValidatorSetCheckpoint = _newCheckpoint;"
  says: "updateValidatorSet installs a new validator set signed by the current one"
  for: [justification]
- id: "name"
  source: "0xc69f43741d379ce93bdaac9b5135ea3e697df1f8"
  file: "BlobstreamO.sol"
  line: 296
  has: "contract BlobstreamO is ECDSA {"
  says: "the verified contract is named BlobstreamO"
  for: [name]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ECDSA power-weighted validation, a zero unbonding period that makes every check revert, and init open only to the deployer; MEDIUM fits."
  claims: "789c37762d3550bae4cb372ab0480868135be07c9b2e9b0d1c1bca9bfa044308"
related:
- blobstreamo-c69f4374-rotate-signer-before-migrating
---

## What happens

This Tellor relay accepts oracle data that validators with enough stored power sign with ECDSA. Its checks revert now, because its one-time init has not run; only its deployer can run it. A quantum attacker who then derives those keys can report any data.

## Evidence

- [_verifySig](https://etherscan.io/address/0xc69f43741d379ce93bdaac9b5135ea3e697df1f8#code) recovers each validator signature with ecrecover and counts it only when it matches that validator's address.
- [init](https://etherscan.io/address/0xc69f43741d379ce93bdaac9b5135ea3e697df1f8#code) has not run here and the unbonding period is zero, so signature checks revert as stale.

## Reviewer notes

### Mechanism

verifyOracleData and updateValidatorSet match the given set to the stored checkpoint and call _checkValidatorSignatures (492-521), which recovers each signature with ecrecover (174) and adds the power of each match. It first reverts as stale, since unbondingPeriod is zero. init, open to the deployer once, sets that period. No proxy. Rated MEDIUM (exposure rubric, step 3): the deployer decides whether it is ever used.

### Checks

- eth_getCode at block 26,700,000: 3,681 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc69f43741d379ce93bdaac9b5135ea3e697df1f8: verified, name BlobstreamO
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: every check reverts as stale.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: the deployer decides whether it is ever used.
