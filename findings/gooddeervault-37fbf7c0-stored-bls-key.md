---
id: gooddeervault-37fbf7c0-stored-bls-key
format: 2
title: GoodDeer vault's stored BLS key exit fails after the fork
status: confirmed
severity: LOW
justification: "Stored BLS keys stop matching at the fork; the vault is dormant (no key stored) and the admin's setting fixes it."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef"
  name: "GoodDeerVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef#code
  proxy_of: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  copies: 1
  family:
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
action: "When assigning this vault a validator after the fork, set its new key with setValidatorPubKey."
evidence_level: source
checks:
- id: stored-key
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  line: 29
  has: "bytes public validatorPubKey;"
  says: "the vault stores its validator's 48-byte key"
  for: [what, evidence-1]
- id: exit-sends-key
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  lines: [214, 216]
  has: "abi.encodePacked(validatorPubKey, uint64(0))"
  says: "requestValidatorExit sends the stored key and a zero amount to EIP-7002"
  for: [what, evidence-1]
- id: predeploy-const
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  line: 22
  has: "address public constant EIP7002_PREDEPLOY = 0x00000961Ef480Eb55e80D19ad83579A64c007002;"
  says: "the exit request goes to the EIP-7002 withdrawal request predeploy"
  for: [what]
- id: exit-gate
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  line: 204
  has: "function requestValidatorExit() external payable onlyHolderOrAdmin nonReentrant {"
  says: "the NFT holder or the vault admin can request the exit"
  for: [what, notes]
- id: key-required
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  line: 206
  has: "require(validatorPubKey.length == 48, \"GoodDeerVault: Validator pubkey not assigned\");"
  says: "an exit request reverts unless a 48-byte key is stored"
  for: [what, justification, notes]
- id: initialize-key
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  lines: [81, 82]
  has: "validatorPubKey = _initialPubKey;"
  says: "initialization stores a key only when it is 48 bytes"
  for: [notes]
- id: set-key
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  lines: [111, 112]
  has: "require(msg.sender == goodDeerAdmin, \"GoodDeerVault: Only admin can set pubkey\");"
  says: "only the admin sets the key"
  for: [justification, action, notes]
- id: reset-key
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  lines: [154, 155]
  has: "require(msg.sender == goodDeerAdmin, \"GoodDeerVault: Only admin can reset vault\");"
  says: "only the admin resets the vault with a new key"
  for: [justification, notes]
- id: stored-key-value
  call: "0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef"
  fn: "validatorPubKey()(bytes)"
  is: "0x"
  says: "no key is stored at the block"
  for: [justification, notes]
- id: is-exit-requested
  call: "0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef"
  fn: "isExitRequested()(bool)"
  is: false
  says: "no exit was requested on this vault"
  for: [notes]
- id: vault-admin
  call: "0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef"
  fn: "goodDeerAdmin()(address)"
  is: "0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300"
  says: "the vault's admin"
  for: [admin, justification, action, notes]
- id: beacon-slot
  storage: "0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000006a7544009b3f9379dd879a8051701d7590982f4a"
  says: "the vault's EIP-1967 beacon slot holds the beacon 0x6a754400"
  for: [upgradeable, notes]
- id: beacon-owner
  call: "0x6a7544009b3f9379dd879a8051701d7590982f4a"
  fn: "owner()(address)"
  is: "0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300"
  says: "the beacon's owner, which can call upgradeTo, is the vault's admin"
  for: [admin, upgradeable, notes]
- id: upgrade-beacon
  source: "0x6a7544009b3f9379dd879a8051701d7590982f4a"
  file: "lib/openzeppelin-contracts/contracts/proxy/beacon/UpgradeableBeacon.sol"
  line: 52
  has: "function upgradeTo(address newImplementation) public virtual onlyOwner {"
  says: "the beacon's owner can replace the implementation"
  for: [upgradeable, notes]
