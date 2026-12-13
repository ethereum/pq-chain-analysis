---
id: chainbaseservicemanager-b73a87e8-operator-bls-bn254
format: 2
title: "Chainbase service manager trusts BN254 operator signatures quantum can forge"
status: confirmed
severity: LOW
justification: "Forged operator keys change only this contract's records; a proxy upgrade can replace the check."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb73a87e8f7f9129816d40940ca19dfa396944c71"
  name: "ChainbaseServiceManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb73a87e8f7f9129816d40940ca19dfa396944c71#code
  proxy_of: "0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf3705f4f0ce8313dafcc1e3b521e4c287817b353"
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
  source: '0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe'
  file: src/ChainbaseServiceManager.sol
  line: 207
  has: checkSignatures(
  says: respondToTask checks the operators' aggregate BLS signature with checkSignatures
  for:
  - what
  - evidence-1
  - notes
- id: gate
  source: '0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe'
  file: src/ChainbaseServiceManager.sol
  line: 187
  has: 'onlyAggregator'
  says: only the address the owner names may submit; the modifier runs before the signature check
  for:
  - notes
- id: record
  source: '0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe'
  file: src/ChainbaseServiceManager.sol
  line: 222
  has: allTaskResponses[taskResponse.referenceTaskIndex] = keccak25
  says: after the check, it records the result
  for:
  - what
  - evidence-1
  - notes
- id: pairing
  source: '0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe'
  file: lib/eigenlayer-middleware/src/libraries/BN254.sol
  line: 238
  has: staticcall(sub(gas(), 2000), 8
  says: the check ends in the BN254 pairing precompile (address 8)
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0xb73a87e8f7f9129816d40940ca19dfa396944c71'
  fn: owner()(address)
  is: '0xc94ccab2969dd66c07e636f9b759df19ee800d7d'
  says: the contract owner
  for:
  - notes
- id: rc
  call: '0xb73a87e8f7f9129816d40940ca19dfa396944c71'
  fn: registryCoordinator()(address)
  is: '0x28c486660aff4c3ffc671cb72ff36fea214e8de1'
  says: the operators' BLS keys and stakes come from this RegistryCoordinator
  for:
  - notes
- id: last-use
  tx: '0x4e3653dc07ef510a1a30cbe2c8685dcf777e470abd6a4f0c973cb87f381a8b89'
  ok: true
  says: a transaction that XATU's traces show calling this contract succeeded at block 22,366,510
  for:
  - notes
- id: proxy-admin-owner
  call: '0xf3705f4f0ce8313dafcc1e3b521e4c287817b353'
  fn: owner()(address)
  is: '0xd9a3911567aa5fe9e9934347ad76fcc072e60ab9'
  says: the proxy admin's owner, who can upgrade the implementation and with it the signature check
  for:
  - notes
  - action
- id: admin-owner-key
  code: '0xd9a3911567aa5fe9e9934347ad76fcc072e60ab9'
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
  note: "tools/verify_card.py, another model, from --prepare: respondToTask stores only a response hash after checkSignatures (BN254 pairing); nothing pays on it; the proxy admin owner can upgrade"
  claims: "f26b5fa51972429d8e4b92e4922c257fabc541b0888aa67b0186dc9c077b20a1"
related: []
---

## What happens

This Chainbase service manager records a task response as signed by its operators after checking their aggregate BLS signature on BN254 with a pairing. Operator BLS public keys are on chain, so a quantum attacker derives the secret keys and records any task response as signed.

## Evidence

- [respondToTask](https://etherscan.io/address/0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe#code) calls checkSignatures and then stores the result.
- [BN254.pairing](https://etherscan.io/address/0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe#code) ends the check in the pairing precompile (address 8).

## Reviewer notes

### Mechanism

respondToTask (src/ChainbaseServiceManager.sol line 183) checks the aggregate signature with checkSignatures (line 207), requires each quorum's signed stake to meet its threshold, then stores the result (line 222). The operator keys and stakes come from the RegistryCoordinator and BLSApkRegistry of this AVS. Only an address the owner names may call respondToTask (onlyAggregator); that caller's ECDSA key is also recoverable by a quantum attacker.

### Checks

- Upgrade path: the proxy admin 0xf3705f4f is owned by 0xd9a39115, a plain key, at the block.
- Path state: Idle: the latest use XATU's traces show is at block 22,366,510; no pause flag was read.
- Owner: a Safe 0xc94ccab2; the implementation sits behind a proxy whose admin (header) can upgrade it.
- Ruled out: a payout or release in this contract. The signed function only stores a hash and emits an event; a contract elsewhere that acts on these records would get its own card.
- eth_getCode at block 26,590,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe
- EIP-1967 admin slot at block 26,590,000: 0xf3705f4f0ce8313dafcc1e3b521e4c287817b353
- Sourcify/Blockscout for 0xb73a87e8f7f9129816d40940ca19dfa396944c71: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xa4d2c646e5972de458ea9f9fcdcacc1d4c9926fe: verified, name ChainbaseServiceManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1639: confirmed LOW; the proxy admin's owner read, and nothing in the contract acts on the record.
