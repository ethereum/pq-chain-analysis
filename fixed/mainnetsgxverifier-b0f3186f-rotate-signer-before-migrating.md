---
id: mainnetsgxverifier-b0f3186f-rotate-signer-before-migrating
format: 2
title: Taiko SGX verifier refuses an instance key that takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an SGX instance account takes real code; the owner can add a new instance and delete
  the old.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  name: MainnetSgxVerifier
  project: taiko
  code: verified
  code_url: https://etherscan.io/address/0x81dfea931500cdcf0460e9ec45fa283a6b7f0838#code
  proxy_of: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  copies: 1
  upgradeable: 'yes'
  admin: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new SGX instance and delete the old one before an instance account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 159
  has: address oldInstance = ECDSA.recover(
  says: verifyProof recovers the proof signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: batch
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 210
  has: if (oldInstance != ECDSA.recover(signatureHash, signature)) {
  says: verifyBatchProof also requires ECDSA recovery to equal the named instance
  for:
  - evidence-1
  - what
- id: valid
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 166
  has: if (!_isInstanceValid(id, oldInstance)) revert SGX_INVALID_INSTANCE();
  says: verifyProof requires the recovered signer to be a valid registered instance
  for:
  - evidence-1
  - what
- id: stored
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 265
  has: if (instance != instances[id].addr) return false;
  says: the recovered address is compared with the stored instance address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 266
  - 267
  has: block.timestamp <= instances[id].validSince + INSTANCE_EXPIRY;
  says: an instance is valid only until validSince plus INSTANCE_EXPIRY
  for:
  - evidence-1
  - what
- id: days
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 32
  has: uint64 public constant INSTANCE_EXPIRY = 365 days;
  says: INSTANCE_EXPIRY is 365 days
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 142
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: throws
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: ECDSA.recover reverts when the recovery is invalid
  for:
  - what
- id: replace
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 168
  - 170
  has: _replaceInstance(id, oldInstance, newInstance);
  says: a proof naming a new instance address replaces the stored key
  for:
  - what
- id: replace2
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 256
  - 259
  has: instances[id] = Instance(newInstance, uint64(block.timestamp));
  says: _replaceInstance stores the new instance key with a fresh validSince
  for:
  - what
- id: add
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 92
  - 95
  has: function addInstances(address[] calldata _instances) external onlyOwner returns (uint256[] memory)
  says: addInstances is owner-only and adds trusted instances
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delete
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 102
  - 104
  has: function deleteInstances(uint256[] calldata _ids) external onlyFromOwnerOrNamed(LibStrings.B_SGX_WATCHDOG)
  says: deleteInstances lets the owner or the sgx watchdog delete an instance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: register
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 120
  - 122
  has: function registerInstance(V3Struct.ParsedV3QuoteStruct calldata _attestation) external returns (uint256)
  says: registerInstance adds an instance after verifying its attestation
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  fn: owner()(address)
  is: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  says: the owner at the block is 0x75ba76403b13b26ad1bec70d6ee937314eeacd0a
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
- id: owner-code
  code: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  is: contract
  says: the owner is a contract
  for:
  - action
  - evidence-3
  - justification
- id: owner-impl
  storage: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004347df63bdc82b8835fc9ff47bc5a71a12cc0f06'
  says: the owner is an ERC-1967 proxy running 0x4347df63bdc82b8835fc9ff47bc5a71a12cc0f06
  for:
  - notes
- id: owner-exec
  bytecode: '0x4347df63bdc82b8835fc9ff47bc5a71a12cc0f06'
  has: 09c5eabe
  says: the owner implementation has an execute(bytes) selector
  for:
  - notes
- id: sgxwatchdog
  call: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  fn: resolve(bytes32,bool)(address)
  args:
  - '0x7367785f7761746368646f670000000000000000000000000000000000000000'
  - true
  is: '0x0000000000000000000000000000000000000000'
  says: the sgx watchdog name resolves to no address
  for:
  - action
  - evidence-2
- id: nextid
  call: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  fn: nextInstanceId()(uint256)
  is: 198
  says: 198 instances have been registered, ids 0 to 197
  for:
  - evidence-3
  - what
- id: inst197
  call: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  fn: instances(uint256)(address,uint64)
  args:
  - 197
  is:
  - '0xcd59182392cf6f8c8f9ee2e2b5399cc60c6d6aca'
  - 1748241311
  says: instance 197 holds 0xcd59182392cf6f8c8f9ee2e2b5399cc60c6d6aca with validSince 1748241311
  for:
  - what
- id: probe
  call: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  fn: instancesState()(uint256,uint256)
  is:
  - 1748241311
  - 0
  override:
    '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81':
      code: '0x6000600052600060205260006040525b60c660405110156100775760405160605260fc60805260406060205460a01c67ffffffffffffffff1660a05260005160a051111561004e5760a0516000525b426301e1338060a05101101515610069576020516001016020525b60405160010160405261000f565b60406000f3'
  says: a probe over stored instances 0-197 returns max validSince 1748241311 and 0 unexpired
  for:
  - evidence-3
  - what
- id: blockts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block timestamp is 1794969479
  for:
  - evidence-3
  - what
- id: tier
  call: '0x579f40d0be111b823962043702cabe6aaa290780'
  fn: getAddress(uint64,bytes32)(address)
  args:
  - 1
  - '0x746965725f736778000000000000000000000000000000000000000000000000'
  is: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  says: the address manager resolves tier_sgx to this address
  for:
  - notes
- id: impl
  storage: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000081dfea931500cdcf0460e9ec45fa283a6b7f0838'
  says: the proxy runs implementation 0x81dfea931500cdcf0460e9ec45fa283a6b7f0838
  for:
  - notes
- id: paused
  call: '0xb0f3186fc1963f774f52ff455dc86aedd0b31f81'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: no1271
  selector: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no1271legacy
  selector: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: gasall
  bytecode: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call forwards all remaining gas with GAS STATICCALL
  for:
  - notes
- id: team
  source: '0x81dfea931500cdcf0460e9ec45fa283a6b7f0838'
  file: contracts/layer1/mainnet/rollup/verifiers/MainnetSgxVerifier.sol
  line: 12
  has: security@taiko.xyz
  says: the verified source names Taiko's security contact
  for:
  - project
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
- who: r-b0f3186f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MainnetSgxVerifier proxy 0xb0f3186f (implementation 0x81dfea93, its own row): the Taiko SGX verifier
    trusts stored SGX instance ECDSA keys that the owner can add or delete; an instance whose account takes real
    code stops signing until replaced. INFORMATIONAL PQ-17 migration notice; dormant at the block because all 198
    instances are expired (a call check over the instances mapping returns max validSince 1748241311 and 0 unexpired),
    and the owner 0x75ba7640... is a contract (proxy to 0x4347...0f06 with execute(bytes)) while sgx_watchdog is
    zero, so only the owner can delete. Holds /bin/bash. Refuter agreed with no objection; no corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SgxVerifier recovers ECDSA against stored instance addresses with no ERC-1271 path; the owner contract can add and delete instances and all 198 are expired at the block."
  claims: "288d0725c0dd72a5ab304a3c343c6387676819489f000613c5379f2ed2a85d3b"
related: []
---

## What happens

Taiko's SGX verifier accepts a proof only when ECDSA recovers a stored, unexpired SGX instance. An instance account that takes real code stops recovering, so its proofs fail until its key is replaced; an EIP-7702 delegation still works. All 198 instances are expired at this block.

## Evidence

- The [verified source](https://etherscan.io/address/0x81dfea931500cdcf0460e9ec45fa283a6b7f0838#code) recovers the proof signer with ECDSA and requires it to match a stored, unexpired SGX instance.
- [addInstances](https://etherscan.io/address/0x81dfea931500cdcf0460e9ec45fa283a6b7f0838#code) and deleteInstances let the owner add and delete instances; registerInstance adds one after an attestation.
- The [owner](https://etherscan.io/address/0x75ba76403b13b26ad1bec70d6ee937314eeacd0a) is a contract; all 198 registered instances are expired at this block.

## Reviewer notes

### Mechanism

MainnetSgxVerifier runs behind the ERC-1967 proxy at this address. verifyProof (SgxVerifier.sol lines 141-171) parses the 89-byte proof, recovers the signer with OpenZeppelin ECDSA.recover (line 159) and requires _isInstanceValid(id, oldInstance) (line 166). verifyBatchProof does the same with ECDSA.recover(signatureHash, signature) (line 210) and the same instance check (line 214). _isInstanceValid (lines 263-268) compares the recovered address with instances[id].addr (line 265) and requires validSince <= block.timestamp <= validSince + INSTANCE_EXPIRY (365 days, line 32). Under EIP-8151 ecrecover returns nothing once the recovered account has real code; ECDSA treats a zero recovery as InvalidSignature (ECDSA.sol lines 139-142) and ECDSA.recover reverts via _throwError (lines 88-92); a 7702 delegation still recovers. The stored key is replaceable: addInstances is onlyOwner (92-95), deleteInstances allows the owner or the named sgx_watchdog, which resolves to zero (102-104), registerInstance adds an attested instance (120), and _replaceInstance rewrites instances[id] when the old instance signs a proof naming a new instance (168-169, 256-259). At block 26,438,999: nextInstanceId is 198, owner is 0x75ba76403b13b26ad1bec70d6ee937314eeacd0a (a contract), paused is false, and a probe over stored instances 0-197 returns max validSince 1748241311 and 0 unexpired at block timestamp 1794969479.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation holds neither isValidSignature selector (no1271, no1271legacy), and both verify functions compare only the ECDSA recovery.
- Ruled out: a fixed gas amount: the implementation bytecode calls the precompile with GAS STATICCALL (gasall), forwarding all remaining gas; no replay is listed for this address.
- Ruled out: a signature re-checked after another party relied on it: the proof carries its signature in the same call that verifies it.
- Ruled out: a path closed for good: every stored instance is expired at the block (probe), but the owner can add one with addInstances and anyone can register one by attestation (add, register, owner); dormant, not closed.
- Ruled out: an unused implementation: this is the ERC-1967 proxy to 0x81dfea931500cdcf0460e9ec45fa283a6b7f0838 with 198 instances registered (impl, nextid), and AddressManager resolves tier_sgx to it (tier).
- Ruled out: an EIP-8151 gas failure alone: no replay of this address is listed, and the recovery forwards all remaining gas.
- Ruled out: stored instance accounts already contracts: all 198 instance addresses have empty code at the block (eth_getCode).
- Ruled out: a dead owner: owner() is a contract (owner, owner-code) whose implementation 0x4347df63bdc82b8835fc9ff47bc5a71a12cc0f06 has execute(bytes) (owner-impl, owner-exec).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
