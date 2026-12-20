---
id: gooddeervault-a072ccac-stored-bls-key
format: 2
title: GoodDeer vault cannot exit its validator once keys turn post-quantum
status: candidate
severity: LOW
justification: "Exits send the stored key, and a request naming a BLS key is ignored after the fork; the admin can set a new key."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  name: "GoodDeerVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462#code
  proxy_of: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  copies: 3
  family: "0x30b8b202df7a8c4a2681b638f9b69cf0528da4f6c26397f31bb58a50f4dc66c7"
  upgradeable: "yes"
  admin: "0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set each validator's new key with setValidatorPubKey before requesting its exit after the fork."
evidence_level: source
checks:
- id: stored-key
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  line: 35
  has: "bytes public validatorPubKey;"
  says: "the vault stores its validator's 48-byte key"
  for: [what, evidence-1]
- id: exit-sends-key
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  lines: [252, 254]
  has: "abi.encodePacked(validatorPubKey, uint64(0))"
  says: "requestValidatorExit sends the stored key and a zero amount to EIP-7002"
  for: [what, evidence-1, evidence-3]
- id: predeploy-const
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  line: 29
  has: "address public constant EIP7002_PREDEPLOY = 0x00000961Ef480Eb55e80D19ad83579A64c007002;"
  says: "the exit request goes to the EIP-7002 withdrawal request predeploy"
  for: [what]
- id: exit-gate
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  lines: [243, 245]
  has: "function requestValidatorExit() external payable onlyHolderOrAdmin nonReentrant {"
  says: "the NFT holder or the vault admin can request the exit"
  for: [what, notes]
- id: holder-or-admin
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  lines: [84, 89]
  has: "msg.sender == currentOwner || msg.sender == admin"
  says: "the caller must be the vault's NFT owner or its admin"
  for: [what]
- id: set-key
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  line: 158
  has: "function setValidatorPubKey(bytes calldata _pubKey) external onlyAdmin {"
  says: "the admin can set a new 48-byte key"
  for: [justification, action, notes]
- id: set-key-48
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  line: 159
  has: "require(_pubKey.length == 48, \"GoodDeerVault: Invalid BLS pubkey length\");"
  says: "the new key must be 48 bytes, the length of the post-quantum key too"
  for: [action]
- id: reset-key
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  line: 192
  has: "function resetVaultForReuse(bytes calldata _newPubKey) external onlyAdmin {"
  says: "the admin can reset the vault with a new key"
  for: [justification, action]
- id: initialize-key
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  lines: [114, 116]
  has: "validatorPubKey = _initialPubKey;"
  says: "the factory sets the initial 48-byte key at creation"
  for: [what, notes]
- id: admin
  call: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  fn: "admin()(address)"
  is: "0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300"
  says: "the vault's admin"
  for: [admin, justification, action]
- id: stored-key-value
  call: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  fn: "validatorPubKey()(bytes)"
  is: "0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"
  says: "the stored key is 48 bytes of 0x11"
  for: [notes]
- id: is-exit-requested
  call: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  fn: "isExitRequested()(bool)"
  is: true
  says: "an exit was requested on this vault"
  for: [notes]
- id: exit-tx
  tx: "0x86b379eeef0de70566c5a1c1bd2a80c237e4ec9a315fd213072084200ab35eca"
  to: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  ok: true
  says: "a holder's requestValidatorExit transaction succeeded"
  for: [notes, evidence-3]
- id: implementation-call
  call: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  fn: "implementation()(address)"
  is: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  says: "the vault proxy delegates to the verified GoodDeerVault"
  for: [proxy_of, name, what, evidence-1]
- id: beacon-slot
  storage: "0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7"
  slot: "0xbc71c79c31ecc4293f7742d458a8e514f52b7e6f98ef01f3e7b16869e5d4755b"
  is: "0x000000000000000000000000d187ec712b645d5d038201f55b8cea6b8f060ed1"
  says: "the proxy's beacon slot holds the GoodDeer beacon 0xd187ec71"
  for: [proxy_of, upgradeable]
- id: beacon-impl
  call: "0xd187ec712b645d5d038201f55b8cea6b8f060ed1"
  fn: "implementation()(address)"
  is: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  says: "the beacon returns this implementation"
  for: [proxy_of]
- id: beacon-owner
  storage: "0xd187ec712b645d5d038201f55b8cea6b8f060ed1"
  slot: "0x1"
  is: "0x000000000000000000000000b87b4d2c00ebfc6c2a7c379b447705b0bc160300"
  says: "the beacon's owner, which can call upgradeTo, is the vault's admin"
  for: [upgradeable, admin, justification, action]
