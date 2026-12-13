---
id: contract-a2aac235-fixed-gas-recovery
format: 2
title: Oraclize randomness proof check uses a fixed 3,000 gas recovery
status: candidate
severity: CRITICAL
justification: Checks a proof with a fixed 3,000 gas recovery; no owner or upgrade path exists.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2aac2356202c6af8244bb51a6bef550188dadcf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move any use of this contract's randomness to another source before the fork; it has no owner or upgrade
  to fix it.
evidence_level: bytecode
checks:
- id: gas3000
  bytecode: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  has: 60006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oar
  bytecode: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize address resolver as a constant
  for:
  - justification
  - what
- id: conn
  storage: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract uses the Oraclize connector
  for:
  - justification
- id: cbsel
  selector: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize proof callbacks
  for:
  - what
- id: cbrev
  call: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  data: '0x38bbfa500000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a callback from another sender reverts
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender count in 2021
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
  is: 63418
  at: 13000000
  says: oracle sender count in August 2021
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: count in January 2022
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: no-upgrade
  selector: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function
  for:
  - action
- id: no-owner
  selector: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  fn: owner()
  absent: true
  says: no owner() function
  for:
  - action
- id: implslot
  storage: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes

- id: adminslot
  storage: '0xa2aac2356202c6af8244bb51a6bef550188dadcf'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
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
- who: r-a2aac235, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty; it should say the contract has no owner or upgrade path, so users of its
    randomness must move to another source before the fork (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize randomness consumer: each proof''s recovery is a CALL to precompile 0x01
    with a constant 3,000 gas; no owner, no proxy, no upgrade. Re-rated MEDIUM -> CRITICAL PQ-14 (fixed gas, no
    update path; holds no ETH). The oracle''s known senders are silent since January 2022. Candidate: bytecode evidence
    and the #662 family question. Reader correction from the refuter: an action was added (move the randomness use
    elsewhere; refuter''s no-owner and no-upgrade checks).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode CALL(3000, precompile 1) in the Oraclize proof check; no owner or upgradeTo; all 7 PUSH20 constants listed in the card match the disassembly"
  claims: "a9d80d13db4de0d70bf638c14d674d33399d9eff06fb9062b57255312a868523"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas3000 re-run: one literal-3,000 CALL to precompile 1; owner() and upgradeTo are absent and the proof callback reverts for other senders, so there is no update path"
  claims: "18791efffa2f419d0e72a42524d576cc0dacd32fc9c7aa913886aa4bb1cf244c"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "38d70497ed1c5aa909200d3c400f3381a9ca3196b88115463b55ba857b97be9c"
related: []
---

## What happens

This contract takes Oraclize randomness and checks each proof with a signature recovery given a fixed 3,000 gas. Under the change that recovery runs out of gas, so every proof fails and no random number is delivered. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xa2aac2356202c6af8244bb51a6bef550188dadcf#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified bytecode. Storage slot 0 holds the Oraclize address resolver 0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed and slot 1 its connector 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6. The callback __callback(bytes32,string,bytes) (selector 0x38bbfa50) checks the oracle's Ledger proof; the proof check calls precompile 0x01 at offset 0x22d8 with PUSH2 0x0bb8 (3,000) as its gas. Address constants in the code: 0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed, 0xc03a2615d5efaf5f49f60b7bb6583eaec212fdf1, 0xb7a07bcf2ba2f2703b24c0691b5278999c59ac7e, 0x146500cfd35b22e4a392fe0adc06de1a1368ed48, 0x6f485c8bf6fc43ea212e93bbf8ce046c7f1cb475, 0x20e12a1f859b3feae5fb2a0a32c18f5a65555bbf, 0x51efaf4c8b3c9afbd5ab9f4bbc82784ab6ef8faa (the usingOraclize resolver list per network); the only key the proof path compares with is the Ledger proof key (PUSH32 0x7fb95646…/0x537a2f8e…), not an Ethereum account. No owner: storage slots 3 to 5 are zero and owner() does not answer; not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no DELEGATECALL, no upgrade selector, no owner (owner() gives no answer); the connector's admin can change the connector but not the gas fixed in this code.
- Ruled out: a callback from any sender: __callback from 0x...dead reverts, so only the oracle's sender reaches the proof check.
- Ruled out: whether a valid proof passes today (an inverted check) could not be shown without a real callback; the gateway allows no log scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: one literal-3,000 CALL to precompile 1 (60006001610bb8f1), no DELEGATECALL, the EIP-1967 implementation and admin slots are zero and owner() and upgradeTo are absent, so there is no update path.

### Questions

- Whose money is at stake? The code is unverified bytecode, has no owner and holds nothing; no call or source shows who requests its randomness or owns the balance.
