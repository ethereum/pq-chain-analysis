---
id: contract-d6572c7c-rotate-signer-before-migrating
format: 2
title: Atomic lock releases stop if its executor accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an executor moves its account to real code; the executors can replace their own set first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd6572c7cd671ecf75d920adcd200b00343959600"
  name: "AtomicLockContract"
  project:
  label:
  code: decompiled
  code_url: code/645c4aff8f6e87db240f008c7788f9444c34694b40f56640d098529f78eb611b.sol
  proxy_of: "0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Replace any executor key with updateExecutors before that executor's account moves to real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a1ca-bb04-7659-aed1-2c88a40b3dd8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: impl-slot
  storage: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  says: the proxy runs the implementation at 0xe38ed202 at the block
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: impl-code
  code: '0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  is: contract
  bytes: 15661
  says: the live implementation is a contract of 15,661 bytes
  for:
  - notes
- id: old-impl-code
  code: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  is: contract
  bytes: 14939
  says: the verified earlier implementation is a contract of 14,939 bytes
  for:
  - notes
- id: name-source
  source: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  file: contracts/lock/AtomicLockContract.sol
  line: 11
  has: contract AtomicLockContract is Permissions, ReqHelpers, UUPSUpgradeable {
  says: the verified earlier implementation is the AtomicLockContract contract
  for:
  - name
  - notes
- id: admin
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin who can upgrade the proxy at the block
  for:
  - admin
  - action
  - notes
- id: admin-code
  code: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - notes
- id: admin-nonce
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 239
  says: the admin account has sent 239 transactions, a live key
  for:
  - action
  - notes
- id: vault
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: getVault()(address)
  is: '0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497'
  says: the vault address set in the contract at the block
  for:
  - notes
- id: vault-code
  code: '0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497'
  is: contract
  bytes: 171
  says: the vault is a 171-byte Safe proxy contract
  for:
  - notes
- id: active-executors
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: getActiveExecutors()(address[],uint256,uint256,uint256)
  is:
  - - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
    - '0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096'
    - '0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  - '2'
  - '1'
  - '0'
  says: the active executor set has three executors and threshold 2
  for:
  - what
  - evidence-3
  - notes
- id: threshold
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: '2'
  says: the executor threshold at index 0 is 2
  for:
  - what
  - evidence-3
  - notes
- id: executors-for-index
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  - '0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096'
  - '0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  says: the executor set stored at index 0 has three addresses
  for:
  - what
  - evidence-3
  - notes
- id: executor-1-code
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: the first executor account has no code at the block
  for:
  - notes
- id: executor-1-nonce
  nonce: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: 908
  says: the first executor account has sent 908 transactions
  for:
  - notes
- id: executor-2-code
  code: '0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096'
  is: empty
  says: the second executor account has no code at the block
  for:
  - notes
- id: executor-2-nonce
  nonce: '0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096'
  is: 962
  says: the second executor account has sent 962 transactions
  for:
  - notes
- id: executor-3-code
  code: '0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  is: empty
  says: the third executor account has no code at the block
  for:
  - notes
- id: executor-3-nonce
  nonce: '0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  is: 11
  says: the third executor account has sent 11 transactions
  for:
  - notes
- id: ecdsa
  source: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  file: contracts/Permissions.sol
  line: 296
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each executor must equal the address ecrecover returns
  for:
  - what
  - evidence-1
  - justification
- id: threshold-source
  source: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  file: contracts/Permissions.sol
  line: 261
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: at least the stored threshold of executors must sign
  for:
  - what
  - evidence-1
  - justification
- id: execute-lock
  source: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  file: contracts/lock/AtomicLockContract.sol
  lines:
  - 71
  - 81
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeLock checks the executors' signatures
  for:
  - what
  - evidence-1
- id: execute-unlock
  source: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  file: contracts/lock/AtomicLockContract.sol
  lines:
  - 133
  - 143
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeUnlock checks the executors' signatures before paying
  for:
  - what
  - evidence-1
- id: update-executors
  source: '0xb146559c427a64c0dcbd92d9e10f444b90be7dfa'
  file: contracts/Permissions.sol
  lines:
  - 176
  - 192
  has: function updateExecutors(
  says: updateExecutors installs a new set approved by the current executors
  for:
  - action
  - evidence-2
  - justification
- id: live-update-selector
  selector: '0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)
  says: the live implementation has the updateExecutors selector
  for:
  - what
  - evidence-2
  - notes
- id: live-lock-selector
  selector: '0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  fn: executeLock(bytes32,bytes32[],bytes32[],address[],uint256)
  says: the live implementation has the executeLock selector
  for:
  - what
  - evidence-2
- id: live-unlock-selector
  selector: '0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)
  says: the live implementation has the executeUnlock selector
  for:
  - what
  - evidence-2
- id: live-string
  bytecode: '0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  has: 5369676e20746f20657865637574652061206275726e2d756e6c6f636b3a
  says: the live code carries the burn-unlock signature digest string
  for:
  - what
  - evidence-2
  - notes
- id: live-low-s
  bytecode: '0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the live code carries the ECDSA low-s bound
  for:
  - what
  - evidence-2
  - notes
- id: live-update-call
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)
  args:
  - []
  - 1
  - 1797803015
  - []
  - []
  - []
  - 0
  reverts_with: Does not meet threshold
  says: the live implementation reaches the executor threshold check
  for:
  - what
  - evidence-2
  - notes
- id: live-threshold-zero
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)
  args:
  - []
  - 0
  - 1797803015
  - []
  - []
  - []
  - 0
  reverts_with: Threshold must be greater than 0
  says: the live implementation rejects a zero threshold
  for:
  - notes
