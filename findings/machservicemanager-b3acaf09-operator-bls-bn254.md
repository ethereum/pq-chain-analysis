---
id: machservicemanager-b3acaf09-operator-bls-bn254
format: 2
title: "Mach service manager trusts BN254 operator signatures quantum can forge"
status: confirmed
severity: LOW
justification: "Forged operator keys change only this contract's records; a proxy upgrade can replace the check."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb3acaf09a1b801e36655b786da4eaa6ae9f5dc37"
  name: "MachServiceManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3acaf09a1b801e36655b786da4eaa6ae9f5dc37#code
  proxy_of: "0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xedcb095d4f59a3f4f3a605f758df188a175390cb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the check to a post-quantum aggregate signature and have operators register post-quantum keys."
evidence_level: source
checks:
- id: call
  source: '0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc'
  file: src/core/MachServiceManager.sol
  line: 303
  has: checkSignatures(
  says: confirmAlert checks the operators' aggregate BLS signature with checkSignatures
  for:
  - what
  - evidence-1
  - notes
- id: gate
  source: '0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc'
  file: src/core/MachServiceManager.sol
  line: 280
  has: 'onlyAlertConfirmer'
  says: only the address the owner names may submit; the modifier runs before the signature check
  for:
  - notes
- id: record
  source: '0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc'
  file: src/core/MachServiceManager.sol
  line: 331
  has: bool success = _messageHashes[alertHeader.rollupChainID].add
  says: after the check, it records the result
  for:
  - what
  - evidence-1
  - notes
- id: pairing
  source: '0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc'
  file: lib/eigenlayer-middleware/src/libraries/BN254.sol
  line: 218
  has: staticcall(sub(gas(), 2000), 8
  says: the check ends in the BN254 pairing precompile (address 8)
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0xb3acaf09a1b801e36655b786da4eaa6ae9f5dc37'
  fn: owner()(address)
  is: '0x4e9bb2be300005a6dfd80645afa6be58c4f0a41b'
  says: the contract owner
  for:
  - notes
- id: rc
  call: '0xb3acaf09a1b801e36655b786da4eaa6ae9f5dc37'
  fn: registryCoordinator()(address)
  is: '0xdc7e13f1a2bd0346d741e932caa341ab6ec21e92'
  says: the operators' BLS keys and stakes come from this RegistryCoordinator
  for:
  - notes
- id: unpaused
  call: '0xb3acaf09a1b801e36655b786da4eaa6ae9f5dc37'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'paused() reads 0: the signed path is not paused'
  for:
  - notes
- id: proxy-admin-owner
  call: '0xedcb095d4f59a3f4f3a605f758df188a175390cb'
  fn: owner()(address)
  is: '0xf443ea9ef763f9da302a356c946f5c7e5cb6c077'
  says: the proxy admin's owner, who can upgrade the implementation and with it the signature check
  for:
  - notes
  - action
- id: admin-owner-key
  code: '0xf443ea9ef763f9da302a356c946f5c7e5cb6c077'
  is: empty
  says: the proxy admin's owner is a plain key at the block
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: confirmAlert stores only an alert hash after checkSignatures (BN254 pairing); the owner can remove alerts; the proxy admin owner can upgrade"
  claims: "1dbb2a57e78a30070d6b2e9ab370b138a7a06be88126b547d3c2b42f22d2f44b"
related: []
---

## What happens

This Mach service manager records a rollup alert as confirmed by its operators after checking their aggregate BLS signature on BN254 with a pairing. Operator BLS public keys are on chain, so a quantum attacker derives the secret keys and confirms false alerts.

## Evidence

- [confirmAlert](https://etherscan.io/address/0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc#code) calls checkSignatures and then stores the result.
- [BN254.pairing](https://etherscan.io/address/0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc#code) ends the check in the pairing precompile (address 8).

## Reviewer notes

### Mechanism

confirmAlert (src/core/MachServiceManager.sol line 277) checks the aggregate signature with checkSignatures (line 303), requires each quorum's signed stake to meet its threshold, then stores the result (line 331). The operator keys and stakes come from the RegistryCoordinator and BLSApkRegistry of this AVS. Only an address the owner names may call confirmAlert (onlyAlertConfirmer); that caller's ECDSA key is also recoverable by a quantum attacker.

### Checks

- Upgrade path: the proxy admin 0xedcb095d is owned by 0xf443ea9e, a plain key, at the block.
- Path state: Not paused, so open to its confirmer; its last use was not read.
- Owner: a Safe 0x4e9bb2be; the implementation sits behind a proxy whose admin (header) can upgrade it.
- Ruled out: a payout or release in this contract. The signed function only stores a hash and emits an event; a contract elsewhere that acts on these records would get its own card.
- eth_getCode at block 26,590,000: 2,151 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc
- EIP-1967 admin slot at block 26,590,000: 0xedcb095d4f59a3f4f3a605f758df188a175390cb
- Sourcify/Blockscout for 0xb3acaf09a1b801e36655b786da4eaa6ae9f5dc37: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x102fc7f6433e70d76c1ba93fd0a54ac6b414f6fc: verified, name MachServiceManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1639: confirmed LOW; the proxy admin's owner read, and nothing in the contract acts on the record.
