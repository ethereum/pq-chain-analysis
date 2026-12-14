---
id: contract-813f8a74-fixed-gas-recovery
format: 2
title: Oraclize random helper's fixed 3,000-gas recovery breaks its Ledger proof
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in the code, with no proxy and no way to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  code: bytecode
  code_url: https://etherscan.io/address/0x813f8a748730c14241158dff116bf1fbcb76143a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop using this contract's random numbers and deploy one that gives the signature check all gas.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  has: 6001610bb8f1
  says: the code calls precompile 1 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nodelegate
  bytecode: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  has: 6001610bb8f1
  says: the one recovery call is a fixed literal (the disassembly holds no DELEGATECALL)
  for:
  - justification
- id: noproxy
  storage: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: oar
  bytecode: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the mainnet Oraclize resolver address
  for:
  - what
- id: cbsel
  selector: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the proof-carrying Oraclize callback
  for:
  - what
- id: cbdead
  call: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  data: '0x38bbfa50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a callback from an unregistered sender reverts
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known sender is not registered at the block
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
  says: the connector's admin
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector's admin can register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: first sender's count at the block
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
  says: second sender's count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
  for:
  - what
- id: adminslot
  storage: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes

- id: noowner
  selector: '0x813f8a748730c14241158dff116bf1fbcb76143a'
  fn: owner()
  absent: true
  says: the code has no owner function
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
- who: r-813f8a74, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number helper: the Ledger proof''s recovery is a CALL to precompile
    0x01 with a constant 3,000 gas (6001610bb8f1), the only recovery; no proxy, no setter. Re-rated MEDIUM -> CRITICAL
    PQ-14 (fixed gas, no update path). Dormant, not closed: the connector has no callback sender today, but its
    admin (a live account) can add one. Candidate: bytecode evidence, whose (no use data), and the #662 family question.
    Refuter agreed; reader added only the family question.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode holds CALL(3000, precompile 1) in the Oraclize proof check; no proxy slot, no delegatecall; callback sender gating and dead oracle senders confirmed on node"
  claims: "8c58a4d7595c7b03f6c65ce969ab94cb1e979e0ec8bc36044c82aadf75ffa09e"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas and noproxy re-run: one CALL(3000, precompile 1) in the Ledger proof check, no EIP-1967 slot and no DELEGATECALL, so the gas is fixed even though the callback path is dormant"
  claims: "a9c33ba1d9bbde743f3629cd139a17de8a62841fdca2d97dcf46328acb67f860"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "11961fd824b23ee81a109fd39b4b78e41145f50660faf5c65fd120f88273afbc"
related: []
---

## What happens

This contract takes random numbers from Oraclize and checks their Ledger proof with a recovery given a fixed 3,000 gas; under EIP-8151 every proof fails. Oraclize's two known callback senders have sent nothing since January 2022 and are not registered today; the connector's admin can register one.

## Evidence

- [Bytecode](https://etherscan.io/address/0x813f8a748730c14241158dff116bf1fbcb76143a#code) calls the recovery precompile with a constant 3,000 gas (PUSH1 1, PUSH2 0x0bb8, CALL).

## Reviewer notes

### Mechanism

Unverified code (15,686 bytes); read from a decompilation and the bytecode. Functions: update() (0xa2e62045) sends an Oraclize random query through the resolver in slot 0 (0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed, which names connector 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6). __callback(bytes32,string,bytes) (0x38bbfa50) requires the sender to be the connector's cbAddress, then runs the Ledger proof check, which recovers signatures and compares them with the session key whose hash the connector gives (randomDS_getSessionPubKeyHash) and with the Ledger root key; only a passing proof emits newRandomNumber. The one recovery is CALL(3000, 1, ...) at pc 14,298. Under EIP-8151 a recovery costs up to 6,100 gas, so the call fails and no proof passes. PUSH20 address constants in the code: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed (mainnet resolver), c03a2615d5efaf5f49f60b7bb6583eaec212fdf1, b7a07bcf2ba2f2703b24c0691b5278999c59ac7e, 146500cfd35b22e4a392fe0adc06de1a1368ed48, 6f485c8bf6fc43ea212e93bbf8ce046c7f1cb475, 20e12a1f859b3feae5fb2a0a32c18f5a65555bbf, 51efaf4c8b3c9afbd5ab9f4bbc82784ab6ef8faa (the Oraclize library's resolvers for other networks). No owner, no DELEGATECALL, no proxy slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the 3,000 is a PUSH2 literal, the code has no DELEGATECALL and the EIP-1967 slot is empty; owner() does not answer.
- Ruled out: a closed path: the connector's admin, an account with no code, can register a callback sender again with addCbAddress, so the callback is dormant, not closed for good.
- Ruled out: the Ledger proof key (a possible fixed-signer row on this address) is checked through the same fixed-gas call, so this card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: one CALL(3000, precompile 1) in the Ledger proof check, no DELEGATECALL, the EIP-1967 implementation and admin slots are zero and owner() is absent from the code; the connector's admin can reopen the callback but not the gas, so the card's dormant-not-closed reading holds.

### Questions

- Whose money is at stake? The helper holds nothing and serves whichever contract calls update(); no call or source shows whose funds its random numbers gate.
