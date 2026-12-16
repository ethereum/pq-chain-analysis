---
id: kernel-d85f3591-ecdsa-beside-passkey
format: 2
title: Kernel account's ECDSA signer permission still signs messages beside its passkey
status: confirmed
severity: LOW
justification: The signer's operations have expired; only its message signatures remain, and the root can remove it in one operation.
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
action: Uninstall the ECDSASigner permission and its policies through the account's root validator.
evidence_level: source
checks:
- id: root
  call: '0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4'
  fn: rootValidator()(bytes21)
  is: '0x017ab16ff354acb328452f1d445b3ddee9a91e9e69'
  says: the account's root validator is the WebAuthn validator
  for:
  - evidence-1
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
  - evidence-1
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
  - evidence-2
  - what
- id: signer-source
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 20
  has: address owner = signer[id][msg.sender];
  says: the signer module reads the ECDSA key the wallet stored for the permission
  for:
  - evidence-2
  - what
- id: signer-recover
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 22
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: the signer module accepts the operation when ECDSA recovers that key
  for:
  - evidence-2
  - what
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
  - justification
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
  - notes
  - whose
- id: ts-config
  call: "0xb9f8f524be6ecd8c945b1b87f9ae5c192fdce20f"
  fn: timestampPolicyConfig(bytes32,address)(uint48,uint48)
  args: ["0x671f788700000000000000000000000000000000000000000000000000000000", "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"]
  is: [0, 1796574362]
  says: the permission's timestamp policy lets operations validate only until 1796574362 (2026-12-06 16:26 UTC), before the block
  for: [what, evidence-3, justification]
- id: ts-live
  call: "0xb9f8f524be6ecd8c945b1b87f9ae5c192fdce20f"
  fn: status(bytes32,address)(uint8)
  args: ["0x671f788700000000000000000000000000000000000000000000000000000000", "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"]
  is: 1
  says: the timestamp policy is still live for this permission
  for: [what, evidence-3]
- id: ts-op
  source: "0xb9f8f524be6ecd8c945b1b87f9ae5c192fdce20f"
  file: src/TimestampPolicy.sol
  line: 34
  has: "return packValidationData(config.validAfter, config.validUntil);"
  says: for an operation the policy returns its time window
  for: [what, evidence-3]
- id: ts-sig
  source: "0xb9f8f524be6ecd8c945b1b87f9ae5c192fdce20f"
  file: src/TimestampPolicy.sol
  line: 44
  has: "return 0;"
  says: for an ERC-1271 signature the policy returns no time window
  for: [what, evidence-3, justification]
- id: perm-enabled
  call: "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"
  fn: validationConfig(bytes21)((uint32,address))
  args: ["0x02671f788700000000000000000000000000000000"]
  is: [1, "0x0000000000000000000000000000000000000001"]
  says: the ECDSA signer permission is enabled at the account's current nonce
  for: [what, notes]
- id: perm-nonce
  call: "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"
  fn: currentNonce()(uint32)
  is: 1
  says: the account's validation nonce is 1, so the permission installed at nonce 1 is in force
  for: [what, notes]
- id: sig-flag
  source: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  file: src/Kernel.sol
  line: 333
  has: "if (PassFlag.unwrap(permissionFlag) & PassFlag.unwrap(SKIP_SIGNATURE) != 0) {"
  says: isValidSignature serves a permission unless its flag skips signatures
  for: [what, notes]
- id: sig-window
  source: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  file: src/core/ValidationManager.sol
  line: 585
  has: "if (block.timestamp < ValidAfter.unwrap(validAfter) || block.timestamp > ValidUntil.unwrap(validUntil)) {"
  says: an ERC-1271 check fails only outside the window the policies return
  for: [what, notes]
sources:
- who: "skylenet:T-01a27bce-c74f-7105-abdb-3ce3fc27bff5"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSASigner permission enabled at nonce 1; TimestampPolicy validUntil 1796574362 ends operations but line 44 leaves ERC-1271 unbounded; root uninstalls it"
  claims: "c27df94105eb33b248635550e0c1394ee7647656a366a9b2aa18826f5ff22566"
related: []
---

## What happens

This Kernel account's root validator checks a passkey (P-256); it also has an ECDSASigner permission. Its operations expired on 6 December 2026, but its ERC-1271 signatures have no time limit: a quantum attacker who recovers its ECDSA key signs messages, such as token permits, for the account.

## Evidence

- The account's [root validator](https://etherscan.io/address/0x7ab16ff354acb328452f1d445b3ddee9a91e9e69#code) is WebAuthnValidator, which checks P-256 passkey signatures.
- The account installed [ECDSASigner](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) as a signer permission beside it; the module accepts operations when ECDSA recovers the wallet's key.
- The permission's [timestamp policy](https://etherscan.io/address/0xb9f8f524be6ecd8c945b1b87f9ae5c192fdce20f#code) limits operations to before 6 December 2026, but returns no limit for ERC-1271 signatures (line 44).

## Reviewer notes

### Mechanism

The account is a Kernel proxy (implementation 0xbac849bb) whose rootValidator() returns 0x017ab16ff3... (WebAuthnValidator, P-256, src/WebAuthnValidator.sol line 23). Its ModuleInstalled logs at block 26,565,162 show it installed ECDSASigner (type 6) with SudoPolicy and TimestampPolicy (type 5) in the same transaction. ECDSASigner.checkUserOpSignature (lines 14-31) reads signer[id][msg.sender] (line 20) and accepts only when ECDSA.recover on the userOpHash (line 22) or its eth-signed form matches; checkSignature (lines 33-49) does the same for ERC-1271 (line 40). _signerOnUninstall (lines 57-61) deletes the wallet's key. Kernel's uninstallModule (src/Kernel.sol lines 443-447) is onlyEntryPointOrSelfOrRoot and handles signer modules (type 6, line 483), so the root validator can uninstall the signer permission in one operation. The permission (id 0x671f7887, flag 0) is enabled at the current nonce 1. TimestampPolicy returns validUntil 1796574362 (6 December 2026) for operations (line 34), so new operations no longer validate at the block, but returns 0 for signatures (line 44), and isValidSignature (Kernel.sol 333, ValidationManager.sol 585) then lets ECDSASigner decide. So the ECDSA key still signs ERC-1271 messages for the account. The root is itself a P-256 passkey, a separate exposure this card does not rate.

### Checks

- Header facts: this address alone, at block 26,600,000.
- Survey: 246 accounts at the block have both an ECDSA validator or signer module and a passkey validator installed; this account holds the most value among them, $1,060.
- Upgrade path: the scaffold's question is settled: the implementation has upgradeTo (src/Kernel.sol line 146), callable by the account or its root validator; the proxy admin slot is empty.
- Team: the verified source names no team, so project stays empty.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed for issue #2963; code_url points at the implementation's Sourcify page, where its verified source is.
- 2026-12-16: confirmed by parithosh's agent (#2983), corrected: the signer's operations expired on 6 December 2026 under its timestamp policy; its ERC-1271 signatures stay valid. LOW stands: the root removes it in one operation.
