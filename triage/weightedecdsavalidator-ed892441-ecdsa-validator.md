---
id: weightedecdsavalidator-ed892441-ecdsa-validator
format: 2
title: Kernel guardian validator leaves accounts open to a quantum attacker
status: candidate
severity: MEDIUM
justification: ECDSA guardians approve operations by weight; accounts can replace guardians or uninstall the module.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xed89244160cfe273800b58b1b534031699dfeeee"
  name: "WeightedECDSAValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code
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
action: Ship a post-quantum validator so Kernel accounts can replace their ECDSA guardians and uninstall this module.
evidence_level: source
checks:
- id: sig1271
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 293
  has: address signer = ECDSA.recover(hash, data[i * 65:(i + 1) * 65]);
  says: isValidSignatureWithSender recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: weight1271
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 294
  - 296
  has: totalWeight += guardian[signer][msg.sender].weight;
  says: the recovered guardian's weight is added and compared with the threshold
  for:
  - evidence-1
  - what
- id: opsig
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 232
  has: signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig[sig.length - 65:]);
  says: the last signature of a user operation is recovered with ECDSA
  for:
  - evidence-2
  - what
- id: opguard
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 242
  has: if (passed && guardian[signer][msg.sender].weight != 0) {
  says: the operation passes only if that signer is an enabled guardian
  for:
  - evidence-2
  - what
- id: approve
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 141
  - 142
  has: require(guardian[msg.sender][_kernel].weight != 0, "Guardian not enabled");
  says: a guardian can vote by its own call
  for:
  - what
- id: install
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 85
  - 95
  has: _addGuardians(_guardians, _weights, msg.sender);
  says: onInstall stores the calling account's guardians, threshold and delay
  for:
  - action
  - what
- id: renew
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 121
  - 139
  has: _addGuardians(_guardians, _weights, msg.sender);
  says: renew, called by the account, removes its guardians and installs a new set
  for:
  - action
  - evidence-3
  - justification
- id: uninstall
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 97
  - 105
  has: delete guardian[currentGuardian][msg.sender];
  says: onUninstall clears the calling account's guardians
  for:
  - action
  - evidence-3
  - justification
- id: perkernel
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 52
  has: mapping(address kernel => WeightedECDSAValidatorStorage) public weightedStorage;
  says: each user's account keeps its own guardian settings
  for:
  - whose
- id: acct
  call: '0xed89244160cfe273800b58b1b534031699dfeeee'
  fn: weightedStorage(address)(uint24,uint24,uint48,address)
  args:
  - '0x868a664d6fb0b2ffef025a5b85287ce469eef090'
  is:
  - '200'
  - '100'
  - '0'
  - '0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba'
  says: account 0x868a…f090 has total weight 200, threshold 100, no delay
  for:
  - evidence-3
- id: acctguard
  call: '0xed89244160cfe273800b58b1b534031699dfeeee'
  fn: guardian(address,address)(uint24,address)
  args:
  - '0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba'
  - '0x868a664d6fb0b2ffef025a5b85287ce469eef090'
  is:
  - '100'
  - '0xe687338f475f111c00bac4277697dfd1652f32d5'
  says: guardian 0x880c…8cba has weight 100 for that account
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed89244160cfe273800b58b1b534031699dfeeee'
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

This validator approves operations for each Kernel account that installs it when signatures from its ECDSA guardians reach a weight threshold. A quantum attacker who recovers a guardian key approves operations and moves the account's funds; the account can replace its guardians or remove the module.

## Evidence

- [isValidSignatureWithSender](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) recovers each signature with ECDSA and adds the guardian's weight.
- [validateUserOp](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) recovers the last signature with ECDSA and requires an enabled guardian.
- Account [0x868a…f090](https://etherscan.io/address/0x868a664d6fb0b2ffef025a5b85287ce469eef090) has total weight 200, threshold 100, and guardian [0x880c…8cba](https://etherscan.io/address/0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba) with weight 100.

## Reviewer notes

### Mechanism

weightedStorage (line 52) keeps each account's guardian settings. validateUserOp (lines 185-259) recovers each vote signature with ECDSA (lines 215-220), recovers the last signature over the eth-signed userOpHash (line 232), adds the guardian's weight (line 236), and returns success only when the weight reaches the threshold and the last signer is an enabled guardian (line 242). isValidSignatureWithSender (lines 280-304) recovers every signature with ECDSA (line 293) and adds guardian weights (line 294) until the threshold (line 295). onInstall (lines 85-95) stores the guardians, threshold and delay; renew (lines 121-139) replaces them for the calling account; onUninstall (lines 97-105) clears them.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: ModuleInstalled and ModuleUninstalled logs from block 19,000,000 to 26,600,000 leave 209 accounts with this module installed net at the block; 157 of them also have a passkey validator installed (P-256), while the guardian check here remains ECDSA.
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: filed for issue #2963.
