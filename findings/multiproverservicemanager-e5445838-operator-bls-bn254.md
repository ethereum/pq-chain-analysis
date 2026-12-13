---
id: multiproverservicemanager-e5445838-operator-bls-bn254
format: 2
title: "MultiProver service manager trusts BN254 operator signatures quantum can forge"
status: confirmed
severity: LOW
justification: "Forged operator keys change only this contract's records; a proxy upgrade can replace the check."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe5445838c475a2980e6a88054ff1514230b83aeb"
  name: "MultiProverServiceManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5445838c475a2980e6a88054ff1514230b83aeb#code
  proxy_of: "0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x67c929b7e86b3210517a45c3767e2828037de968"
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
  source: '0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0'
  file: MultiProverServiceManager.sol
  line: 4799
  has: checkSignatures(
  says: confirmState checks the operators' aggregate BLS signature with checkSignatures
  for:
  - what
  - evidence-1
  - notes
- id: gate
  source: '0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0'
  file: MultiProverServiceManager.sol
  line: 4768
  has: 'onlyStateConfirmer'
  says: only the address the owner names may submit; the modifier runs before the signature check
  for:
  - notes
- id: record
  source: '0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0'
  file: MultiProverServiceManager.sol
  line: 4818
  has: taskIdToMetadataHash[taskIdMemory] = taskMetadataHash;
  says: after the check, it records the result
  for:
  - what
  - evidence-1
  - notes
- id: pairing
  source: '0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0'
  file: MultiProverServiceManager.sol
  line: 3294
  has: staticcall(sub(gas(), 2000), 8
  says: the check ends in the BN254 pairing precompile (address 8)
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0xe5445838c475a2980e6a88054ff1514230b83aeb'
  fn: owner()(address)
  is: '0x0f5661b579fd19c9bd14940555fed67aff3fce41'
  says: the contract owner
  for:
  - notes
- id: rc
  call: '0xe5445838c475a2980e6a88054ff1514230b83aeb'
  fn: registryCoordinator()(address)
  is: '0x414696e4f7f06273973e89bfd3499e8666d63bd4'
  says: the operators' BLS keys and stakes come from this RegistryCoordinator
  for:
  - notes
- id: unpaused
  call: '0xe5445838c475a2980e6a88054ff1514230b83aeb'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'paused() reads 0: the signed path is not paused'
  for:
  - notes
- id: last-use
  tx: '0x02c5481050fdd6ccfe31a236fd56c9d3e9369a77df85807dde8bbf8b7b0cc94e'
  ok: true
  says: a transaction that XATU's traces show calling this contract succeeded at block 20,898,924
  for:
  - notes
- id: proxy-admin-owner
  call: '0x67c929b7e86b3210517a45c3767e2828037de968'
  fn: owner()(address)
  is: '0x0f5661b579fd19c9bd14940555fed67aff3fce41'
  says: the proxy admin's owner, who can upgrade the implementation and with it the signature check
  for:
  - notes
  - action
- id: admin-owner-key
  code: '0x0f5661b579fd19c9bd14940555fed67aff3fce41'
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
  note: "tools/verify_card.py, another model, from --prepare: confirmState stores only a metadata hash after checkSignatures (BN254 pairing) and emits an event; the proxy admin owner can upgrade"
  claims: "fe05d3d1bfa1e3751c621417ee62dcb62ed89a6570672acc92ce416a4df77aa5"
related: []
---

## What happens

This multi-prover service manager records a state header as confirmed by its operators after checking their aggregate BLS signature on BN254 with a pairing. Operator BLS public keys are on chain, so a quantum attacker derives the secret keys and confirms any state for whoever reads these records.

## Evidence

- [confirmState](https://etherscan.io/address/0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0#code) calls checkSignatures and then stores the result.
- [BN254.pairing](https://etherscan.io/address/0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0#code) ends the check in the pairing precompile (address 8).

## Reviewer notes

### Mechanism

confirmState (MultiProverServiceManager.sol line 4765) checks the aggregate signature with checkSignatures (line 4799), requires each quorum's signed stake to meet its threshold, then stores the result (line 4818). The operator keys and stakes come from the RegistryCoordinator and BLSApkRegistry of this AVS. Only an address the owner names may call confirmState (onlyStateConfirmer); that caller's ECDSA key is also recoverable by a quantum attacker.

### Checks

- Upgrade path: the proxy admin 0x67c929b7 is owned by 0x0f5661b5, a plain key, at the block.
- Path state: Live but idle: not paused, and the latest use XATU's traces show is at block 20,898,924.
- Owner: an account 0x0f5661b5; the implementation sits behind a proxy whose admin (header) can upgrade it.
- Ruled out: a payout or release in this contract. The signed function only stores a hash and emits an event; a contract elsewhere that acts on these records would get its own card.
- eth_getCode at block 26,590,000: 2,223 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0
- EIP-1967 admin slot at block 26,590,000: 0x67c929b7e86b3210517a45c3767e2828037de968
- Sourcify/Blockscout for 0xe5445838c475a2980e6a88054ff1514230b83aeb: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x79eadb4503c1c21bfd01eb9ac42b9566786c1cb0: verified, name MultiProverServiceManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1639: confirmed; re-rated MEDIUM to LOW (step 1: a forged quorum only adds a state record here, nothing pays or releases on it); proxy admin owner read.
