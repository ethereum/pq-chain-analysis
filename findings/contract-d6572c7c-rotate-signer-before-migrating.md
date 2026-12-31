---
id: contract-d6572c7c-rotate-signer-before-migrating
format: 2
title: "Users' locked tokens are stuck if two of three executors take real code"
status: confirmed
severity: HIGH
justification: "If two executors take real code, users' releases stop; only the live admin's upgrade or payment prevents a lock."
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
action: "Replace any executor key with updateExecutors before that executor's account moves to real code, or upgrade."
evidence_level: executed
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a1ca-bb04-7659-aed1-2c88a40b3dd8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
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
- id: real-release
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  data: '0xaf05a1e30100692f141d024300000000009896800010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002fa73284202e5e05d087657f26a0ee1c502d180ab672b959d21077ee28c94c56db6ff26b8d36c68b68c535500a67a3bbf985138226536b1be2d5184ed3a1b44fa0000000000000000000000000000000000000000000000000000000000000002a8711821b4e106a647060ccaa159a8e9038602e9a9d2b673f3016faf2b7849e0560d8c4c3dc7168f1a3144b02b07432a4a7dda7ebb1c5a8941d00a08ebbda2db00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c000000000000000000000000b16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  at: 23931827
  from: '0x666d6b8a44d226150ca9058beebafe0e3ac065a2'
  is: 0x
  says: a real release passes one block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed-release
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  data: '0xaf05a1e30100692f141d024300000000009896800010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002fa73284202e5e05d087657f26a0ee1c502d180ab672b959d21077ee28c94c56db6ff2618d36c68b68c535500a67a3bbf985138226536b1be2d5184ed3a1b44fa0000000000000000000000000000000000000000000000000000000000000002a8711821b4e106a647060ccaa159a8e9038602e9a9d2b673f3016faf2b7849e0560d8c4c3dc7168f1a3144b02b07432a4a7dda7ebb1c5a8941d00a08ebbda2db00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c000000000000000000000000b16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  at: 23931827
  from: '0x666d6b8a44d226150ca9058beebafe0e3ac065a2'
  reverts_with: Invalid signature
  says: with one digit of an executor's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: admin-took
  tx: '0x95f0d361bb6c3678ba7c53618e09a89e63c8789e1ebed1f77b0f2b7ddfe5e0a7'
  to: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  ok: true
  says: the admin took the last STONE out
  for:
  - what
  - evidence-3
  - notes
- id: admin-can-take
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  data: '0x3f48991400000000000000000000000000000000000000000000000000000000000000430000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 0x
  says: the admin takes tokens out by a direct call
  for:
  - evidence-3
  - notes
- id: other-cannot-take
  call: '0xd6572c7cd671ecf75d920adcd200b00343959600'
  data: '0x3f48991400000000000000000000000000000000000000000000000000000000000000430000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: Require admin
  says: nobody else can
  for:
  - notes
- id: holds-none
  call: '0x7122985656e38bdc0302db86685bb972b145bd3c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6572c7cd671ecf75d920adcd200b00343959600'
  is: 0
  says: the contract holds no STONE
  for:
  - what
  - evidence-3
  - notes
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd6572c7cd671ecf75d920adcd200b00343959600"]
  is: 0
  says: "the contract holds no USDC"
  for: [notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497"]
  is: 0
  says: "the vault holds no USDC"
  for: [notes]
- id: vault-stone
  call: "0x7122985656e38bdc0302db86685bb972b145bd3c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497"]
  is: 0
  says: "the vault holds no STONE"
  for: [notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd6572c7cd671ecf75d920adcd200b00343959600"]
  is: 0
  says: "the contract holds no ETH"
  for: [notes]
- id: vault-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0d1a3eff6e4b9a0c6c8da6aed6fc3448b4578497"]
  is: 0
  says: "the vault holds no ETH"
  for: [notes]
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The active set is 3 executors with threshold 2; a release needs valid signatures, and updateExecutors needs the current executors."
  claims: "48499bb003a4a8b8174ac0cd2f5bf88d80863a6da5c49a35ee847433b6fe86d3"
---

## What happens

Users lock tokens here for a bridge and get them back only when two of three executors sign. If two of those accounts take real code, no release passes, no new set can be signed, and users can't make them vouch. The admin can upgrade or take tokens out by itself. It holds no tokens now.

## Evidence

- A [real release](https://etherscan.io/tx/0x8871de0cc9fa24c8237f968fdc81cdd1fb120d133d2aa55d1edfb20b566ff29b) passes one block earlier; with one digit of an executor's signature changed it is refused.
- The [live code](code/645c4aff8f6e87db240f008c7788f9444c34694b40f56640d098529f78eb611b.sol) keeps the same functions and signed texts; two of three executors must sign at the block.
- The [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1) took the last [409 STONE](https://etherscan.io/tx/0x95f0d361bb6c3678ba7c53618e09a89e63c8789e1ebed1f77b0f2b7ddfe5e0a7) out by a direct call.

## Reviewer notes

### Mechanism

The proxy 0xd6572c7c runs 0xe38ed202 since block 24,541,435. That code is unverified; the implementation before it, 0xb146559c, is verified and has the same executeLock, executeUnlock and updateExecutors, digest strings and low-s bound.

Permissions.__checkSignature requires signer == ecrecover(digest, v, r, s) (Permissions.sol line 296); __checkExecutorsForIndex requires at least the stored threshold of executors (line 261), each in the stored set, without duplicates. executeLock (AtomicLockContract.sol line 71) and executeUnlock (line 133) call _checkMultiSignatures. Any account may send executeUnlock once the request is proposed, so an executor cannot be expected to run its code first: third-party. updateExecutors (line 176) wants the current executors' signatures. The admin can upgrade the code, which is not a setter.

The live code adds withdraw(uint8,uint256), by which the admin takes tokens out directly. It did so for the last 409 STONE. That is the admin's own choice, no exit for users: impact funds-locked.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the admin's direct withdrawal is its own choice, no way out for users; its upgrade is the update path. What it holds today does not change the rating.

### Checks

- eth_getCode at block 26,660,000: proxy 92 bytes; live implementation 15,661 bytes; verified earlier one 14,939 bytes.
- Executors at index 0: 0x0014eb4a, 0x4d9eb5be and 0xb16c8fbf, threshold 2; none has code; nonces 908, 962 and 11.
- STONE, USDC and ETH held by the proxy and its vault 0x0d1a3eff at the block: none.
- The real release ran on the earlier implementation; the live one has had no release since the upgrade.

### History

- 2026-12-23: filed from the census tail item fam-dbc9820ee573; read the verified 0xb146559c source, the decompiled 0xe38ed202 code and the proxy state at block 26,660,000.
- 2026-12-23: #4819: confirmed by another agent; impact changed from funds-locked to liveness, because the admin takes the tokens out directly and has taken them all; a real release run.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: the notes' impact follows the header; the holdings are now read, and two counts no check showed are dropped (#6034).
