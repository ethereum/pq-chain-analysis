---
id: contract-2c484e7f-fixed-gas-recovery
format: 2
title: A Provable random-number contract's fixed 3,000-gas recovery stops it for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the precompile is a constant in the code, and the contract is no proxy.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  code: decompiled
  code_url: code/0x4db901cbc664ba79a4585671f19e6702233ea7c4f44cdbfa406e5126e17b9c1a.sol
  copies: 2
  family: d286792239233b625b9abf638fb3861f
  upgradeable: 'no'
  admin: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
value:
  usd: 351
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: cb3
  selector: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: cb2
  selector: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  fn: __callback(bytes32,string)
  says: and without one
  for:
  - what
- id: conn
  storage: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: oar
  storage: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  slot: '0x2'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: owner
  call: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  fn: owner()(address)
  is: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  is: 57
  says: the owner has sent transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  is: '194704798281212700'
  says: ETH held at the block
  for:
  - notes
- id: no-proxy
  storage: '0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified contract: its one precompile call has a constant 3,000 gas and it is not a proxy,
    so the recovery fails for good under EIP-8151: CRITICAL by the PQ-14 rule whatever it holds. Candidate: what
    a failed proof does and whether the 0.1947 ETH can leave stay open (the refuter found no ETH exit in the decompiled
    ABI but could not confirm it). Re-rated MEDIUM to CRITICAL.'
related: []
---

## What happens

This unverified contract takes Provable random callbacks and calls ecrecover with a fixed 3,000 gas; under EIP-8151 that recovery always fails. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290#code) calls precompile 0x01 with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified. The runtime holds the usingOraclize randomDS proof code: CALL(0x0bb8, 0x01, 0, ...), a constant 3,000 gas to the ecrecover precompile, and both Provable __callback selectors; slots 1 and 2 hold the Provable connector and resolver. Under EIP-8151 a recovery costs up to 6,100 gas, so that call fails for every proof. The decompiler shows the callbacks check the Provable sender, then use the result to pick an address from a list in another contract (slot 6, 0x36d8923cb3001ce674c12aa2e5ef8bc3febe8d1b); the effect of a failed proof is not read from the bytecode. The owner (slot 0) is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path for the gas: the gas is a literal in the runtime and the EIP-1967 slot is empty; the tool reads the contract as not upgradeable.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- What does the callback do when the proof fails (revert, skip, or a draw without proof)? This needs a disassembly of selector 0x38bbfa50's path.
- Whose is the 0.1947 ETH and can it leave: the selectors show no withdraw function (owner-only 0x073e3b4f, 0x715018a6, 0xf2fde38b); does any path send ETH other than Provable query fees?
- The row covers 2 addresses with this code; the dossier lists no copy address: which is the second?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
