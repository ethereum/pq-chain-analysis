---
id: thresholdsigningmultisig-520abdf3-rotate-signer-before-migrating
format: 2
title: Signer keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A listed signer whose account takes real code stops counting; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  name: ThresholdSigningMultisig
  code: verified
  code_url: https://etherscan.io/address/0x1319a7ead12735ed55dc7ddaf163190976ef7794#code
  proxy_of: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  copies: 1
  upgradeable: 'no'
  admin: '0x8543a95262afab66eba77d6c23d9db9e53ea6e1a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner call replaceSigner for each signer before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 12
  has: contract ThresholdSigningMultisig is
  says: the contract is named ThresholdSigningMultisig
  for:
  - name
- id: recover
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 139
  has: address recovered = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 140
  has: if (!isSigner[recovered]) {
  says: a recovered address that is not a listed signer makes the check fail
  for:
  - evidence-1
  - justification
  - what
- id: thr
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 137
  has: for (uint16 i = 0; i < threshold; i++) {
  says: as many signatures are checked as the threshold
  for:
  - what
- id: exec
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 112
  has: require(isValidSignature(_hash, signature) == MAGICVALUE, "Invalid Signature");
  says: execute requires a valid signature check
  for:
  - what
- id: replace
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 221
  has: function replaceSigner(address oldSigner, address newSigner) public onlyOwner {
  says: the owner can replace a signer
  for:
  - action
  - justification
  - what
- id: impl
  bytecode: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  has: 1319a7ead12735ed55dc7ddaf163190976ef7794
  says: the runtime code embeds the implementation address
  for:
  - notes
- id: owner
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: owner()(address)
  args: []
  is: '0x8543a95262afab66eba77d6c23d9db9e53ea6e1a'
  says: owner() reads this address
  for:
  - action
  - justification
  - what
- id: thrv
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: threshold()(uint16)
  args: []
  is: '5'
  says: the threshold reads 5
  for:
  - what
- id: nonce
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: nonce()(uint256)
  args: []
  is: '1'
  says: the multisig's nonce reads 1
  for:
  - notes
- id: iss0
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x0d8e749825d33a8aa74e3ee3418c51131f657061'
  is: 'true'
  says: signer 1 of the list read is a listed signer
  for:
  - what
- id: code0
  code: '0x0d8e749825d33a8aa74e3ee3418c51131f657061'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: nn0
  nonce: '0x0d8e749825d33a8aa74e3ee3418c51131f657061'
  is: '0'
  says: signer 1 has sent no transaction
  for:
  - what
- id: iss1
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x38285705f9803dec1b5a12dca3c71e1376e6b43f'
  is: 'true'
  says: signer 2 of the list read is a listed signer
  for:
  - what
- id: code1
  code: '0x38285705f9803dec1b5a12dca3c71e1376e6b43f'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: nn1
  nonce: '0x38285705f9803dec1b5a12dca3c71e1376e6b43f'
  is: '0'
  says: signer 2 has sent no transaction
  for:
  - what
- id: iss2
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x0faf7fbce8190dad202d5d0814991c95dda05799'
  is: 'true'
  says: signer 3 of the list read is a listed signer
  for:
  - what
- id: code2
  code: '0x0faf7fbce8190dad202d5d0814991c95dda05799'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: nn2
  nonce: '0x0faf7fbce8190dad202d5d0814991c95dda05799'
  is: '0'
  says: signer 3 has sent no transaction
  for:
  - what
- id: iss3
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0xbe4c436d6a529083f11617e5c9047d3a4c011c96'
  is: 'true'
  says: signer 4 of the list read is a listed signer
  for:
  - what
- id: code3
  code: '0xbe4c436d6a529083f11617e5c9047d3a4c011c96'
  is: empty
  says: signer 4 has no code
  for:
  - what
- id: nn3
  nonce: '0xbe4c436d6a529083f11617e5c9047d3a4c011c96'
  is: '0'
  says: signer 4 has sent no transaction
  for:
  - what
- id: iss4
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x1521306737097f808581c0d9e92fbd1c5c56cd24'
  is: 'true'
  says: signer 5 of the list read is a listed signer
  for:
  - what
- id: code4
  code: '0x1521306737097f808581c0d9e92fbd1c5c56cd24'
  is: empty
  says: signer 5 has no code
  for:
  - what
- id: nn4
  nonce: '0x1521306737097f808581c0d9e92fbd1c5c56cd24'
  is: '0'
  says: signer 5 has sent no transaction
  for:
  - what
- id: iss5
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x641ccbc3b83caa6b6353bdf64a5939ebccbc39e8'
  is: 'true'
  says: signer 6 of the list read is a listed signer
  for:
  - what
- id: code5
  code: '0x641ccbc3b83caa6b6353bdf64a5939ebccbc39e8'
  is: empty
  says: signer 6 has no code
  for:
  - what
- id: nn5
  nonce: '0x641ccbc3b83caa6b6353bdf64a5939ebccbc39e8'
  is: '0'
  says: signer 6 has sent no transaction
  for:
  - what
- id: iss6
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0xbb926b38da2651e982bd5306c1ba912e5a96010e'
  is: 'true'
  says: signer 7 of the list read is a listed signer
  for:
  - what
- id: code6
  code: '0xbb926b38da2651e982bd5306c1ba912e5a96010e'
  is: empty
  says: signer 7 has no code
  for:
  - what
- id: nn6
  nonce: '0xbb926b38da2651e982bd5306c1ba912e5a96010e'
  is: '0'
  says: signer 7 has sent no transaction
  for:
  - what
- id: iss7
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x03e988dbd71de8a8dbf565788bb566c5d4046a07'
  is: 'true'
  says: signer 8 of the list read is a listed signer
  for:
  - what
- id: code7
  code: '0x03e988dbd71de8a8dbf565788bb566c5d4046a07'
  is: empty
  says: signer 8 has no code
  for:
  - what
- id: nn7
  nonce: '0x03e988dbd71de8a8dbf565788bb566c5d4046a07'
  is: '0'
  says: signer 8 has sent no transaction
  for:
  - what
- id: iss8
  call: '0x520abdf324eac526a66c7a53a172efc998f0a3a8'
  fn: isSigner(address)(bool)
  args:
  - '0x39648630fbdc1b211c2359f2b57f1e81f1d42b1a'
  is: 'true'
  says: signer 9 of the list read is a listed signer
  for:
  - what
- id: code8
  code: '0x39648630fbdc1b211c2359f2b57f1e81f1d42b1a'
  is: empty
  says: signer 9 has no code
  for:
  - what
- id: nn8
  nonce: '0x39648630fbdc1b211c2359f2b57f1e81f1d42b1a'
  is: '0'
  says: signer 9 has sent no transaction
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
- who: r-0x520abdf3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A listed signer whose account takes real code stops counting; the owner
    can replace it first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature ecrecovers each of threshold signatures against isSigner (ThresholdSigningMultisig.sol:137-140); replaceSigner is onlyOwner (:221); threshold 5 and signer state were read."
  claims: "381aad357ad3773960a8401e97ed5fc5911c2a20d9eee84e21a23e23c292c9f3"
related: []
---

## What happens

The multisig runs a call when ecrecover signatures from listed signers reach its threshold, which reads 5. A listed signer whose account takes real code stops counting. The owner can replace signers. The signers read have no code and have sent no transaction.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1319a7ead12735ed55dc7ddaf163190976ef7794#code) recovers each signature with ecrecover and checks it against the listed signers.

## Reviewer notes

### Mechanism

recover and member: each signature is recovered with ecrecover and its address must be a listed signer. replace: replaceSigner is owner-only. owner: the owner reads the address stated. impl: the clone runs the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner, thrv, nonce and the signer state were read through this address, not the implementation's storage.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
