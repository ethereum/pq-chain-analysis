---
id: kernel-d85f3591-ecdsa-beside-passkey
format: 2
title: Kernel account keeps an ECDSA signer permission beside its passkey root
status: candidate
severity: LOW
justification: The passkey root can uninstall the ECDSA signer permission in one operation; until then the key approves.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"
  name: "Kernel"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xbac849bb641841b44e965fb01a4bf5f074f84b4d
  proxy_of: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1060
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Uninstall the ECDSASigner permission and its policies from the account, keeping its passkey root validator.
evidence_level: source
checks:
- id: root
  call: '0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4'
  fn: rootValidator()(bytes21)
  is: '0x017ab16ff354acb328452f1d445b3ddee9a91e9e69'
  says: the account's root validator is the WebAuthn validator
  for:
  - evidence-1
  - justification
  - what
- id: root-installed
  call: '0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  - '0x'
  is: true
  says: the passkey validator is installed as the account's root validator
  for:
  - evidence-2
  - what
- id: passkey-contract
  source: '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  file: src/WebAuthnValidator.sol
  line: 25
  has: contract WebAuthnValidator is IValidator {
  says: the root validator is WebAuthnValidator
  for:
  - evidence-1
  - what
- id: passkey-curve
  source: '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  file: src/WebAuthnValidator.sol
  line: 23
  has: This validator uses the P256 curve to validate signatures.
  says: the root validator checks P-256 WebAuthn signatures, not ECDSA
  for:
  - notes
  - what
- id: signer-log
  logs: '0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4'
  topic: '0xd21d0b289f126c4b473ea641963e766833c2f13866e4ff480abd787c100ef123'
  from: 26565162
  to: 26565162
  min: 1
  has: '0000000000000000000000006a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  says: the account installed the ECDSASigner module (type 6) in that block
  for:
  - evidence-3
  - what
- id: signer-source
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 20
  has: address owner = signer[id][msg.sender];
  says: the signer module reads the ECDSA key the wallet stored for the permission
  for:
  - evidence-3
  - what
- id: signer-recover
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 22
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: the signer module accepts the operation when ECDSA recovers that key
  for:
  - what
  - justification
- id: signer-uninstall
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  lines:
  - 57
  - 61
  has: delete signer[id][msg.sender];
  says: uninstalling the signer permission deletes the wallet's key
  for:
  - action
- id: kernel-uninstall
  source: '0xbac849bb641841b44e965fb01a4bf5f074f84b4d'
  file: src/Kernel.sol
  lines:
  - 443
  - 447
  has: onlyEntryPointOrSelfOrRoot
  says: the account itself or its root validator may uninstall modules
  for:
  - action
  - justification
- id: kernel-signer
  source: '0xbac849bb641841b44e965fb01a4bf5f074f84b4d'
  file: src/Kernel.sol
  line: 483
  has: '} else if (moduleType == 6) {'
  says: uninstallModule handles signer modules (type 6)
  for:
  - action
- id: upgrade
  source: '0xbac849bb641841b44e965fb01a4bf5f074f84b4d'
  file: src/Kernel.sol
  line: 146
  has: function upgradeTo(address _newImplementation) external payable onlyEntryPointOrSelfOrRoot {
  says: the account or its root validator can upgrade the implementation
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4'
  is: '714653824743861549'
  says: the account holds 0.71 ETH; the module holds none
  for:
  - evidence-3
  - whose
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Kernel account's root validator checks a passkey (P-256), but it also has the ECDSASigner permission installed, whose key signs with ECDSA. A quantum attacker who recovers that ECDSA key approves operations; the account's passkey root can uninstall the permission in one operation.

## Evidence

- The account's [root validator](https://etherscan.io/address/0x7ab16ff354acb328452f1d445b3ddee9a91e9e69#code) is WebAuthnValidator, which checks P-256 passkey signatures.
- The account installed [ECDSASigner](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) as a signer permission beside it; the module accepts operations when ECDSA recovers the wallet's key.
- The [Kernel implementation](https://etherscan.io/address/0xbac849bb641841b44e965fb01a4bf5f074f84b4d#code) lets the account or its root validator uninstall modules, so the passkey root can remove the signer permission.

## Reviewer notes

### Mechanism

The account is a Kernel proxy (implementation 0xbac849bb) whose rootValidator() returns 0x017ab16ff3... (WebAuthnValidator, P-256, src/WebAuthnValidator.sol line 23). Its ModuleInstalled logs at block 26,565,162 show it installed ECDSASigner (type 6) with SudoPolicy and TimestampPolicy (type 5) in the same transaction. ECDSASigner.checkUserOpSignature (lines 14-31) reads signer[id][msg.sender] (line 20) and accepts only when ECDSA.recover on the userOpHash (line 22) or its eth-signed form matches; checkSignature (lines 33-49) does the same for ERC-1271 (line 40). _signerOnUninstall (lines 57-61) deletes the wallet's key. Kernel's uninstallModule (src/Kernel.sol lines 443-447) is onlyEntryPointOrSelfOrRoot and handles signer modules (type 6, line 483), so the passkey root validator can uninstall the signer permission in one operation.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: 246 accounts at the block have both an ECDSA validator or signer module and a passkey validator installed; this account holds the most value among them, $1,060.
- Upgrade path: the scaffold's question is settled: the implementation has upgradeTo (src/Kernel.sol line 146), callable by the account or its root validator; the proxy admin slot is empty.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963; code_url points at the implementation's Sourcify page, where its verified source is.
