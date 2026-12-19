---
id: contract-a8ec8a4a-fixed-gas-recovery
format: 2
title: An unnamed Provable random contract's fixed ecrecover gas fails every proof
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a literal in code that is not a proxy.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  code: decompiled
  code_url: code/0x43e558330eb9c92bfb4cf63f04f391df0a6824863dc60d15e38ff48c80491c91.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Take random numbers from another source: after EIP-8151 every Provable proof here fails, and today Provable
  sends none.'
evidence_level: bytecode
checks:
- id: notproxy
  code: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  is: contract
  says: the address runs its own code, not a proxy
  for:
  - justification
- id: myconn
  storage: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
  for:
  - what
- id: netname
  storage: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the network name the proof is checked against is eth_mainnet, so a proof can pass today
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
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
- id: gascall
  bytecode: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cbproof
  selector: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  fn: __callback(bytes32,string,bytes)
  says: the Provable proof callback is in the dispatcher
  for:
  - what
- id: updsel
  selector: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  fn: update()
  says: update() is in the dispatcher
  for:
  - what
- id: updowner
  call: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  data: '0xa2e62045'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: update() reverts for a plain address that is not the owner
  for:
  - what
- id: owner
  call: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  fn: owner()(address)
  is: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: the owner is 0xb0fd...4077
  for:
  - action
  - what
- id: ownercode
  code: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  min: 758
  says: the owner has sent 758 transactions
  for:
  - action
- id: cbtx
  tx: '0x7aad2bad9020cb38299087d269850d400f12e99e5c215899f2bf4c7514716fde'
  to: '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  ok: true
  says: Provable's known sender 0x0000...324b answered a query here at block 6,719,718 (November 2018)
  for:
  - evidence-2
  - what
- id: cbthen
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 6719717
  says: that sender was registered then
  for:
  - evidence-2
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
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d'
  is: '49378587750000'
  says: the contract holds 0.00004937858775 ETH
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
- who: r-a8ec8a4a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable random source: every proof recovers with a fixed 3,000 gas, no update path,
    so after EIP-8151 the owner gets no random numbers; answered by the second known sender (dormant); whether anything
    consumes its events is open. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
related: []
---

## What happens

This contract asks Provable for random numbers when its owner calls it and checks each proof with a 3,000-gas ecrecover; EIP-8151 fails every proof, so no number comes out. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0xa8ec8a4a59b618f89a1715eab405d9377b5cb06d#code) calls address 1 with a constant 3,000 gas.
- Provable answered a [query](https://etherscan.io/tx/0x7aad2bad9020cb38299087d269850d400f12e99e5c215899f2bf4c7514716fde) here in November 2018.

## Reviewer notes

### Mechanism

Unverified code, read from the decompile and the bytecode. The owner-only generateN(uint256) and update() send a Provable randomDS query through the connector named by the resolver (slot 1: 0x3dbd...fcf6). The callbacks (0x27dc297e, 0x38bbfa50) require the connector's cbAddress(), check the randomDS proof and emit newRandomNumber_uint. Every signature in that proof is recovered through one CALL to address 1 with a literal 3,000 gas (60006001610bb8f1), so under EIP-8151 no proof passes and no number is emitted. The network name in slot 2 is eth_mainnet, so a proof passes today. No on-chain consumer of the numbers was seen: they are only emitted in an event. The owner 0xb0fd...4077 is an account without code. The answering sender 0x0000...324b and the other known sender are unregistered at the block; the connector's admin can register one, so the contract is dormant, not closed for good. It holds 0.0000494 ETH, the prepaid query fees.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: not a proxy; the gas is a literal operand and the owner functions (changeRange, generateN, update, transferOwnership) do not touch it.
- Ruled out: Not-affected (proof can never pass): slot 2 holds eth_mainnet.
- Ruled out: Not-affected (path closed for good): the connector's admin can register a callback sender again.

### Questions

- Does any contract or service consume this contract's newRandomNumber_uint events? Reader: read its logs and any dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
