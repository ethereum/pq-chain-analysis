---
id: contract-f12d77fb-rotate-signer-before-migrating
format: 2
title: Validator module's signer key must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key takes real code; validation then fails, but the signer can replace its
  key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  code: bytecode
  code_url: https://etherscan.io/address/0xf12d77fba4d3b6503cfe9be313718bcae5e491eb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the registry's signer key before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: sel-validate
  selector: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32)
  says: the module has the ERC-4337 validateUserOp entry point
  for:
  - evidence-1
  - what
- id: sel-1271
  selector: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: isValidSignatureWithSender(address,bytes32,bytes)
  says: the module has the ERC-1271 forwarding entry point
  for:
  - evidence-1
  - what
- id: module-type
  call: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: isModuleType(uint256)(bool)
  args:
  - 1
  is: true
  says: isModuleType(1) returns true, so the module is an ERC-7579 validator
  for:
  - what
- id: slot0
  storage: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  slot: 0
  is: '0x000000000000000000000000e9fd41162a64a81b42bd0b0c3dd9c92f1667bf74'
  says: slot 0 holds the registry address 0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74
  for:
  - evidence-1
  - what
- id: reg-signer
  call: '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74'
  fn: getRegistryAddress(bytes32)(address)
  args:
  - '0xf67b95023e5f48285ca64b989caa7ad6bdd535e129b49bf4baf054f2044aee26'
  is: '0xF95774907794880d84897BAC1Da197de591b133E'
  says: the registry returns 0xF95774907794880d84897BAC1Da197de591b133E for keccak256(smartBalanceConversionManager)
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0xf95774907794880d84897bac1da197de591b133e'
  is: empty
  says: the signer account has no code at the block, so it is an EOA
  for:
  - evidence-2
  - what
- id: signer-mgr
  call: '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74'
  fn: isManager(address)(bool)
  args:
  - '0xF95774907794880d84897BAC1Da197de591b133E'
  is: true
  says: the signer account is a manager of the registry at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-gate
  call: '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74'
  data: '0xb32e34f3f67b95023e5f48285ca64b989caa7ad6bdd535e129b49bf4baf054f2044aee260000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xc4230ae3'
  says: the registry setter reverts CallerNotManager for a non-manager caller
  for:
  - action
  - what
- id: setter-ok
  call: '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74'
  data: '0xb32e34f3f67b95023e5f48285ca64b989caa7ad6bdd535e129b49bf4baf054f2044aee260000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0xF95774907794880d84897BAC1Da197de591b133E'
  is: 0x
  says: the signer, a registry manager, can call the setter that replaces the key
  for:
  - action
  - justification
  - what
- id: val-ok
  call: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32)(uint256)
  args:
  - - '0x000000000000000000000000000000000000bEEF'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: 0
  override:
    '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74':
      stateDiff:
        '0x15676967011e0c203d00108914f916427b01c98504e6dad9a1b0f9e596dc1067': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: validateUserOp returns 0 for a test signature when the registry is overridden to return the test signer
  for:
  - evidence-3
  - what
- id: val-real
  call: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32)(uint256)
  args:
  - - '0x000000000000000000000000000000000000bEEF'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: 1
  says: with the real registry signer the same test signature returns 1
  for:
  - evidence-3
  - justification
  - what
- id: val-zero
  call: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32)(uint256)
  args:
  - - '0x000000000000000000000000000000000000bEEF'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  override:
    '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74':
      stateDiff:
        '0x15676967011e0c203d00108914f916427b01c98504e6dad9a1b0f9e596dc1067': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: 'a signature that recovers no address reverts with ECDSA: invalid signature'
  for:
  - evidence-3
  - justification
  - what
- id: sig1271-ok
  call: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: isValidSignatureWithSender(address,bytes32,bytes)(bytes4)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  from: '0x000000000000000000000000000000000000bEEF'
  is: '0x1626ba7e'
  override:
    '0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74':
      stateDiff:
        '0x15676967011e0c203d00108914f916427b01c98504e6dad9a1b0f9e596dc1067': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: isValidSignatureWithSender returns the ERC-1271 magic value when the registry returns the test signer
  for:
  - what
- id: sig1271-real
  call: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  fn: isValidSignatureWithSender(address,bytes32,bytes)(bytes4)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  from: '0x000000000000000000000000000000000000bEEF'
  is: '0xffffffff'
  says: with the real registry signer the same ERC-1271 call returns 0xffffffff
  for:
  - what
- id: byte-ecdsa
  bytecode: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  has: 60015afa
  says: the code calls the ecrecover precompile 0x01 with GAS, forwarding all gas
  for:
  - evidence-1
  - what
