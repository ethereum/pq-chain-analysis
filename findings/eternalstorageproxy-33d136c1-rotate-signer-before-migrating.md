---
id: eternalstorageproxy-33d136c1-rotate-signer-before-migrating
format: 2
title: AMB bridge validators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the Safe that owns the validator set can replace that
  validator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33d136c1501709ee020d7a8ca56d44dacb15e227'
  name: EternalStorageProxy
  label: 'deployed by Elastos: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x8a336a0acf05700185004c7f42101fc18c365d57#code
  proxy_of: '0x8a336a0acf05700185004c7f42101fc18c365d57'
  copies: 13
  family: f8c3d2957e462655817f1baa81826222
  upgradeable: 'yes'
  admin: '0xde4808f959d642754dac6c18ef2f082940080373'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator with removeValidator and addValidator before that validator's account moves to real
  code.
evidence_level: source
checks:
- id: impl
  call: '0x33d136c1501709ee020d7a8ca56d44dacb15e227'
  fn: implementation()(address)
  is: '0x8a336a0ACf05700185004C7F42101Fc18c365D57'
  says: the proxy delegates to the ForeignAMB implementation
  for:
  - proxy_of
  - what
- id: proxy-impl-src
  source: '0x33d136c1501709ee020d7a8ca56d44dacb15e227'
  file: EternalStorageProxy.sol
  lines:
  - 72
  - 74
  has: address _impl = implementation();
  says: every call is delegated to implementation()
  for:
  - proxy_of
- id: upgrade-to
  source: '0x33d136c1501709ee020d7a8ca56d44dacb15e227'
  file: EternalStorageProxy.sol
  lines:
  - 300
  - 301
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner
  says: the upgradeability owner can replace the implementation
  for:
  - upgradeable
- id: upg-owner
  call: '0x33d136c1501709ee020d7a8ca56d44dacb15e227'
  fn: upgradeabilityOwner()(address)
  is: '0xdE4808f959D642754dac6C18ef2F082940080373'
  says: the upgradeability owner is the Safe 0xde48...0373
  for:
  - upgradeable
- id: exec
  source: '0x8a336a0acf05700185004c7f42101fc18c365d57'
  file: ForeignAMB.sol
  lines:
  - 1383
  - 1384
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: executeSignatures checks the validators' signatures before running a message
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x8a336a0acf05700185004c7f42101fc18c365d57'
  file: ForeignAMB.sol
  line: 153
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: is-validator
  source: '0x8a336a0acf05700185004c7f42101fc18c365d57'
  file: ForeignAMB.sol
  line: 154
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be in the validator set
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0x8a336a0acf05700185004c7f42101fc18c365d57'
  file: ForeignAMB.sol
  line: 132
  has: uint256 requiredSignatures = _validatorContract.requiredSignatures();
  says: the number of signatures comes from the validator contract
  for:
  - what
- id: val-contract
  call: '0x33d136c1501709ee020d7a8ca56d44dacb15e227'
  fn: validatorContract()(address)
  is: '0xEfeEdba3047ED72eB3ccBe4D097bb319FFeDD78a'
  says: the bridge's validator contract
  for:
  - what
- id: req-2
  call: '0xefeedba3047ed72eb3ccbe4d097bb319ffedd78a'
  fn: requiredSignatures()(uint256)
  is: '2'
  says: two validator signatures are required at the block
  for:
  - what
- id: rotate
  source: '0x2db45ac597614be5adb75c26e0f427448856278a'
  file: BridgeValidators.sol
  lines:
  - 356
  - 364
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner adds and removes validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x2db45ac597614be5adb75c26e0f427448856278a'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: val-owner
  call: '0xefeedba3047ed72eb3ccbe4d097bb319ffedd78a'
  fn: owner()(address)
  is: '0xdE4808f959D642754dac6C18ef2F082940080373'
  says: the validator contract's owner is the Safe 0xde48...0373
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xde4808f959d642754dac6c18ef2f082940080373'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two signatures
  for:
  - evidence-2
  - what
- id: deleg
  code: '0xdc0046b52e2e38aee2271b6171ebb65ccd337518'
  is: delegation
  says: one validator holds an EIP-7702 delegation, which still recovers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33d136c1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EternalStorageProxy for ForeignAMB (verified): a message runs only with 2 of 6 validators'' ecrecover
    signatures, no ERC-1271; a 2-of-3 Safe owns the validator set and can add or remove validators. PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures\u2192hasEnoughValidSignatures ecrecovers 2 sigs checked by isValidator (ForeignAMB.sol 132-156); onlyOwner add/removeValidator; owner Safe 1.3.0 threshold 2; 6 validators."
  claims: "e89b2675a83c2daee763b18926bb63ee83d8b52df4e3fcbc4265f86a34fff113"
related: []
---

## What happens

This bridge runs a message from the other chain when two validators of a stored set sign it with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. A Safe that needs two owner signatures can replace validators.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x8a336a0acf05700185004c7f42101fc18c365d57#code) recovers each signature with ecrecover and requires the validator contract to accept the address.
- [addValidator and removeValidator](https://etherscan.io/address/0x2db45ac597614be5adb75c26e0f427448856278a#code) change the set; only its owner, a [Safe](https://etherscan.io/address/0xde4808f959d642754dac6c18ef2f082940080373) needing two signatures, may call them.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation() is ForeignAMB 0x8a33...5d57 (kept in its own storage slot, not the EIP-1967 slot). executeSignatures (line 1383) calls Message.hasEnoughValidSignatures (lines 125-158): it reads requiredSignatures from the validator contract (2 at the block), recovers each of the first two signatures with ecrecover (line 153), requires isValidator(recovered) (line 154) and distinct addresses. The validator contract 0xefee...d78a is another EternalStorageProxy running BridgeValidators 0x2db4...278a; it holds 6 validators. addValidator and removeValidator (lines 356-364) are onlyOwner (line 52); its owner is a Safe 1.3.0 0xde48...0373 with threshold 2. removeValidator needs validatorCount > requiredSignatures (6 > 2). The proxy's own upgradeability owner is the same Safe.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: hasEnoughValidSignatures has none (lines 125-158).
- Ruled out: a fixed gas amount: the source calls ecrecover as a Solidity builtin, and the scanner found no constant gas for it; no replay is listed for this code.
- Ruled out: a key-state problem: one validator, 0xdc00...7518, already holds an EIP-7702 delegation, which still recovers; the other five have no code at the block.
- Ruled out: a path closed for good: the bridge is initialized, the set has 6 validators and the owner Safe is live; the dossier shows no calls in the last 90 days, so the path is at most dormant.
- Ruled out: Safe owners 0xdc00...7518 and 0x79af...b11e are also validators; a Safe owner that moves to real code can still approve on chain (approveHash), so rotation stays possible.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
