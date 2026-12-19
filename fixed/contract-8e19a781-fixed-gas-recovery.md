---
id: contract-8e19a781-fixed-gas-recovery
format: 2
title: A dice game's random helper dies under EIP-8151; its owner can repoint it
status: candidate
severity: LOW
justification: The 3,000-gas recovery is fixed, but the game can switch to another oracle.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  code: decompiled
  code_url: code/0xdfb514044256ec05d2f9f30446f819d47db0de3eb15a2be55a078056f4a6c479.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
value:
  usd: 265
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Repoint the game (selector 0x618ca248; its owner or its timekeeper may call it) to an oracle without a fixed-gas
  recovery.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: cb3
  selector: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: conn
  storage: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  slot: '0x2'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: oar
  storage: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  slot: '0x3'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: requester
  storage: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  slot: '0x8'
  is: '0x0000000000000000000000004e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  says: the only address allowed to request randomness is the game
  for:
  - what
- id: req-only
  call: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  data: '0xc68353c4'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: caller_err
  says: another caller cannot request randomness
  for:
  - what
- id: no-proxy
  storage: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: kslot11
  storage: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  slot: '0xb'
  is: '0x0000000000000000000000008e19a78146c50810da3fa93c3adf237f8de70306'
  says: the game stores this contract as its random source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: kslot12
  storage: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  slot: '0xc'
  is: '0x0000000000000000000000008e19a78146c50810da3fa93c3adf237f8de70306'
  says: and as the only sender of its random results
  for:
  - evidence-2
  - justification
  - what
- id: kcb
  bytecode: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  has: 63bec9f2f2
  says: the game's dispatcher has the function (selector 0xbec9f2f2) this contract calls with each result
  for:
  - what
- id: ksetter
  bytecode: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  has: 600b8054600160a060020a0390921673ffffffffffffffffffffffffffffffffffffffff199283168117909155600c805490921617905556
  says: the game's setter writes a new address into slots 11 and 12
  for:
  - action
  - evidence-2
  - justification
- id: kset-owner
  call: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  data: '0x618ca2480000000000000000000000001111111111111111111111111111111111111111'
  from: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  is: 0x
  says: the game's owner can call the setter
  for:
  - action
  - evidence-2
  - justification
- id: kset-tk
  call: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  data: '0x618ca2480000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2e932f467d61345b559dffc53345a9e1870f3b10'
  is: 0x
  says: so can its timekeeper
  for:
  - action
  - justification
- id: kset-rand
  call: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  data: '0x618ca2480000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - justification
- id: kowner
  call: '0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0'
  fn: owner()(address)
  is: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  says: the game's owner
  for:
  - action
  - justification
- id: owner
  call: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  fn: owner()(address)
  is: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  says: this contract has the same owner
  for:
  - notes
- id: ownercode
  code: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  is: 29
  says: the owner has sent transactions
  for:
  - justification
- id: tkcode
  code: '0x2e932f467d61345b559dffc53345a9e1870f3b10'
  is: empty
  says: the game's timekeeper is an account with no code
  for:
  - justification
- id: tknonce
  nonce: '0x2e932f467d61345b559dffc53345a9e1870f3b10'
  is: 134
  says: the timekeeper has sent transactions
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  is: '146694147763308550'
  says: ETH held at the block
  for:
  - notes
- id: safesend-owner
  call: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  fn: safeSend(address,uint256)()
  args:
  - '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  - '1'
  from: '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  is: 0x
  says: the owner can send ETH out
  for:
  - notes
- id: safesend-rand
  call: '0x8e19a78146c50810da3fa93c3adf237f8de70306'
  fn: safeSend(address,uint256)()
  args:
  - '0x599a4a7461664ac64e3e012baa02564d44e4f91c'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - notes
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
- who: r-8e19a781, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: 0x618ca248 is callable by the game''s owner or its live timekeeper 0x2e93...3b10, not
    owner-only. LOW, the address and the rest hold; ''whose'' could say the 0.147 ETH exits only via owner safeSend.
    (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Provable randomness server for one game: each proof recovers with a fixed 3,000 gas
    and fails under EIP-8151; Provable dormant (senders silent since early 2022, unregistered). The game 0x4e0c...6ed0
    can be repointed to another source (0x618ca248) by its live owner or its timekeeper: an update path, LOW by
    the PQ-14 rule. Re-rated MEDIUM to LOW. The refuter''s objection (the setter is not owner-only) was applied
    by the reader.'
related: []
---

## What happens

This unverified contract serves Provable randomness to one game and checks each proof with a fixed 3,000-gas ecrecover, which fails under EIP-8151. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x8e19a78146c50810da3fa93c3adf237f8de70306#code) calls precompile 0x01 with a constant 3,000 gas.
- [The game](https://etherscan.io/address/0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0#code) stores this address as its random source and lets its owner replace it.

## Reviewer notes

### Mechanism

Unverified. The runtime holds the usingOraclize randomDS proof code: CALL(0x0bb8, 0x01, 0, ...), a constant 3,000 gas to the ecrecover precompile; slots 2 and 3 hold the Provable connector and resolver. Under EIP-8151 a recovery costs up to 6,100 gas, so that call fails for every proof. Requests (selector 0xc68353c4) come only from the address in slot 8, the game 0x4e0c7a80dbf4acdd6f020c3dd796ef5b97d26ed0 (other callers revert caller_err); the proof callback (0x38bbfa50) checks the Provable sender, verifies the proof and then calls the game's 0xbec9f2f2 (slot 7, the same game). The game keeps this address in its slots 11 and 12 and accepts results only from slot 12. Its function 0x618ca248, after an owner-or-timekeeper check, writes its argument to both slots (bytecode at 0x1e50), so the game's owner 0x599a...f91c (also this contract's owner) or its timekeeper 0x2e93...3b10, both accounts with no code that have sent transactions, can switch the game to a random source without the fixed gas. The game's own state (a 2019 game, dormant) and its players' balances are the game's matter, not this card's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas in this contract: the gas is a literal in the runtime, the EIP-1967 slot is empty and the tool reads it as not upgradeable; the LOW rests on the game's setter.
- Ruled out: funds kept here: the owner can move this contract's ETH out with safeSend (0x07ad9ecb) or ownerKill, both of which revert for other callers.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: The other filed card on this address is the old format-1 file for the same row (8e19a781-fixed-gas-recovery).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
