---
id: ownablevalidator-00000000-ecdsa-validator
format: 2
title: Rhinestone validator leaves Nexus account owners open to a quantum attacker
status: candidate
severity: MEDIUM
justification: One ECDSA owner key per account approves operations; accounts can replace owners or the validator.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  name: "OwnableValidator"
  project: rhinestone
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code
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
- id: config
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 384
  has: address[] memory signers = CheckSignatures.recoverNSignatures(hash, data, _threshold);
  says: the account's user operations and ERC-1271 requests are checked through this library
  for:
  - what
- id: owner-match
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 394
  has: if (owners.contains(account, signers[i])) {
  says: each returned address counts only if it is one of the account's stored owners
  for:
  - evidence-1
  - what
  - whose
- id: v-pick
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 49
  - 52
  has: if (v == 0) {
  says: the signature's own v byte chooses between the ERC-1271 branch and ECDSA
  for:
  - notes
  - what
- id: ecdsa-branch
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  line: 63
  has: '_signer = ECDSA.tryRecover({ hash: dataHash, v: v, r: r, s: s });'
  says: a v of 27/28 is recovered with ECDSA and the result counted as the signer
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 267
  - 270
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: erc1271
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 117
  - 120
  has: ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)
  says: a v = 0 signature counts only if the signer's code returns the ERC-1271 magic value
  for:
  - notes
  - what
- id: purpose
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 14
  - 16
  has: Module that allows users to designate EOA owners
  says: the module guards users' own smart accounts
  for:
  - whose
- id: add
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 182
  - 202
  has: owners.push(account, owner);
  says: addOwner adds an owner for the calling account
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 214
  - 226
  has: owners.pop(account, prevOwner, owner);
  says: removeOwner removes an owner of the calling account
  for:
  - action
  - evidence-2
  - justification
- id: remove-guard
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 219
  has: if (ownerCount[account] == threshold[account]) {
  says: an owner cannot be removed while the owner count equals the threshold, so a new owner is added first
  for:
  - action
- id: uninstall
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 115
  - 130
  has: owners.pop(account, SENTINEL, owner);
  says: onUninstall clears the calling account's owner list and threshold
  for:
  - action
  - evidence-3
  - justification
- id: team
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 17
  has: '@author Rhinestone'
  says: the verified source names Rhinestone as its author
  for:
  - project
- id: acc-owners
  call: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  fn: getOwners(address)(address[])
  args:
  - '0x88bec4b7b766d2e00d275e76bf2d1af0aa9a5fdf'
  is:
  - '0x9330065a70e54ad29cf60c2c013e69900da13d73'
  says: account 0x88bec4b7 has one owner here, 0x9330065a
  for:
  - evidence-3
  - whose
- id: acc-thr
  call: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  fn: threshold(address)(uint256)
  args:
  - '0x88bec4b7b766d2e00d275e76bf2d1af0aa9a5fdf'
  is: '1'
  says: account 0x88bec4b7 needs one owner's signature
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x000000000013fdb5234e4e3162a810f54d9f7e98'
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

This validator approves operations and ERC-1271 signatures for accounts that install it: a threshold of the account's stored ECDSA owners must sign. A quantum attacker who recovers an owner key signs for the account; the account can replace its owners or remove the module.

## Evidence

- [_validateSignatureWithConfig](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) recovers signatures with ECDSA and counts only signers that are stored owners of the account.
- [addOwner and removeOwner](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) change only the calling account's owner list; a new owner is added before an old one is removed.
- Account [0x88be…5fdf](https://etherscan.io/address/0x88bec4b7b766d2e00d275e76bf2d1af0aa9a5fdf) has one owner, [0x9330…3d73](https://etherscan.io/address/0x9330065a70e54ad29cf60c2c013e69900da13d73), and needs one signature.

## Reviewer notes

### Mechanism

onInstall (lines 61-109) stores the threshold and owner list per msg.sender; onUninstall (lines 115-131) clears them. _validateSignatureWithConfig (lines 368-405) reads the account's threshold and calls CheckSignatures.recoverNSignatures (line 384). A signature with v of 0 names a contract signer asked through ERC-1271 (CheckNSignatures lines 49-52 and 117-120); any other is recovered with ECDSA.tryRecover (line 63) and counts only if it is a stored owner (line 394). validateUserOp (lines 258-277) and isValidSignatureWithSender (lines 287-301) both use this path. addOwner (lines 182-205) and removeOwner (lines 214-230) act on msg.sender; removeOwner refuses while the owner count equals the threshold (line 219).

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 931 accounts with this module installed net at the block; none also has a passkey validator installed. Nexus accounts also receive it as their default validator through ModuleInitialized events.
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.
- Team: the verified source names Rhinestone as its author (line 17), so project is rhinestone.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: filed for issue #2963.
