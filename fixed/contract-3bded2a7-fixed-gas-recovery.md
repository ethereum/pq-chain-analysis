---
id: contract-3bded2a7-fixed-gas-recovery
format: 2
title: Bonfire random-number oracle stops accepting proofs once EIP-8151 is live
status: candidate
severity: LOW
justification: Its proof check gives recovery a fixed 3,000 gas; Bonfire's live owner can point the game at a new
  random contract.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bded2a7b1007170dde21f7f602696c090cd32e0'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bded2a7b1007170dde21f7f602696c090cd32e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new random-number contract and point Bonfire's main contract at it with its owner-only setter.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x3bded2a7b1007170dde21f7f602696c090cd32e0'
  has: 6001610bb8f1
  says: the call to the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x3bded2a7b1007170dde21f7f602696c090cd32e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x3bded2a7b1007170dde21f7f602696c090cd32e0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: main
  call: '0x3bded2a7b1007170dde21f7f602696c090cd32e0'
  fn: mainContractAddress()(address)
  is: '0x36a9b798ff1e113fe06a1e9ca2274e02c813a073'
  says: the contract serves this Bonfire main contract
  for:
  - what
- id: oar1-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the oracle sender's count at block 12,000,000
  for:
  - what
- id: oar1-b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oar2-a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count in August 2021
  for:
  - what
- id: oar2-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oar2-c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: main-points-here
  call: '0x36a9b798ff1e113fe06a1e9ca2274e02c813a073'
  fn: RandomContract()(address)
  is: '0x3bded2a7b1007170dde21f7f602696c090cd32e0'
  says: Bonfire main uses this contract for randomness
  for:
  - action
  - justification
  - what
- id: setter-owner-ok
  call: '0x36a9b798ff1e113fe06a1e9ca2274e02c813a073'
  data: '0x9b4ecae40000000000000000000000000000000000000000000000000000000000000001'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 0x
  says: the owner can set a new random contract
  for:
  - action
  - justification
  - what
- id: setter-others-revert
  call: '0x36a9b798ff1e113fe06a1e9ca2274e02c813a073'
  data: '0x9b4ecae40000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: sender is not the owner
  says: only the owner can
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: empty
  says: the owner is an EOA
  for:
  - action
- id: owner-live
  nonce: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 67
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: main-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36a9b798ff1e113fe06a1e9ca2274e02c813a073'
  is: 0
  says: the main contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-3bded2a7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/justification: Bonfire main 0x36a9b798''s live owner can repoint its random contract
    (0x9b4ecae4, SetRandomContract), an update path; rate LOW, not CRITICAL; action: the team can deploy a new random-number
    contract and point Bonfire at it with the main contract''s setter (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Bonfire random-number contract: its Oraclize proof check gives ecrecover a constant
    3,000 gas with no upgrade path, but Bonfire''s main contract (0x36a9b798, RandomContract() = this address) has
    an owner-only setter (0x9b4ecae4) to point it at a new random contract, and that owner is a live plain account
    (67 sent): re-rated from MEDIUM to LOW PQ-14 (a setting fixes it). The refuter''s objection (the author had
    CRITICAL) is corrected; holds 0 ETH. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code has PUSH1 0x01 PUSH2 0x0bb8 CALL (fixed 3000 gas to ecrecover); main's RandomContract() is this address and its setter is owner-only, owner EOA live."
  claims: "06b7d2dea70a2897dbca64dc5d056967cbe4b382242aa129a22b10f46a50b952"
related: []
---

## What happens

This contract fetches random numbers from the Oraclize (Provable) oracle for Bonfire's main contract, whose owner can replace it. The proof's signature check gets a fixed 3,000 gas, so under EIP-8151 every proof fails. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x3bded2a7b1007170dde21f7f602696c090cd32e0#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The oracle callbacks (selectors 0x27dc297e and 0x38bbfa50) require msg.sender to be the oracle's callback address, then verify the random-DS proof. Its signature check calls precompile 0x01 with a constant gas (bytecode at offset 19,427: PUSH1 0x01 PUSH2 0x0bb8 CALL); under EIP-8151 a recovery needs more, the call fails, and the proof is rejected. There is no proxy slot and no upgrade function, and no setter for the gas or the verifier was found in the decompiled code. The owner (an account with no code) can withdraw ETH and call kill(), which does not change the check. Second reading (refuter): Bonfire main 0x36a9b798ff1e113fe06a1e9ca2274e02c813a073 reads RandomContract() = this address, and its owner-only setter 0x9b4ecae4 (SetRandomContract) points it elsewhere; the owner 0x63a2fa3d is a plain account that has sent 67 transactions, so a setting fixes it: LOW.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 slot is empty and the code has no upgradeTo.
- Ruled out: an owner switch that skips the proof: none found in the decompiled functions (owner-only ones set a delay and byte count, an address, clear a mapping, withdraw, kill).
- Ruled out: funds at stake: the address holds 0 ETH at the block, and its main contract holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
