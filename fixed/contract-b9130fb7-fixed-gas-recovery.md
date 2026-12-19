---
id: contract-b9130fb7-fixed-gas-recovery
format: 2
title: Paused Oraclize game's signature check fails once EIP-8151 is live
status: candidate
severity: LOW
justification: A fixed 3,000 gas makes its signature recovery fail; the owner can still swap the implementation.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  code: bytecode
  code_url: https://etherscan.io/address/0xb9130fb7df51971eecdd1f6b600012de1a839c4c#code
  proxy_of: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  copies: 2
  family: ac50eb69e17fe784a3a5e80da9fdd8b9
  upgradeable: 'yes'
  admin: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point the proxy at an implementation that gives the signature recovery all remaining gas before EIP-8151
  activates.
evidence_level: bytecode
checks:
- id: proxy-dc
  bytecode: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  has: 6001543660008037600080366000845af4
  says: the fallback loads slot 1 and DELEGATECALLs to it with all gas
  for:
  - evidence-2
  - proxy_of
  - what
- id: impl-slot
  storage: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  slot: 1
  is: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  says: slot 1, the delegate target, holds the implementation 0x7d26…2df5
  for:
  - evidence-2
  - proxy_of
  - what
- id: fixedgas
  bytecode: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  has: 60006001610bb8f1
  says: the implementation CALLs address 1 (ecrecover) with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cbsel
  selector: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  fn: __callback(bytes32,string,bytes)
  says: the implementation takes Oraclize callbacks that carry a proof
  for:
  - what
- id: game-bet
  selector: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  fn: minimumBet()
  says: 'the implementation is a betting game: it has minimumBet()'
  for:
  - what
- id: game-join
  selector: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  fn: joinRing(uint256)
  says: players join a round with joinRing(uint256)
  for:
  - what
- id: oar
  bytecode: '0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the implementation holds the Oraclize address resolver as a constant
  for:
  - what
- id: upgrade
  bytecode: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  has: 5060018054600160a060020a0384811673ffffffffffffffffffffffffffffffffffffffff19831681179093
  says: the function at 0xd4abcadd stores a new address in slot 1, the delegate target
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: upgrade-owner
  bytecode: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  has: 63d4abcadd
  says: the proxy dispatches selector 0xd4abcadd, whose body first requires the caller to be the slot-0 owner
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: owner
  call: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  fn: owner()(address)
  is: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  says: the owner who can set the implementation
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: owner-eoa
  code: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  is: empty
  says: the owner is a plain key account
  for:
  - justification
- id: owner-nonce
  nonce: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  min: 66
  says: the owner key has sent transactions
  for:
  - justification
- id: paused
  call: '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb9130fb7df51971eecdd1f6b600012de1a839c4c'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: oraclize1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Oraclize sender 1 count at block 12,000,000
  for:
  - what
- id: oraclize1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: Oraclize sender 1 sent nothing since
  for:
  - what
- id: oraclize2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: Oraclize sender 2 count in August 2021
  for:
  - what
- id: oraclize2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: Oraclize sender 2 count in January 2022
  for:
  - what
- id: oraclize2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: Oraclize sender 2 sent nothing since January 2022
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-b9130fb7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: HIGH to LOW PQ-14 candidate: the proxy''s implementation calls ecrecover with a fixed 3,000 gas,
    but the live owner can swap the implementation, so a simple update fixes it. The earlier removal read only the
    proxy''s own code. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode has PUSH2 0x0bb8 CALL to 0x01 (below EIP-8151's 3,200); proxy disassembly shows 0xd4abcadd owner-only (slot 0) setter of slot 1, owner a live EOA"
  claims: "448e35436ee05743e407dbcc01b5fab57848846be3e0d16ae228a1e4509440e5"
related: []
---

## What happens

This proxy runs a game that takes Oraclize callbacks with proofs and recovers signatures with a fixed 3,000 gas. Under EIP-8151 a recovery costs more, so that call always fails. It is paused, holds no ETH, and Oraclize's known senders have sent nothing since January 2022.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x7d26e660c3e348e50386bcbf30475ebe4c8b2df5#code) calls the recovery precompile with a constant 3,000 gas.
- The [proxy](https://etherscan.io/address/0xb9130fb7df51971eecdd1f6b600012de1a839c4c#code) forwards every unknown call to that implementation; its owner can set a new one.

## Reviewer notes

### Mechanism

The address is a custom proxy (unverified): its fallback loads storage slot 1 and DELEGATECALLs with all gas (bytecode 0x8d-0xa3). Slot 1 holds 0x7d26e660…2df5. Selector 0xd4abcadd (bytecode 0x340-0x3b7) requires msg.sender == slot 0 (owner 0xdc26…44f4, an EOA with nonce 66), a non-zero new address with code that differs from the current one, then stores it in slot 1. The implementation (23,665 bytes, unverified) holds the Oraclize address resolver constant, the string 'random' and __callback(bytes32,string,bytes); at 0x5767 it does PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL, the shape of Oraclize's safer_ecrecover, reached from two call sites (0x4e0a, 0x4e9a), as in Oraclize's random-proof signature check that tries v=27 then v=28. Under EIP-8151 a recovery needs more than 3,000 gas, so the CALL fails and the recovered address is never produced.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The earlier removal ('no 0x0bb8 constant, no call to address 1') read only the proxy's 1,256 bytes; the 3,000-gas call is in the implementation behind slot 1, which the proxy DELEGATECALLs.
- Ruled out: A pause nobody can lift: paused() is true, but the owner is a live EOA (nonce 66, no code) and the owner-only setter at 0xd4abcadd can install any implementation, so the path is not closed for good.
- Ruled out: No fixed gas: the gas operand is the literal PUSH2 0x0bb8 right before CALL to address 1, not the GAS opcode.

### Questions

- Which external function reaches the 3,000-gas recovery (expected from the bytecode shape: Oraclize's random-proof check in __callback(bytes32,string,bytes)), and what does the game do when that proof check fails (refund, ignore, revert)?
- Whose money depends on this contract: it holds no ETH at the block; do players' bets or balances sit elsewhere (slot 2 holds 0x0448fbadc9010d8e668cc9b58fda232b59908bc4)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