- id: byte-prefix
  bytecode: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: byte-key
  bytecode: '0xf12d77fba4d3b6503cfe9be313718bcae5e491eb'
  has: 736d61727442616c616e6365436f6e76657273696f6e4d616e61676572
  says: the code holds the registry key smartBalanceConversionManager
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f12d77fb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the card says unfixed: no-vouch, but its own what-3 and checks show the signer key is
    replaceable on a direct call behind a plain caller check (registry updateRegistryAddress 0xb32e34f3 gated by
    isManager; the signer 0xF957... is the sole manager and its call succeeds, writing the mapping slot the module
    reads), so the amended EIP-8151 covers ''a key that is replaced'' (patterns.md PQ-17; AGENTS.md fixed/) and
    the card should drop unfixed and belong in fixed/. (the card was edited after this answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ERC-7579 validator module (2,623 bytes, not a proxy, no upgrade): validateUserOp and isValidSignatureWithSender
    hash with the Ethereum signed message prefix, recover with ECDSA against registry.getRegistryAddress(keccak256(''smartBalanceConversionManager''))
    (registry 0xe9fd... at slot 0), and return success only on a match. The registry returns 0xF957...133E at the
    block, an EOA with no code; the module is called from bundler validation and ERC-1271 callers, so if the signer
    takes real code recovery fails and operations stop. The signer is itself a registry manager (isManager true)
    and can call the manager-gated setter (isManager; CallerNotManager otherwise) on a direct call before or after
    migrating, so the amended text covers it. PQ-17 INFORMATIONAL, impact liveness, candidate (bytecode evidence;
    one open question on which accounts have the module enabled). Refuter objected to unfixed: no-vouch because
    the signer can replace its own key on a direct call; reader agreed, dropped unfixed and rewrote what-2, justification,
    mechanism and ruled_out; resubmitted ACCEPTED. Covered: belongs in fixed/.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and isValidSignatureWithSender recover the registry's smartBalanceConversionManager with ECDSA; the signer 0xF957... is a registry manager and calls the manager-gated setter (CallerNotManager otherwise) to replace its key, so the amended text covers it."
  claims: "8b378137131f12a2457380c75050d39476b35645002d980b3cb94f45b9f9df80"
related: []
---

## What happens

This validator module accepts user operations and ERC-1271 signatures only if ECDSA recovers the signer its registry stores. If that signer takes real code, recovery fails and operations stop; the signer, a registry manager, can replace its key first. A registry manager can replace the key first.

## Evidence

- [Module code](https://etherscan.io/address/0xf12d77fba4d3b6503cfe9be313718bcae5e491eb#code): validateUserOp and isValidSignatureWithSender recover with ECDSA against the signer its registry stores.
- The [registry](https://etherscan.io/address/0xe9fd41162a64a81b42bd0b0c3dd9c92f1667bf74#code) returns 0xF957…133E for smartBalanceConversionManager; that account has no code and is a registry manager.
- [Module](https://etherscan.io/address/0xf12d77fba4d3b6503cfe9be313718bcae5e491eb) accepts a test signature only if the registry returns the signer; the real signer gives 1, a zero recovery reverts.

## Reviewer notes

### Mechanism

ERC-7579 validator module: onInstall, onUninstall, isInitialized, isModuleType (1 returns true), isValidSignatureWithSender and validateUserOp. validateUserOp decodes the ERC-4337 v0.6 UserOperation, requires the low byte of mapping slot 1 for userOp.sender to be zero (else reverts "Module is disabled"), hashes userOpHash with the Ethereum signed message prefix, calls ECDSA.recover and compares the recovered address with registry.getRegistryAddress(keccak256("smartBalanceConversionManager")); the registry is slot 0. Match returns 0; mismatch returns 1. isValidSignatureWithSender makes the same check for msg.sender, tries the raw hash then the eth-signed hash, and returns 0x1626ba7e on a match or 0xffffffff otherwise. ECDSA.recover calls ecrecover (0x01) with all gas and reverts "ECDSA: invalid signature" when no address is recovered. The registry returns 0xf957...133e at the block; setRegistryAddress is manager-gated (isManager slot 1, CallerNotManager otherwise) and the signer itself is a manager (slot 2 count 1). Under EIP-8151 ecrecover returns no address once the signer's account has real code, so ECDSA.recover reverts and both paths fail. The signer is itself a registry manager and can replace its key through the manager-gated setter on a direct call before or after migrating, so the key is replaceable and the amended text covers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: the code calls 0x01 with GAS (bytecode 60015afa), so PQ-14 does not apply.
- Ruled out: an ERC-1271 fallback for a signer with code: the module only recovers ECDSA and reverts on failure.
- Ruled out: a signature another party already holds (PQ-15): the signature is checked in the same call that uses it.
- Ruled out: a direct path that bypasses the signer: the six selectors are the whole interface; no owner function.
- Ruled out: the signer unset or dead: the registry returns 0xF957...133E at the block, and it has no code.
- Ruled out: the module disabled: the low byte of mapping slot 1 is zero for accounts that have not uninstalled it; a nonzero low byte reverts "Module is disabled".
- Ruled out: this address being an unused implementation: it is not a proxy or implementation; the module itself is called.
- Ruled out: use: the dossier has no use leads; the census table records 394 recoveries here, last at block 24,682,041 (a lead, not re-run); accounts need logs to enumerate.
- Ruled out: the key lost for good: the signer is a registry manager (slot 2 count 1) and can call the manager-gated setter (isManager; CallerNotManager otherwise) to replace its key on a direct call.

### Questions

- Which accounts have this module enabled and still call it? The slot 1 mapping cannot be enumerated without logs.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