- id: upgrade-beacon
  source: "0xcf67c33074134583dbd9bc09f4fbb11de52a33bd"
  file: GoodDeerBeaconFactory1.5.3.sol
  line: 147
  has: "function upgradeTo(address newImplementation) public {"
  says: "the beacon's owner can replace the implementation"
  for: [upgradeable, justification, action]
- id: contract-name
  source: "0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462"
  file: GoodDeerVault1.5.3.sol
  line: 28
  has: "contract GoodDeerVault is Initializable {"
  says: "the verified source names the contract GoodDeerVault"
  for: [name, what]
- id: spec-withdrawal
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request"
  says: "under EIP-8530 the consensus layer ignores a withdrawal request that names a BLS key"
  for: [what, evidence-2]
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a292b8-153d-710c-aba1-a993900a1b3e"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This GoodDeer vault stores a validator's 48-byte BLS key and sends it to EIP-7002 when the holder or the admin requests an exit. After EIP-8530 the chain ignores a request that names a BLS key, so the exit does nothing until the admin sets the validator's new key.

## Evidence

- The [vault](https://etherscan.io/address/0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462#code) stores a 48-byte BLS key and sends it to EIP-7002 when a holder or the admin requests an exit.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request) the consensus layer ignores a withdrawal request that names a BLS key.
- A holder's [requestValidatorExit transaction](https://etherscan.io/tx/0x86b379eeef0de70566c5a1c1bd2a80c237e4ec9a315fd213072084200ab35eca) on this vault succeeded with its stored key.

## Reviewer notes

### Mechanism

requestValidatorExit (line 243; onlyHolderOrAdmin: NFT owner or admin, lines 84-89) requires validatorPubKey to be 48 bytes (line 245) and calls EIP7002_PREDEPLOY (line 29) with abi.encodePacked(validatorPubKey, uint64(0)) (lines 252-254). validatorPubKey is set at initialization (line 115) and replaced by the admin with setValidatorPubKey (line 158) or resetVaultForReuse (line 192); the admin is 0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300, also the beacon owner (0xd187ec712b645d5d038201f55b8cea6b8f060ed1; upgradeTo, factory lines 147-151). Under the pq feature, process_withdrawal_request returns at once for a legacy key (is_legacy_pubkey: the first 16 bytes are not zero), and matches other requests on the 32 bytes after the zero prefix. So a request built from the stored BLS key does nothing on the consensus layer after the fork, and the admin must set the validator's new key (16 zero bytes and the 32-byte XMSS key) before requesting the exit. The stored key at the block is 48 bytes of 0x11; whether it is a placeholder is a question below.

### Checks

- eth_getCode at block 26,670,009: 421 bytes (the proxy), 395 bytes (the beacon)
- custom beacon slot 0xbc71c79c31ecc4293f7742d458a8e514f52b7e6f98ef01f3e7b16869e5d4755b: 0xd187ec712b645d5d038201f55b8cea6b8f060ed1; implementation() 0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462
- verified: 0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462 GoodDeerVault, 0xcf67c33074134583dbd9bc09f4fbb11de52a33bd GoodDeerBeaconFactory; not verified: 0xa072ccaca04f9a01a3eac60eb53ac254c4d90be7
- admin() at block 26,670,009: 0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300
- validatorPubKey() at block 26,670,009: 48 bytes of 0x11; isExitRequested true, hasClaimedExit true, exitBeneficiary 0x2d97d9519a18300d290720e0ab794f455d1e8993, tokenId 3
- the factory's totalVaultsCount() is 3 at the block; its three vaults (tokens 1, 2, 3) all point at 0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462 and store the 0x11 key
- Xatu traces: the vault called the withdrawal predeploy once, at block 26,102,287, with a 56-byte request whose key is the stored 0x11 bytes; transaction 0x86b379eeef0de70566c5a1c1bd2a80c237e4ec9a315fd213072084200ab35eca succeeded
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3953.

### Questions

- The vault's stored validatorPubKey is 48 bytes of 0x11; whether it is a placeholder and whether a validator is meant to be keyed to this vault is not established.
- copies is 3: the factory's three vaults (tokens 1, 2, 3) all point at 0xfab179ef5cf9e4a96bbb421376a11ab8a03d9462; 0xc4fc482f5f7b01ab3b051b2615c83f0fe53de9bd requested an exit at block 26,001,519 and isExitRequested is false at the block; whether all three are in use is not established.
- The team is not established: the verified source names Good Deer hardware card vaults and the factory GoodDeerBeaconFactory; project empty.