- id: live-unlock-call
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - []
  - []
  - []
  - 0
  reverts_with: Invalid reqId
  says: executeUnlock reverts on a request that was never proposed
  for:
  - notes
---

## What happens

The AtomicLock contract releases locked tokens only after a threshold of stored executors sign the request with ECDSA. Users submit those signatures; once enough executors' accounts have real code, the recovery fails and locked balances cannot be unlocked until the executors replace the set.

## Evidence

- executeUnlock and executeLock check the executors' ECDSA signatures before moving tokens: [Permissions.sol](https://etherscan.io/address/0xb146559c427a64c0dcbd92d9e10f444b90be7dfa#code).
- The live implementation 0xe38ed202 keeps the same functions and digest strings as the verified code: [code](code/645c4aff8f6e87db240f008c7788f9444c34694b40f56640d098529f78eb611b.sol).
- At the block, threshold 2 of 3 executor accounts and admin 0x000039dd are set: [code](code/645c4aff8f6e87db240f008c7788f9444c34694b40f56640d098529f78eb611b.sol).

## Reviewer notes

### Mechanism

The proxy 0xd6572c7c runs implementation 0xe38ed202 (EIP-1967 slot; admin 0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1, EOA nonce 239; vault 0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497, a 171-byte Safe proxy). The census family code is the earlier verified implementation 0xb146559c (AtomicLockContract); the proxy upgraded to 0xe38ed202 at block 24,541,435. The live implementation is unverified (decompiled at code/645c4aff...sol); its bytecode has the same executeLock/executeUnlock/updateExecutors selectors, digest strings and ECDSA low-s bound.

Permissions.__checkSignature requires signer == ecrecover(digest, v, r, s) (Permissions.sol line 296); __checkExecutorsForIndex requires executors.length >= the stored threshold (line 261), each executor in the stored set, no duplicates, and the set active. updateExecutors (line 176) replaces the set only with signatures from the current executors. executeLock (AtomicLockContract.sol line 71) and executeUnlock (line 133) call _checkMultiSignatures before recording a lock or paying the recipient. executeUnlock is callable by any account once the request is proposed; the executors do not send the transaction, so users who submit their signatures cannot make the executors' accounts vouch. The set is replaced only by the executors' own signatures, so the card says unfixed third-party. State at block 26,660,000: executors [0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c, 0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096, 0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5], threshold 2, activeSince 1, exeIndex 0 (EOAs, nonces 908, 962, 11); lockedBalanceOf records a STONE balance; the proxy and vault hold no ETH or priced token, so value.usd is 0. Calls at the block: updateExecutors with empty signatures reverts "Does not meet threshold"; threshold 0 reverts "Threshold must be greater than 0"; executeUnlock on an unproposed reqId reverts "Invalid reqId".

### Checks

- eth_getCode at block 26,660,000: proxy 92 bytes; live implementation 15,661 bytes (runtime hash 0x645c4aff...); earlier verified implementation 0xb146559c 14,939 bytes (0x2fbf4f89...).
- EIP-1967 slot = 0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b; getAdmin() = 0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1; getVault() = 0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497.
- getActiveExecutors() and executorsForIndex(0) return the three executors; exeThresholdForIndex(0) 2; all three have no code and nonces 908, 962, 11.
- Permissions.sol lines 176-192, 261, 296 and AtomicLockContract.sol lines 11, 71-81, 133-143 from the verified Sourcify source of 0xb146559c.
- Bytecode of 0xe38ed202 has the three selectors, the burn-unlock digest string and the low-s bound.
- EIP-1967 slot scan at block 26,660,000: 0xd6572c7c is the only proxy pointing to 0xe38ed202 and none points to 0xb146559c.

### History

- 2026-12-23: filed from the census tail item fam-dbc9820ee573; read the verified 0xb146559c source, the decompiled 0xe38ed202 code and the proxy state at block 26,660,000.
