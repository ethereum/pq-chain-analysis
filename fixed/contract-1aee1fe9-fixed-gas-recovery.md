---
id: contract-1aee1fe9-fixed-gas-recovery
format: 2
title: An owner's Provable random draw with fixed 3,000-gas proof checks stops for good
status: confirmed
severity: CRITICAL
justification: The gas given to the proof check is a literal; the contract is no proxy and its owner has no setter
  for the check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  code: decompiled
  code_url: code/0x134aeda14f12bf04be7c15a4162157da31d82c860af5269f9286a6f108193833.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 23
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send ETH with generateN to draw here, which pays only if Provable answers again; redeploy with an all-gas
  proof check.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - justification
  - what
- id: cb3
  selector: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: conn
  storage: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: oar
  storage: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: no-proxy
  storage: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  is: '12885359193000000'
  says: ETH held at the block
  for:
  - evidence-2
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
  - action
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - action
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
- id: gen
  selector: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  fn: generateN()
  says: generateN() requests the random numbers
  for:
  - what
- id: gen-plain
  call: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  data: '0x0d883bdf'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot call generateN
  for:
  - evidence-2
  - what
  - whose
- id: ownerstorage
  storage: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  slot: '0x5'
  is: '0x000000000000000000000000b0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: the stored owner
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner
  call: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  fn: owner()(address)
  is: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: owner() returns the same account
  for:
  - whose
- id: ownercode
  code: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: empty
  says: the owner is an account with no code
  for:
  - whose
- id: ownernonce
  nonce: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: 758
  says: the owner has sent transactions
  for:
  - whose
- id: gen-owner
  call: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  data: '0x0d883bdf'
  from: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  reverts: true
  says: the owner's generateN without ETH sent also reverts at the block
  for:
  - action
  - evidence-2
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - '200000'
  from: '0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824'
  is: '4042379346001950'
  says: one random query costs this contract 0.00404 ETH (at gas price 0)
  for:
  - action
  - evidence-2
- id: ownerbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: '91647123204000'
  says: the owner's account holds about 0.00009 ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1aee1fe9-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Owner-only Provable draw generateN: the recovery gets a fixed 3,000 gas, no update path; generateN
    reverts at the block without ETH sent (the owner must fund it) and a draw pays only if Provable answers again;
    the ETH leaves only as oracle fees. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s
    objection was applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x25c0: the only call to 0x01 is CALL(3000); no DELEGATECALL; node checks hold for owner, slots and generateN"
  claims: "f6c51a80708f8ce909d1d7a1a0715c1fb8c74df9c53f6146b9ca1071edb9e8f8"
related: []
---

## What happens

The owner requests Provable random numbers with generateN(); each proof is checked with a fixed 3,000-gas ecrecover, so under EIP-8151 every proof fails and no number is stored. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824#code) calls precompile 0x01 with a constant 3,000 gas.
- [generateN](https://etherscan.io/address/0x1aee1fe9146cdcdb7776e9f5ffb19e21a1b73824#code) reverts for other callers, and at the block also for the owner when no ETH is sent with it.

## Reviewer notes

### Mechanism

Unverified. Slot 0 holds the Provable resolver, slot 1 the connector, slot 5 the owner (owner(), transferOwnership 0xf2fde38b). generateN() (0x0d883bdf, payable, owner only) clears the stored numbers and sends a randomDS query paid from the contract's balance. Each callback (0x27dc297e, 0x38bbfa50) requires msg.sender == cbAddress(), then verifies the Ledger proof; every recovery goes through one CALL(0x0bb8, 0x01, ...), a constant 3,000 gas (no all-gas STATICCALL to 0x01). Under EIP-8151 that call fails, the proof is rejected and the callback returns without storing a number (the decompiled callback guards the store behind the proof's result; no revert). After five numbers it emits an event. No proxy slot, no setter for the gas or for skipping the proof: the draw is dead for good once EIP-8151 is live. The path is dormant today, not closed, since the connector admin can register a sender. At the block generateN reverts from the owner without ETH sent (the contract holds 0.0129 ETH against a 0.00404 ETH query price); an eth_call from the owner with 0.01 ETH sent, its balance overridden (it holds 0.00009 ETH), returned 0x, so the owner has to send ETH with it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot; the owner's only setter is transferOwnership.
- Ruled out: a direct path past the recovery: the callbacks' only CALLER comparison is against the connector's cbAddress(); generateN's owner check only starts a query.
- Ruled out: others' funds: no user deposit, bet or stake; the 0.0129 ETH pays the owner's query fees.
- Ruled out: which Provable sender answered this contract: the dossier lists no recoveries, so the card keeps the two-known-senders sentence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
