---
id: weightedvalidator-144f02c1-ecdsa-validator
format: 2
title: Kernel weighted validator lets a quantum attacker approve operations
status: candidate
severity: MEDIUM
justification: K1 guardians approve operations by ECDSA weight; accounts can renew guardians or remove the module.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  name: "WeightedValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code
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
action: Ship a post-quantum validator so Kernel accounts can renew guardians with post-quantum keys and remove this module.
evidence_level: source
checks:
- id: recover
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 155
  - 161
  has: if (ECDSA.recover(hash, sig) == signer) {
  says: a k1 signature is recovered with ECDSA and compared with the guardian's stored address
  for:
  - evidence-1
  - justification
  - what
- id: k1
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 245
  - 246
  has: sigCheck = _checkK1Sig(hash, sig[1:], address(bytes20(strg.encodedPublicKey)));
  says: a k1 guardian is checked against the 20-byte key stored for it
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 233
  has: 'return sigCheck && (currentApproval >= validatorStrg.threshold) ? 0 : 1;'
  says: the operation passes only when the signed weight reaches the account's threshold
  for:
  - evidence-2
  - justification
  - what
- id: r1
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 175
  has: bool isValid = WebAuthn.verifySignature(
  says: an r1 guardian is checked by WebAuthn and P256, not by ECDSA
  for:
  - notes
  - what
- id: isvalidsig
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 276
  - 292
  has: 'return currentApproval >= weightedStorage[msg.sender].threshold ? ERC1271_MAGICVALUE : ERC1271_INVALID;'
  says: the account's ERC-1271 answers use the same guardian check
  for:
  - what
- id: install
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 114
  - 124
  has: _addGuardians(guardianData, msg.sender);
  says: onInstall stores the calling account's guardians and threshold
  for:
  - action
  - what
- id: renew
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 126
  - 140
  has: _addGuardians(guardianData, msg.sender);
  says: renew, called by the account, installs a new guardian set and threshold
  for:
  - action
  - evidence-3
  - justification
- id: renewgate
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 127
  has: if (!_isInitialized(msg.sender)) revert NotInitialized(msg.sender);
  says: renew runs only for the account that calls it
  for:
  - action
- id: uninstall
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  lines:
  - 149
  - 153
  has: delete weightedStorage[msg.sender];
  says: onUninstall clears the calling account's guardian settings
  for:
  - action
  - evidence-3
  - justification
- id: peraccount
  source: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  file: src/WeightedValidator.sol
  line: 45
  has: mapping(address kernel => WeightedValidatorStorage) public weightedStorage;
  says: each account keeps its own guardian list, threshold and count
  for:
  - whose
- id: live
  call: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: weightedStorage(address)(uint24,uint24,uint32)
  args:
  - '0x63e3eb7757424eb5a17837910c438fc565a0ff41'
  is:
  - 1
  - 1
  - 1
  says: account 0x63e3…ff41 has total weight 1, threshold 1 and one guardian
  for:
  - evidence-3
- id: guardian0
  call: '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
  fn: guardian(uint256,address)(bytes1,uint24,bytes)
  args:
  - 0
  - '0x63e3eb7757424eb5a17837910c438fc565a0ff41'
  is:
  - '0x01'
  - 1
  - '0xd1d774ee4f73c5d7f680ce8af8a283e420339c35'
  says: that guardian is a k1 key of weight 1, 0xd1d7…9c35
  for:
  - evidence-3
- id: keycode
  code: '0xd1d774ee4f73c5d7f680ce8af8a283e420339c35'
  is: empty
  says: the guardian key holds no code at the block
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b'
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

This validator approves operations for each Kernel account that installs it when signatures from its k1 (ECDSA) or r1 (WebAuthn) guardians reach a weight threshold. A quantum attacker who recovers a k1 guardian key approves operations; the account can renew its guardians or remove the module.

## Evidence

- [_checkK1Sig](https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code) recovers a k1 guardian's signature with ECDSA and compares it with the stored guardian address.
- [validateUserOp](https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code) requires the signature check and the account's weight threshold.
- Account [0x63e3…ff41](https://etherscan.io/address/0x63e3eb7757424eb5a17837910c438fc565a0ff41) has one k1 guardian [0xd1d7…9c35](https://etherscan.io/address/0xd1d774ee4f73c5d7f680ce8af8a283e420339c35) of weight 1 and threshold 1.

## Reviewer notes

### Mechanism

weightedStorage (line 45) keeps each account's guardians and threshold. validateUserOp (lines 203-235) checks each guardian through _checkSigVote (lines 237-257): for type 0x01 it calls _checkK1Sig (lines 245-246), which recovers with ECDSA (lines 155-161); for type 0x02 it calls _checkR1Sig, which verifies with WebAuthn and P256 (lines 163-199). It returns success only when the last signature checks and the weight reaches the threshold (line 233). isValidSignatureWithSender (lines 276-292) uses _checkSig (lines 259-274) and the same threshold. onInstall (lines 114-124) stores guardians; renew (lines 126-140) replaces them; onUninstall (lines 149-153) clears them.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 277 accounts with this module installed net at the block; 233 of them also have a passkey validator installed, while the k1 path here remains ECDSA.
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: filed for issue #2963.
