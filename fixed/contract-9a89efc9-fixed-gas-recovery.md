---
id: contract-9a89efc9-fixed-gas-recovery
format: 2
title: Unnamed Provable random-number contract rejects every proof under EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in code that is not a proxy, so no proof can pass after the change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  code: bytecode
  code_url: https://etherscan.io/address/0x9a89efc9a271a520323530e71c1e5302d7e6492b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Take random numbers from another source: this contract cannot be changed and will reject every proof under
  EIP-8151.'
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  has: 6101aa8585856104de565b60ff16156101b7576102f0565b7fab2f9e7e7e74d54a49792fd7ff57c497b14cd2bad49d7537937a5a527a50f0ac
  says: the callback skips the random-number events unless the proof check returns 0
  for:
  - evidence-1
  - what
- id: noproxy
  storage: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: noupgrade
  selector: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: updsel
  selector: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  fn: update()
  says: update() is in the dispatcher
  for:
  - what
- id: cbproof
  selector: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  fn: __callback(bytes32,string,bytes)
  says: the Provable proof callback is in the dispatcher
  for:
  - what
- id: myconn
  storage: '0x9a89efc9a271a520323530e71c1e5302d7e6492b'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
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
  says: the first known callback sender is not registered at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known callback sender is not registered either
  for:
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
  says: the admin is an account without code
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-9a89efc9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable random-number contract: its only ecrecover call (0x23ae) has a fixed 3,000
    gas and the callback emits its number only on a passing proof; no owner, setter or proxy. Re-rated MEDIUM to
    CRITICAL, PQ-14. Dormant: the known senders are silent since January 2022 and unregistered, but the connector
    admin can register one (an eth_call from the admin succeeds). Refuter agreed; no correction by the reader. Candidate
    (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Provable random-number contract: its only ecrecover call (0x23ae) has a fixed 3,000 gas and the callback emits its number only on a passing proof; no owner, setter or proxy. Re-rated MED..."
  claims: "f6c792b698e592ec49d958826af119fd04b643e5e66d3cdbdc6849ca4be0f36f"
related: []
---

## What happens

It asks Provable for random numbers and emits one only when the callback's proof passes. Each proof signature is recovered with a fixed 3,000 gas, so under EIP-8151 no proof passes. Provable's two known senders, silent since early 2022, are not registered; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0x9a89efc9a271a520323530e71c1e5302d7e6492b#code) calls address 1 with a constant 3,000 gas and emits the number only when the proof check returns 0.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. update() (0xa2e62045, payable, no caller check seen) sends a Provable randomDS query with a Ledger proof through the connector named by the resolver (slot 1: 0x3dbd...fcf6), paying the connector's price from the contract's balance. __callback(bytes32,string,bytes) (0x38bbfa50) requires msg.sender == the connector's cbAddress() (0x18b-0x19e), runs the proof check at 0x04de and, when its return code is not 0, jumps to the end (0x1ab-0x1b6); only on 0 does it emit newRandomNumber_bytes and newRandomNumber_uint (hash of the result mod 5). __callback(bytes32,string) (0x27dc297e) runs the same path with an empty proof. The proof check reaches verifySig (0x195b), which calls safer_ecrecover (0x2385) with v=27, then v=28, and compares the returned address with keccak256 of the expected public key (0x1a66-0x1b6f). safer_ecrecover calls 0x01 with a constant 3,000 gas (0x23aa: 6000 6001 610bb8 f1) and reads its output buffer whatever the success flag. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the buffer still holds the message hash, the comparison fails and no number is emitted. The contract holds no ETH; nothing is locked. Slot 2 holds eth_mainnet, so a proof can pass today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot, no upgradeTo, no owner() answer; the 3,000 is a literal operand at 0x23ae.
- Ruled out: a second path to the number: the only LOG1s are the two events in the success branch of the proof callback (0x24f, 0x2ef).
- Ruled out: a path closed for good: the connector's admin 0xa35f...61cb is an account without code (nonce 640) and the connector has addCbAddress, so callbacks can resume.
- Ruled out: the recovery being only in creation code: the 3,000-gas call is in this address's runtime code.

### Questions

- Does any contract or service consume this contract's newRandomNumber_bytes or newRandomNumber_uint events, and has update() ever been called here? Reader: read its logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
