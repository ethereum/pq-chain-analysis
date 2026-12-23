---
id: contract-af0283b5-fixed-gas-recovery
format: 2
title: A dice game's Provable proof check uses a fixed 3,000-gas ecrecover
status: confirmed
severity: CRITICAL
justification: The gas is fixed in code with no setter; a failed proof refunds the bet here instead of settling
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  code: decompiled
  code_url: code/0xe0176b31cd3758e3612e42c7a0139be26e129ec53195b370f9a8d739923678c7.sol
  copies: 3
  family: 65a8c494b88eddb15d62689f197d3dd6
  upgradeable: 'no'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the connector's admin 0xa35f...61cb register a sender; proofs still fail, so draws only ever refund,
  never settle.
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: storeh
  storage: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the mainnet Provable resolver
  for:
  - what
- id: storej
  storage: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: slot 1 holds the connector the resolver names
  for:
  - what
- id: proofcb
  bytecode: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  has: 806338bbfa5014
  says: the proof-checked callback selector 0x38bbfa50 is in the dispatcher
  for:
  - what
- id: refund
  bytecode: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  has: 5b60ff1615610835576000868152600c6020908152604080832054600b835281842054600160a060020a0316845260079092529091205461077c9163ffffffff610f9116565b6000878152600b6020908152604080832054600160a060020a0316835260079091529081902091909155
  says: when the proof return code is non-zero, the bet is added back to the player's balance (slot 7) and stored,
    with no revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: answered
  tx: '0x897270c5d4208948c6c4ad23a4c2962f69f65d130c88c1a312289e238438d024'
  to: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  ok: true
  says: the proof-checked callback from 0x2658...2d51 succeeded at block 5,358,402, this game's one answered draw
  for:
  - notes
- id: withdraw
  bytecode: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  has: 80632e1a7d4d14
  says: withdraw (0x2e1a7d4d) is in the dispatcher
  for:
  - notes
- id: wdtoken
  bytecode: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  has: 63a9059cbb
  says: withdraw pays through a transfer(address,uint256) call to the slot-6 contract, the code's only use of that
    selector
  for:
  - whose
- id: slot6
  storage: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  slot: '0x6'
  is: '0x0000000000000000000000019f06aef97bebb55394e0ce87a308b0d8c7292ce8'
  says: withdraw's payer is contract 0x9f06...2ce8, not this address
  for:
  - whose
- id: s6code
  code: '0x9f06aef97bebb55394e0ce87a308b0d8c7292ce8'
  is: contract
  says: the payer contract has its own code, distinct from this address
  for:
  - whose
- id: ownersetgas
  call: '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  data: '0x71c82c140000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0d5330ed59866efacdad16b4a5674587205d8a38'
  is: 0x
  says: the owner-only query-gas setter does not touch the 3,000-gas call
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf0283b517d2a31235eab54cf2cd0430e32d7795'
  is: '5933282530918400'
  says: this address holds 0.0059 ETH, separate from the slot-6 payout contract
  for:
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the sender that answered this game is not a registered callback address at the block
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - action
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - action
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - action
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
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
- who: r-af0283b5-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified dice game: the Provable proof recovers with a fixed 3,000 gas, no setter and no owner
    bypass; under EIP-8151 a failed proof reads as a bad proof and the callback refunds each bet to the player''s
    balance, so draws only ever refund; players are paid by contract 0x9f06...2ce8; this address''s 0.0059 ETH pays
    Provable fees (whose operator); answered by the first known sender; Provable dormant. Re-rated MEDIUM to CRITICAL
    by the PQ-14 rule (candidate). Two refuter rounds'' objections were applied; a third round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 60208160808360006001610bb8f1 give ecrecover 3,000 gas; the refund bytes credit the bet back when the proof check returns non-zero; owner setters only set query parameters."
  claims: "7a4642e0f25be5243905873026bedb315ec60b136a92b8e3b50766f549d4412e"
related: []
---

## What happens

A Provable randomDS proof must pass a 3,000-gas ecrecover before this dice game settles a bet. Under EIP-8151 that fails; the callback reads it as a bad proof and refunds the bet. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0xaf0283b517d2a31235eab54cf2cd0430e32d7795#code) calls address 1 with a constant 3,000 gas (0x0bb8), the Oraclize/Provable safer_ecrecover idiom.
- [Runtime code](https://etherscan.io/address/0xaf0283b517d2a31235eab54cf2cd0430e32d7795#code): a non-zero proof return code adds the bet back to the player's balance instead of settling it.

## Reviewer notes

### Mechanism

Unverified code (disassembly; decompiler names are its own 4-byte lookups, each confirmed against cast sig). Slot 0 holds the mainnet Provable resolver 0x1d3b...06ed, slot 1 the connector 0x3dbd...fcf6. throwDice debits the caller's internal balance and requests a randomDS proof. The proof callback (selector 0x38bbfa50) requires CALLER == connector.cbAddress() and checks the Ledger proof through safer_ecrecover, CALL(3000, 1, ...) at bytecode offset 27044; under EIP-8151 that call runs out of gas and the proof reads as failed. The callback does not revert on a failed proof: it adds the bet back to the player's credited balance and writes that balance (bytecode pattern at offset found by 'refund'), so every answered draw becomes a refund, never a real outcome. No function sets the 3,000 gas; the owner-only setters (0x71c82c14, 0x7896e98a) only configure query parameters. Players withdraw their credited balance (0x2e1a7d4d) through a separate contract at slot 6 (0x9f06...2ce8), which has its own code and is not this address; this address's own 0.0059 ETH is untouched by withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: LOW (an owner or consumer bypass): no function lets the owner credit a real draw result; both owner setters only configure query parameters, not the proof check.
- Ruled out: not-affected (closed for good): the connector's admin can still register a new callback sender, so the path is dormant, not closed; the fixed 3,000 gas inside it stays broken regardless of who the sender is.
- Ruled out: A wrong verdict: a failed proof only refunds the player's own stake back to their balance; it never pays out a win on an unverified number.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