- id: contract-name
  source: "0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02"
  file: GoodDeerVault1.5.1.sol
  line: 21
  has: "contract GoodDeerVault is ReentrancyGuard {"
  says: "the verified source names the contract GoodDeerVault"
  for: [name, what]
- id: spec-withdrawal
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request"
  says: "under EIP-8530 the consensus layer ignores a withdrawal request that names a BLS key"
  for: [what, evidence-2]
sources:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a293f3-5c06-7523-8329-e2a27c6ce9c7, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault stores a 48-byte validator key and sends it to the EIP-7002 predeploy for exit; under EIP-8530 a legacy BLS key no longer names the validator, so the request is dropped, matching PQ-25's stored-key case. The path is dormant at the block (validatorPubKey empty, isExitRequested false) and the live admin can set the new key or upgrade the beacon, so LOW holds."
  claims: "3ed3340cdac82e58d586f34c10d7f6d41ae4e8832b6baa243d71f69a30985830"
related: []
---

## What happens

This GoodDeer vault stores its validator's 48-byte BLS key and sends it to EIP-7002 to exit the validator. At EIP-8530's fork a withdrawal request that names a stored BLS key is dropped, so the exit does nothing. No key is stored at the block, so the path is dormant: the admin sets one.

## Evidence

- The [vault code](https://etherscan.io/address/0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02#code) sends its stored key to EIP-7002 when the holder or the admin requests an exit.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request) the consensus layer ignores a withdrawal request that names a BLS key.

## Reviewer notes

### Mechanism

requestValidatorExit (GoodDeerVault1.5.1.sol 204; NFT holder or admin) requires a 48-byte validatorPubKey (line 206) and calls EIP7002_PREDEPLOY (line 22) with abi.encodePacked(validatorPubKey, uint64(0)) (lines 214-216). The key is the one the vault stored (line 29), written at initialization when it is 48 bytes (lines 81-82) or by the admin (goodDeerAdmin() 0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300) with setValidatorPubKey (line 111) or resetVaultForReuse (line 154); it is not caller data, so the vault keys its exit by a key it stored before. At EIP-8530's fork every validator takes its registered XMSS key or a hash of its BLS key, so a stored BLS key no longer names the validator; process_withdrawal_request returns at once for a legacy key (the first 16 bytes not zero), so the request built from the stored key does nothing after the fork. At the block validatorPubKey() is empty and isExitRequested is false, so requestValidatorExit reverts at line 206: the path is dormant, and the admin's setValidatorPubKey opens it, with the new key (16 zero bytes and the 32-byte XMSS key). The beacon's owner (0x6a754400, also the admin) can upgrade the code (UpgradeableBeacon 52). Severity LOW: one known admin sets the key. project is empty: the verified source names Good Deer hardware card vaults, not a team.

### Checks

- eth_getCode at block 26,670,009: 321 bytes
- EIP-1967 beacon slot at block 26,670,009: beacon 0x6a7544009b3f9379dd879a8051701d7590982f4a, implementation() 0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02
- owner() of the beacon at block 26,670,009: 0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300
- Sourcify/Blockscout/Routescan for 0x37fbf7c0efdadbd70d5fedbf3ca642135564f7ef: not verified
- Sourcify/Blockscout/Routescan for 0x67aa4b6782f1068bcc4c4f37c2333e22784a6f02: verified, name GoodDeerVault
- value at block 26,670,009: 0.00 ETH + 0 priced tokens = $0
- validatorPubKey() at block 26,670,009: empty; isExitRequested() false; goodDeerAdmin() 0xb87b4d2c00ebfc6c2a7c379b447705b0bc160300

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: #4069: judgment written (dormant: no key stored).
- 2026-12-21: confirmed in #4103: every fact and check re-run at block 26,670,009; the beacon checks now read the vault's beacon 0x6a754400 itself; title, justification and What happens say the vault keys its exit by a stored key; LOW holds (a live admin sets the key, and the beacon owner can upgrade).
