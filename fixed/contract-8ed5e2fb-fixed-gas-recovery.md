---
id: contract-8ed5e2fb-fixed-gas-recovery
format: 2
title: An Oraclize lottery's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant in code with no proxy; no owner function changes the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  code: decompiled
  code_url: code/0xc2680a52a297f509f060c53114c745b83cd7b86b7c8ccda96049002062abc5a1.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop opening lotteries with openLottery and run draws on code that gives the signature check all gas.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  has: 6001610bb8f1
  says: 'PUSH1 1, PUSH2 3000, CALL: the precompile gets a fixed 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
- id: key
  bytecode: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the Ledger key of Provable's random-number proof is a constant in the code
  for:
  - what
- id: cb
  selector: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: __callback(bytes32,string,bytes)
  says: the code has Provable's proof callback
  for:
  - what
- id: cbx
  call: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x4c50010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a callback from an address that is not Provable's sender reverts
  for:
  - evidence-2
- id: failret
  call: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x4c50010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000000'
  is: ''
  says: a callback with a failing proof, simulated from the zero address (unregistered sender's check value), returns
    without reverting
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: open
  selector: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: openLottery(uint256,uint256)
  says: openLottery starts a draw
  for:
  - action
  - justification
  - what
- id: openx
  call: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: openLottery(uint256,uint256)()
  args:
  - 1
  - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: only the owner can open a lottery
  for:
  - action
  - whose
- id: xfer
  selector: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: transferOwnership(address)
  says: the owner can hand over ownership
  for:
  - justification
- id: win
  call: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  fn: winningNumber()(uint256)
  is: '44573'
  says: the last winning number stored
  for:
  - what
- id: owner
  call: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  data: '0xb2bdfa7b'
  is: '0x000000000000000000000000d93be7ed76148f9b6abdd0b6df1e925f8904e986'
  says: the owner (_owner())
  for:
  - action
- id: ownercode
  code: '0xd93be7ed76148f9b6abdd0b6df1e925f8904e986'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xd93be7ed76148f9b6abdd0b6df1e925f8904e986'
  is: 3
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  is: '4000000000000000'
  says: ETH held at the block
  for:
  - whose
- id: cbtx
  tx: '0x480e1bc72efd5523639ca6cdbd20e797d03907103fca146ffcf16e1b62cec645'
  to: '0x8ed5e2fbf552421697962688f2a0e623fc0f4883'
  ok: true
  says: a past Provable proof callback to this lottery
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
- who: r-8ed5e2fb, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified owner-run lottery: the fixed 3,000-gas proof check means no winner is ever drawn under
    EIP-8151; no update path; its 0.004 ETH is the operator''s and leaves only as Provable query fees. Re-rated
    MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 6001610bb8f1 call address 1 with a fixed 3,000 gas; no EIP-1967 slot, no owner function changes it; a failing-proof callback returns without reverting (eth_call)."
  claims: "edfd3e1026f2373213ed64f71bdc8dc348667fe8658f8c8690645f52c9575b6c"
related: []
---

## What happens

The owner opens lotteries; a Provable callback sets the winning number after a proof check giving ecrecover a fixed 3,000 gas. Under EIP-8151 every proof fails: no winner is drawn. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [The code](https://etherscan.io/address/0x8ed5e2fbf552421697962688f2a0e623fc0f4883#code) calls the precompile with a fixed 3,000 gas (PUSH2 0x0bb8 before the CALL to address 1).
- [__callback](https://etherscan.io/address/0x8ed5e2fbf552421697962688f2a0e623fc0f4883#code) returns without a winning number when the proof fails.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. openLottery (owner only, payable) sends a Provable random query paid from the balance. __callback(bytes32,string,bytes) checks the Provable sender, verifies the random-number proof and only then stores the winning number (slot 6) and the lottery's result. The proof's signatures, including Provable's Ledger key (a constant in the code), are recovered through one call to the precompile at pc 0x3df4 with a constant gas of 3,000 (6001 610bb8 f1). Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, every proof fails, and a simulated callback with a failing proof returns without reverting. The other owner functions (7e83adbf, 9b7f8cb4, cd8345e5, f827c69e, transferOwnership) read or record ticket data and owner; none changes the gas or the proof type, and there is no proxy. ETH enters through the owner's payable openLottery (a plain transfer reverted in a simulation) and leaves only as query fees, so the 0.004 ETH is the operator's. Past callbacks came from Provable's second known sender (tx 0x480e1b..., block 7,930,238).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no proxy (EIP-1967 slot empty) and no owner function changes the proof check or writes the winning number.
- Ruled out: locked funds by the change: the contract has no ETH exit other than query fees, with or without EIP-8151.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
