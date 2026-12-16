---
id: ownablevalidator-2483da3a-ecdsa-validator
format: 2
title: Rhinestone validator lets a quantum attacker take over accounts
status: candidate
severity: MEDIUM
justification: One ECDSA owner key per account approves operations; accounts can swap owners, so owners migrate.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x2483da3a338895199e5e538530213157e931bf06"
  name: "OwnableValidator"
  project: rhinestone
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2483da3a338895199e5e538530213157e931bf06#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ship a post-quantum validator so accounts can add a post-quantum owner and remove their ECDSA owners.
evidence_level: source
checks:
- id: rec
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 376
  - 377
  has: CheckSignatures.recoverNSignatures(ECDSA.toEthSignedMessageHash(hash), data, _threshold);
  says: the module recovers threshold-many signatures over the signed hash
  for:
  - evidence-1
  - what
- id: contains
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 387
  has: if (owners.contains(account, signers[i])) {
  says: a recovered signer counts only if it is a stored owner of the account
  for:
  - evidence-1
  - what
  - whose
- id: thr
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 393
  has: if (validSigners >= _threshold) {
  says: the operation passes when the owners that signed reach the threshold
  for:
  - what
- id: v0
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 49
  - 53
  has: _signer = address(uint160(uint256(r)));
  says: a signature with v of 0 names a contract signer in r
  for:
  - notes
  - what
- id: erc1271
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 88
  - 91
  has: ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)
  says: that contract signer is asked through ERC-1271
  for:
  - notes
  - what
- id: tryrec
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  line: 103
  has: '_signer = ECDSA.tryRecover({ hash: dataHash, v: v, r: r, s: s });'
  says: any other signature is recovered with ECDSA, whatever code the signer has
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 350
  - 357
  has: 1, // Address of `ecrecover`.
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: add
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 174
  - 176
  has: address account = msg.sender;
  says: addOwner acts on the calling account
  for:
  - action
  - evidence-2
  - justification
- id: push
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 194
  has: owners.push(account, owner);
  says: addOwner adds the new owner to the account's list
  for:
  - action
  - evidence-2
- id: remove
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 206
  - 218
  has: owners.pop(account, prevOwner, owner);
  says: removeOwner removes an owner from the calling account's list
  for:
  - action
  - evidence-2
- id: remove-guard
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 211
  has: if (ownerCount[account] == threshold[account]) {
  says: removeOwner reverts when the owner count equals the threshold, so a new owner is added first
  for:
  - action
- id: uninstall
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 114
  - 122
  has: owners.popAll(account);
  says: onUninstall clears the calling account's owner list and threshold
  for:
  - action
  - evidence-3
  - justification
- id: purpose
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 14
  - 16
  has: Module that allows users to designate EOA owners
  says: the module guards users' own smart accounts
  for:
  - whose
- id: author
  source: '0x2483da3a338895199e5e538530213157e931bf06'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 17
  has: '@author Rhinestone'
  says: the verified source names Rhinestone as its author
  for:
  - project
- id: acc-owners
  call: '0x2483da3a338895199e5e538530213157e931bf06'
  fn: getOwners(address)(address[])
  args:
  - '0x1f6646aa857ff83b25eab46b549ddb7578b008c1'
  is:
  - '0xd8e3c1bf8e86fbac3956c8464113ddf6bd839617'
  says: account 0x1f6646aa has one owner here, 0xd8e3c1bf
  for:
  - evidence-3
  - whose
- id: acc-thr
  call: '0x2483da3a338895199e5e538530213157e931bf06'
  fn: threshold(address)(uint256)
  args:
  - '0x1f6646aa857ff83b25eab46b549ddb7578b008c1'
  is: '1'
  says: account 0x1f6646aa needs one owner's signature
  for:
  - evidence-3
- id: signer-code
  code: '0xd8e3c1bf8e86fbac3956c8464113ddf6bd839617'
  is: empty
  says: the owner 0xd8e3c1bf has no code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2483da3a338895199e5e538530213157e931bf06'
  is: '0'
  says: the module holds no ETH; the money is in the accounts that use it
  for:
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This validator approves operations and ERC-1271 signatures for each account that installs it: a threshold of the account's stored ECDSA owners must sign. A quantum attacker who recovers an owner key signs for the account; the account can replace its owners or remove the module.

## Evidence

- [_validateSignatureWithConfig](https://etherscan.io/address/0x2483da3a338895199e5e538530213157e931bf06#code) recovers the signatures with ECDSA and counts only signers that are stored owners.
- [addOwner and removeOwner](https://etherscan.io/address/0x2483da3a338895199e5e538530213157e931bf06#code) change only the calling account's owner list; a new owner is added before an old one is removed.
- Account [0x1f66…08c1](https://etherscan.io/address/0x1f6646aa857ff83b25eab46b549ddb7578b008c1) has one owner, [0xd8e3…9617](https://etherscan.io/address/0xd8e3c1bf8e86fbac3956c8464113ddf6bd839617), and needs one signature.

## Reviewer notes

### Mechanism

onInstall (lines 61-108) stores the threshold and owner list per msg.sender; onUninstall (lines 114-127) clears them. _validateSignatureWithConfig (lines 360-399) reads the account's threshold and calls CheckSignatures.recoverNSignatures on the eth-signed hash (lines 376-377). A signature with v of 0 names a contract signer asked through ERC-1271 (CheckNSignatures lines 49-53 and 88-91); any other is recovered with ECDSA.tryRecover (line 103) and counts only if it is a stored owner (line 387). The threshold check is line 393; validateUserOp (lines 250-267) and isValidSignatureWithSender (lines 277-295) both use this path. addOwner (lines 174-197) and removeOwner (lines 206-224) act on msg.sender; removeOwner refuses while the owner count equals the threshold (line 211).

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 5,800 accounts with this module installed net at the block; none also has a passkey validator installed.
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.
- Team: the verified source names Rhinestone as its author (line 17), so project is rhinestone.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: filed for issue #2963.
