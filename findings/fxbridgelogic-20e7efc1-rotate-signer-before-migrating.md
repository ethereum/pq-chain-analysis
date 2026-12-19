---
id: fxbridgelogic-20e7efc1-rotate-signer-before-migrating
format: 2
title: FX bridge validators must replace keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Batches can stop only once a validator's account takes real code; the current set can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20e7efc18f4d03670edc2fd86b840ab2d01e030d'
  name: FxBridgeLogic
  code: verified
  code_url: https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code
  proxy_of: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  copies: 2
  family: f69a28ea1fcfa5b22cdd10e44e012435
  upgradeable: 'yes'
  admin: '0xf57d66aecf766b6dcba59deba5ab14c21ec1cdfd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have validators sign updateValset with a set that replaces a key before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  line: 275
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a validator signature counts only if ecrecover returns the stored validator address
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  lines:
  - 290
  - 291
  has: if (_v[i] != 0) {
  says: a validator whose signature is left out (v = 0) is skipped; a supplied signature that does not match reverts
  for:
  - evidence-1
  - what
- id: threshold
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  line: 299
  has: require(cumulativePower > _powerThreshold, "Submitted validator set signatures do not have enough power.");
  says: the signing validators' power must exceed the threshold
  for:
  - evidence-1
  - what
- id: batchsig
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  lines:
  - 181
  - 200
  has: checkValidatorSignatures(
  says: submitBatch checks the validators' signatures over the batch before paying out
  for:
  - what
- id: update
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  lines:
  - 123
  - 125
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset stores a new validator set after the current set's signatures pass the threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintline
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  line: 208
  has: IERC20MetadataUpgradeable(state_fxOriginatedToken).mint(_destinations[i], _amounts[i]);
  says: a batch of the FX token mints it to each destination
  for:
  - what
- id: addtoken
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  line: 79
  has: function addBridgeToken(address _tokenAddr) public onlyOwner returns (bool)
  says: the owner can add a bridge token
  for:
  - what
- id: notokens
  call: '0x20e7efc18f4d03670edc2fd86b840ab2d01e030d'
  fn: bridgeTokens(uint256)(address)
  args:
  - 0
  reverts: true
  says: the bridge token list is empty
  for:
  - what
- id: fxtoken
  call: '0x20e7efc18f4d03670edc2fd86b840ab2d01e030d'
  fn: state_fxOriginatedToken()(address)
  is: '0x097c90e1bafe4df4d0efdefd1a128b3246e452c2'
  says: the only other accepted token is the FX token
  for:
  - what
- id: fxowner
  call: '0x097c90e1bafe4df4d0efdefd1a128b3246e452c2'
  fn: owner()(address)
  is: '0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2'
  says: the FX token's owner is another address, not this bridge
  for:
  - what
- id: mintfail
  call: '0x097c90e1bafe4df4d0efdefd1a128b3246e452c2'
  data: '0x40c10f1900000000000000000000000020e7efc18f4d03670edc2fd86b840ab2d01e030d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x20e7efc18f4d03670edc2fd86b840ab2d01e030d'
  reverts: true
  says: the FX token refuses a mint from this bridge
  for:
  - what
- id: mintowner
  call: '0x097c90e1bafe4df4d0efdefd1a128b3246e452c2'
  data: '0x40c10f1900000000000000000000000020e7efc18f4d03670edc2fd86b840ab2d01e030d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same mint succeeds from the token's owner, so the refusal is about the caller
  for:
  - what
- id: owner
  call: '0x20e7efc18f4d03670edc2fd86b840ab2d01e030d'
  fn: owner()(address)
  is: '0xbea332584a468b462100f8bfe5b38b0573ef1e36'
  says: the bridge has an owner
  for:
  - what
- id: ownerlive
  nonce: '0xbea332584a468b462100f8bfe5b38b0573ef1e36'
  min: 1292
  says: the owner has sent 1,292 transactions
  for:
  - what
- id: notpaused
  call: '0x20e7efc18f4d03670edc2fd86b840ab2d01e030d'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: setter
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  lines:
  - 123
  - 125
  has: 'checkValidatorSignatures(_currentValidators, _currentPowers, _v, _r, _s, newCheckpoint, state_powerThreshold);'
  says: 'updateValset stores the new checkpoint only after the current validators'' signatures pass'
  for:
  - notes
- id: open-submit
  source: '0xe3b188a37cfab3980aeebfa0115eeb7f9773c419'
  file: contracts/FxBridgeLogic.sol
  lines:
  - 145
  - 149
  has: ') public nonReentrant {'
  says: 'submitBatch has no caller check, only a reentrancy guard'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-20e7efc1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if a validator moves its account to code, and the current set
    can replace keys with updateValset; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (FxBridgeLogic.sol:275) needs ecrecover to match each validator; updateValset (99-131) lets the current set replace a key; node reads confirm no tokens, FX mint refused, owner live"
  claims: "c330041f41dc0274271dd20cd28276b59774fd1c56c999b9af05750e612dff90"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: open-submit (submitBatch, any caller) pays destinations on validator ECDSA power; only updateValset (setter) or a proxy upgrade replaces the set; dormant state stated from mintfail/notokens"
  claims: "02e11687e7834e497f6c794e4280f1d3932e96fb8b115153a27d3da0bb4e9165"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch takes any caller (open-submit) and validators count only via plain ecrecover compared to the stored set (FxBridgeLogic.sol:275); only updateValset signed by the current set or a proxy upgrade replaces it; all 17 node checks re-ran ok at the block."
  claims: "02e11687e7834e497f6c794e4280f1d3932e96fb8b115153a27d3da0bb4e9165"
related: []
---

## What happens

Anyone may submit a batch; it pays out only if validators with enough power sign. A validator whose account takes real code cannot vouch, as its code does not run in that transaction. Only the current set or an upgrade replaces it, so batches stop. No batch pays out today; the owner can add a token.

## Evidence

- [verifySig](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) stores a new validator set once enough of the current set signs it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running FxBridgeLogic. checkValidatorSignatures (lines 284-300) loops over the supplied set; for each signature with v != 0 it calls verifySig, which compares the stored validator with plain ecrecover of the eth-signed hash (line 275) and reverts on a mismatch; the signing power must exceed state_powerThreshold (line 299). There is no ERC-1271 path. submitBatch (145-227) and updateValset (99-131) both rely on it; updateValset installs a new checkpoint signed by the current set, so a key can be replaced before its account moves to real code. Under EIP-8151 such a key recovers nothing; the submitter passes v = 0 for it and the others must exceed the threshold. State at the block: not paused; bridgeTokens is empty; the only accepted token is FX (0x097c...), whose owner is another address (0x3f2a...), so mint from this address reverts and every batch reverts; the owner (an account with 1,292 transactions) can add a token with addBridgeToken or change the FX token with setFxOriginatedToken, which reopens payouts. The proxy admin can upgrade. Amended text: submitBatch takes any caller (open-submit); the validator's code never runs there to vouch, and only updateValset (setter) or a proxy upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for validators with code: verifySig (lines 273-276) only compares the ecrecover result.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called by Solidity with all gas, so no fixed-gas fault.
- Ruled out: the implementation 0xe3b188a37cfab3980aeebfa0115eeb7f9773c419 is not this card: this address is the initialized proxy in use (owner set, a validator checkpoint stored).
- Ruled out: the FX token's owner, 0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2, is not covered here.
- Ruled out: the owner cannot change the validator set: only updateValset writes state_lastValsetCheckpoint (lines 62 and 125); if too many validators migrated unrotated, only a proxy upgrade would restore it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
