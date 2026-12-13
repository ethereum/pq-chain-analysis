---
id: machservicemanager-6026b61b-operator-bls-bn254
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
  address: "0x6026b61bdd2252160691cb3f6005b6b72e0ec044"
  name: "MachServiceManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6026b61bdd2252160691cb3f6005b6b72e0ec044#code
  proxy_of: "0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x185416d7b186d2d9474c9877eaf1c28dd0d7fb43"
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
  source: '0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632'
  file: src/core/MachServiceManager.sol
  line: 272
  has: checkSignatures(
  says: confirmAlert checks the operators' aggregate BLS signature with checkSignatures
  for:
  - what
  - evidence-1
  - notes
- id: gate
  source: '0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632'
  file: src/core/MachServiceManager.sol
  line: 249
  has: 'onlyAlertConfirmer'
  says: only the address the owner names may submit; the modifier runs before the signature check
  for:
  - notes
- id: record
  source: '0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632'
  file: src/core/MachServiceManager.sol
  line: 300
  has: bool success = _messageHashes.add(alertHeader.messageHash);
  says: after the check, it records the result
  for:
  - what
  - evidence-1
  - notes
- id: pairing
  source: '0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632'
  file: lib/eigenlayer-middleware/src/libraries/BN254.sol
  line: 210
  has: staticcall(sub(gas(), 2000), 8
  says: the check ends in the BN254 pairing precompile (address 8)
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0x6026b61bdd2252160691cb3f6005b6b72e0ec044'
  fn: owner()(address)
  is: '0x4e9bb2be300005a6dfd80645afa6be58c4f0a41b'
  says: the contract owner
  for:
  - notes
- id: rc
  call: '0x6026b61bdd2252160691cb3f6005b6b72e0ec044'
  fn: registryCoordinator()(address)
  is: '0x6e32dd4169825337b54236b9355910b83e51e5a8'
  says: the operators' BLS keys and stakes come from this RegistryCoordinator
  for:
  - notes
- id: unpaused
  call: '0x6026b61bdd2252160691cb3f6005b6b72e0ec044'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'paused() reads 0: the signed path is not paused'
  for:
  - notes
- id: last-use
  tx: '0x186800ec42dc9294e6b6e02d6947e031a20edeae8816357ca7413dcf22240e09'
  ok: true
  says: a transaction that XATU's traces show calling this contract succeeded at block 20,927,081
  for:
  - notes
- id: proxy-admin-owner
  call: '0x185416d7b186d2d9474c9877eaf1c28dd0d7fb43'
  fn: owner()(address)
  is: '0x4e9bb2be300005a6dfd80645afa6be58c4f0a41b'
  says: the proxy admin's owner, who can upgrade the implementation and with it the signature check
  for:
  - notes
  - action
- id: admin-owner-safe
  call: '0x4e9bb2be300005a6dfd80645afa6be58c4f0a41b'
  fn: getThreshold()(uint256)
  is: '2'
  says: the proxy admin's owner is a Safe that needs 2 owner approvals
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
  claims: "61aabb1a1f40e76f07bd5577fffc8e8150a5be7d4388a3449224d7b1566abf69"
related: []
---

## What happens

This Mach service manager records a rollup alert as confirmed by its operators after checking their aggregate BLS signature on BN254 with a pairing. Operator BLS public keys are on chain, so a quantum attacker derives the secret keys and confirms false alerts.

## Evidence

- [confirmAlert](https://etherscan.io/address/0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632#code) calls checkSignatures and then stores the result.
- [BN254.pairing](https://etherscan.io/address/0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632#code) ends the check in the pairing precompile (address 8).

## Reviewer notes

### Mechanism

confirmAlert (src/core/MachServiceManager.sol line 246) checks the aggregate signature with checkSignatures (line 272), requires each quorum's signed stake to meet its threshold, then stores the result (line 300). The operator keys and stakes come from the RegistryCoordinator and BLSApkRegistry of this AVS. Only an address the owner names may call confirmAlert (onlyAlertConfirmer); that caller's ECDSA key is also recoverable by a quantum attacker.

### Checks

- Upgrade path: the proxy admin 0x185416d7 is owned by 0x4e9bb2be, a 2-owner-approval Safe, at the block.
- Path state: Live but idle: not paused, and the latest use XATU's traces show is at block 20,927,081.
- Owner: a Safe 0x4e9bb2be; the implementation sits behind a proxy whose admin (header) can upgrade it.
- Ruled out: a payout or release in this contract. The signed function only stores a hash and emits an event; a contract elsewhere that acts on these records would get its own card.
- eth_getCode at block 26,590,000: 2,151 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632
- EIP-1967 admin slot at block 26,590,000: 0x185416d7b186d2d9474c9877eaf1c28dd0d7fb43
- Sourcify/Blockscout for 0x6026b61bdd2252160691cb3f6005b6b72e0ec044: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd6a75bd82e57aa6894e98a72fdb780af9ddf9632: verified, name MachServiceManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1639: confirmed LOW; the proxy admin's owner read, and nothing in the contract acts on the record.
