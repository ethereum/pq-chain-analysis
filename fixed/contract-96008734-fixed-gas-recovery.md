---
id: contract-96008734-fixed-gas-recovery
format: 2
title: Arina arena game's fixed 3,000-gas Provable proof check stops seed refreshes
status: candidate
severity: CRITICAL
justification: The proof check's gas is a literal; no proxy, and the manager has no setter for the check or the
  oracle.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  code: decompiled
  code_url: code/0x8adb4434fac5352ddc49734486e3a8b10a425ae757ccde9a553842cb1409c477.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeploy the arena with a proof check that forwards all gas to ecrecover; it pays off only if Provable answers
  again.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  has: 60808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - evidence-1
  - justification
  - what
- id: ledger
  bytecode: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds Provable's Ledger root public key
  for:
  - what
- id: cb3
  selector: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: upd
  selector: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  fn: update()
  says: update() sends the random-number query
  for:
  - what
- id: oar
  storage: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: conn
  storage: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  slot: '0x2'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: no-proxy
  storage: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: cbtx
  tx: '0xc25c163e797d07b53d131d3d8d819637302cd19f5f6942a6c6c9557f6a6436bc'
  to: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  ok: true
  says: a proof callback (0x38bbfa50) to this contract in 2019
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  is: '10000000000000000'
  says: 0.01 ETH held at the block
  for:
  - evidence-3
- id: arina
  call: '0xe6987cd613dfda0995a95b3e6acbabececd41376'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  is: '500500000000000'
  says: 5,005,000 Arina (8 decimals) held at the block
  for:
  - evidence-3
- id: arinasym
  call: '0xe6987cd613dfda0995a95b3e6acbabececd41376'
  fn: symbol()(string)
  is: Arina
  says: the token is Arina
  for:
  - evidence-3
- id: arinadec
  call: '0xe6987cd613dfda0995a95b3e6acbabececd41376'
  fn: decimals()(uint8)
  is: '8'
  says: Arina has 8 decimals
  for:
  - evidence-3
- id: arinaslot
  storage: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  slot: '0x7'
  is: '0x0000000000000000000000e6987cd613dfda0995a95b3e6acbabececd4137600'
  says: the stored game token is Arina; the low byte, the stop flag, is 0
  for:
  - notes
- id: manager
  call: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  fn: manager()(address)
  is: '0x927a83b4f1d322d09f6e982b8ffa06adb4721623'
  says: the manager
  for:
  - evidence-3
  - justification
- id: mcode
  code: '0x927a83b4f1d322d09f6e982b8ffa06adb4721623'
  is: empty
  says: the manager is an account with no code
  for:
  - notes
- id: mnonce
  nonce: '0x927a83b4f1d322d09f6e982b8ffa06adb4721623'
  is: 266
  says: the manager has sent transactions
  for:
  - notes
- id: wda-mgr
  call: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  data: '0xed7ca9bc'
  from: '0x927a83b4f1d322d09f6e982b8ffa06adb4721623'
  is: 0x
  says: the manager can withdraw all Arina with withdraw_all_arina (0xed7ca9bc)
  for:
  - evidence-3
- id: wda-plain
  call: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  data: '0xed7ca9bc'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - evidence-3
- id: seed
  storage: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  slot: '0x6'
  is: '0x00000000000000000000000000000000000000000000000000058835e4a6312d'
  says: the stored random seed
  for:
  - what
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
  - evidence-2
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
  - evidence-2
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
  - evidence-2
  - what
- id: dropout
  selector: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  fn: dropOut(uint256)
  says: dropOut (0x9750dba9) pays a player's recorded Arina stake back; per the decompiled code it calls the arena
    and the token, not the oracle
  for:
  - evidence-3
- id: enter
  selector: '0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6'
  fn: receiveApproval(address,uint256,address,bytes)
  says: players stake Arina by approveAndCall, recorded per player
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-96008734-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Arina arena game: the random seed refreshes only through a fixed 3,000-gas proof check and the
    manager has no setter for it, so under EIP-8151 games stop; players take staked Arina back with dropOut and
    the manager can withdraw all Arina; the 0.01 ETH leaves only as Provable fees through update(); whose open (how
    much of the 5,005,000 Arina is open stakes). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The
    first refuter''s objection (dropOut) was applied; a second round agreed.'
related: []
---

## What happens

This Arina arena game refreshes its seed from Provable random numbers checked with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and no seed is stored. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6#code) calls precompile 0x01 with a constant 3,000 gas.
- [A 2019 proof callback](https://etherscan.io/tx/0xc25c163e797d07b53d131d3d8d819637302cd19f5f6942a6c6c9557f6a6436bc) came from Provable's second known sender, unregistered and silent since early 2022.
- [The contract](https://etherscan.io/address/0x96008734a79a95b4abfd6a10f23aa2eff2ae09e6#code) holds 0.01 ETH and 5,005,000 Arina; players stake Arina and take it back with dropOut, which needs no oracle; the manager can withdraw all Arina.

## Reviewer notes

### Mechanism

Unverified. Slot 0 holds the manager, slot 1 the Provable resolver, slot 2 the connector, slot 6 the random seed, slot 7 the Arina token and a stop flag (0 at the block). update() (0xa2e62045, payable) sends a randomDS query paid from the contract's ETH. Each callback (0x27dc297e, 0x38bbfa50) requires msg.sender == cbAddress() and verifies the Ledger proof; every recovery goes through one CALL(0x0bb8, 0x01, ...), a constant 3,000 gas, and there is no all-gas STATICCALL to 0x01. Under EIP-8151 that call fails, the proof is rejected and the seed in slot 6 is not replaced. Per the decompiled code, play (0x4ed900d4) reads the stored seed and adds one each turn, and stakes (receiveApproval 0x8f4ffcb1, recorded per player in mapping slot 0x0c) and dropOut (0x9750dba9, which pays a player's stake back through the arena contract and the token) do not wait on a callback, so the game goes on with a seed nobody refreshes (lead from decompiled code). The manager's setters (set_arina_contract, set_master_address, set_treasure_contract, transferownership, 0xcabc91bd) do not touch the gas, the proof check or the oracle; no EIP-1967 slot. The 0.01 ETH leaves only as Provable query fees through update().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot; the manager's setters change the token, the master, the treasure contract and the owner, not the proof check.
- Ruled out: a direct path past the recovery: the callbacks' only CALLER comparison is against the connector's cbAddress(); the other CALLER uses are the manager checks and the player's own address.
- Ruled out: a third or fourth Provable sender: the 2019 callback came from 0x000042425e06b0b1e8e20a811c91d6864608324b, one of the two known senders.
- Ruled out: players' stakes locked by the fixed gas: dropOut pays a stake back without the oracle; the fault stops only the seed refresh.

### Questions

- Whose are the 5,005,000 Arina: how much of it is open player stakes (mapping at slot 0x0c, from the contract's receiveApproval/Transfer logs) against the house's own tokens? The 0.01 ETH leaves only as Provable fees through update(); who sent it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
