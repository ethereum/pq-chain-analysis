---
id: managementupgradeable-d1e1dfea-rotate-signer-before-migrating
format: 2
title: KYC signers must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a KYC signer moves to real code; the owner can then grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1e1dfea781d8c70c32e4b1416bf7ef1f8c95abc'
  name: ManagementUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x9dcc5d0d994a951226b37c88d088b5e309e71333#code
  proxy_of: '0x9dcc5d0d994a951226b37c88d088b5e309e71333'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b2cce1d333f17708b7c8ab0fd2e1ec9be8bd4e8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the KYC signer permission to a new key and revoke the old one before that signer's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x9dcc5d0d994a951226b37c88d088b5e309e71333'
  file: ManagementUpgradeable.sol
  line: 1348
  has: address messageSigner = ECDSAUpgradeable.recover(hash, v_, r_, s_);
  says: isKYCPassed recovers the signer of the KYC signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: perm
  source: '0x9dcc5d0d994a951226b37c88d088b5e309e71333'
  file: ManagementUpgradeable.sol
  line: 1349
  has: return _permissions[messageSigner][MANAGEMENT_KYC_SIGNER];
  says: the answer is whether the recovered address holds the KYC signer permission
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0x9dcc5d0d994a951226b37c88d088b5e309e71333'
  file: ManagementUpgradeable.sol
  line: 800
  has: uint256 constant MANAGEMENT_KYC_SIGNER = 4;
  says: the KYC signer permission is number 4
  for:
  - what
- id: whitelist
  source: '0x9dcc5d0d994a951226b37c88d088b5e309e71333'
  file: ManagementUpgradeable.sol
  line: 1342
  has: if (_permissions[address_][MANAGEMENT_WHITELISTED_KYC]) {
  says: a whitelisted address passes without a signature
  for:
  - what
- id: setter
  source: '0x9dcc5d0d994a951226b37c88d088b5e309e71333'
  file: ManagementUpgradeable.sol
  lines:
  - 1296
  - 1297
  has: _permissions[address_][permission_] = value_;
  says: setPermission, called by the owner or an allowed address, sets any permission of any address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xd1e1dfea781d8c70c32e4b1416bf7ef1f8c95abc'
  fn: owner()(address)
  args: []
  is: '0x67a0e3c5b42b23348ee4424d838b377ff21135a3'
  says: the registry's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x67a0e3c5b42b23348ee4424d838b377ff21135a3'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x67a0e3c5b42b23348ee4424d838b377ff21135a3'
  min: 31
  says: the owner has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d1e1dfea, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17, a candidate: this proxy''s isKYCPassed accepts a KYC signer only on plain
    ECDSA and only if it holds permission 4; the owner can grant or revoke that permission with setPermission.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isKYCPassed recovers with ECDSA only (lines 1348-1349) against permission 4, which the owner, an EOA at the block, can reassign via setPermission (lines 1296-1297)"
  claims: "1a319c390442636071b9b48244b27f5c11699d3a4819dd64c741424362c4e6d1"
related: []
---

## What happens

This registry answers whether an address passed KYC: yes if it is whitelisted, else if a signature recovers to an address holding the KYC signer permission. A KYC signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isKYCPassed](https://etherscan.io/address/0x9dcc5d0d994a951226b37c88d088b5e309e71333#code) recovers the signer with ECDSA and returns whether it holds the KYC signer permission.
- [setPermission](https://etherscan.io/address/0x9dcc5d0d994a951226b37c88d088b5e309e71333#code) lets the owner grant or revoke any permission, including the KYC signer one.

## Reviewer notes

### Mechanism

The proxy runs ManagementUpgradeable. isKYCPassed (lines 1335-1351) returns true when the address holds permission 5 (whitelisted). Otherwise it requires an unexpired deadline, builds an EIP-712 hash of (address, deadline), recovers the signer with OpenZeppelin ECDSA (line 1348, plain ecrecover at line 608) and returns whether that signer holds permission 4, MANAGEMENT_KYC_SIGNER (line 1349). There is no ERC-1271 branch. setPermission (lines 1291-1299) lets the owner, or an address the owner allowed through setLimitSetPermission, set any permission of any address. The owner at the block is an account with no code that has sent 31 transactions. setKycWhitelists (lines 1264-1269) lets holders of permission 3 whitelist addresses directly, without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a KYC signer with code: isKYCPassed recovers with ECDSA only (line 1348).
- Ruled out: a fixed or tight gas amount: the recovery uses Solidity's ecrecover, which forwards the gas it needs (line 608).
- Ruled out: a signature another party already holds and the contract rechecks later: isKYCPassed is a view that only answers a question, and the KYC signer can stop signing at any time.
- Ruled out: the setup transactions after deployment (block 14,990,111) granted permission 152 to the owner and 151 to 0x9f55d1c770dcb65f85b8392a73b6690a67d2ad2f; neither holds permission 4 at the block.

### Questions

- Which addresses hold permission 4 (KYC signer) at block 26,438,999? The PermissionSet and PermissionsSet logs of this proxy from block 14,990,111 would show them; the owner and 0x9f55d1c770dcb65f85b8392a73b6690a67d2ad2f do not hold it.
- Which contracts call isKYCPassed on this registry, and whose funds or service depend on its answer?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
