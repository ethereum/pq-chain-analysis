---
id: contract-f17b5222-fixed-gas-recovery
format: 2
title: Unverified dice contract checks its only RandomDS proof with fixed gas
status: confirmed
severity: CRITICAL
justification: Only source is RandomDS, checked with a fixed 3,000-gas ecrecover; no other source exists.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  code: decompiled
  code_url: code/0x21c872ee60e26d93ddf4687a5ed5f0b6943a8b79a4b2f5efc092281de2a65a6f.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x178370ac3ac81c563bd4f7c0e688ab26348b173e'
value:
  usd: 194
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement game contract whose proof check forwards enough gas, or drops the proof; this one has
  no owner setting to switch.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  has: 60208160808360006001610bb8f1
  says: a raw CALL to address 1, 128 bytes in, 32 out, with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cbsel
  selector: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: __callback(bytes32,string,bytes)
  says: the RandomDS proof callback (selector 0x38bbfa50) is in the dispatch table
  for:
  - evidence-2
  - justification
  - what
- id: betsel
  selector: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: bet(uint256,uint256)
  says: the wager entry point is in the dispatch table
  for:
  - what
- id: nosource
  bytecode: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  has: 55524c
  absent: true
  says: no "URL" datasource string exists, unlike the sibling raffle contracts' Qrng path
  for:
  - justification
  - what
- id: wd
  selector: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: withdraw(uint256)
  says: depositors withdraw their own ledger balance directly (0x2e1a7d4d), no signature, no oracle
  for:
  - what
- id: oarconst
  bytecode: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the standard Oraclize mainnet resolver address is hard-coded in the runtime code
  for:
  - what
- id: ownerbal
  call: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: ownerBalance()(uint256)
  is: '0'
  says: the house's own ledger balance is zero
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  is: '107263517828893750'
  says: ETH held at the block, none of it the house's own balance
  for:
  - whose
- id: owner
  call: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: owner()(address)
  is: '0x178370ac3ac81c563bd4f7c0e688ab26348b173e'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x178370ac3ac81c563bd4f7c0e688ab26348b173e'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x178370ac3ac81c563bd4f7c0e688ab26348b173e'
  is: 17
  says: the owner has sent transactions
  for:
  - notes
- id: ownerok
  call: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x178370ac3ac81c563bd4f7c0e688ab26348b173e'
  is: 0x
  says: the owner can call the only privileged setters
  for:
  - action
- id: ownerfail
  call: '0xf17b52226d78070696ff2dddcb08bb65986054e1'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: caller must be the owner
  says: a plain address cannot
  for:
  - action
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
- who: r-f17b5222-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified dice contract: RandomDS is its only randomness path, its proof recovers a Ledger signature
    with a fixed 3,000 gas, no setting switches it; Provable''s two known senders are silent since early 2022 and
    unregistered (dormant). Depositors withdraw their own balances directly with withdraw(uint256), unsigned: liveness.
    Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s objections (the sweep sentence,
    the direct withdraw) were applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 60208160808360006001610bb8f1 call address 1 with a literal 3,000 gas in the RandomDS proof check; URL (55524c) is absent, so random is the only source; no proxy."
  claims: "4bb9be627827500fe81a15e53bb61610124bfd373fec681f458199738270f275"
related: []
---

## What happens

bet() queries Provable for a RandomDS proof to settle each bet. The proof check recovers a Ledger signature with a fixed 3,000-gas ecrecover; EIP-8151 fails it. No other source exists. Provable's senders, silent since 2022, are unregistered; its admin can re-register one. Depositors withdraw direct.

## Evidence

- [runtime code](https://etherscan.io/address/0xf17b52226d78070696ff2dddcb08bb65986054e1#code) calls address 1 with a fixed 3,000 gas, 128 bytes in, 32 out.
- [decompiled __callback(bytes32,string,bytes)](https://etherscan.io/address/0xf17b52226d78070696ff2dddcb08bb65986054e1#code) (selector 0x38bbfa50) is the only proof-checking callback.

## Reviewer notes

### Mechanism

bet(uint256,uint256) (selector 0x6ffcc719) is reached by any caller but the owner; it builds an Oraclize RandomDS query against the standard mainnet resolver 0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed, hard-coded in the runtime code, the same resolver the sibling ProgressiveRaffle and UBets cards use. The only datasource string in the runtime code is the literal "random"; no "URL" or other datasource exists, so RandomDS is the sole source. The proof-checking callback, decompiled as Unresolved_38bbfa50 (selector 0x38bbfa50, __callback(bytes32,string,bytes)), requires the caller to be the registered Provable callback address and a matching pending query, then runs SHA-256 checks matching the Ledger RandomDS proof layout before a raw CALL to address 1, 128 bytes in, 32 out, a fixed 3,000 gas: the inlined safer_ecrecover/verifySig pattern, byte for byte on the gas and size operands, in the verified sibling contracts. Under EIP-8151 that CALL always fails, and no function among the 24 selectors (bet, deposit, withdraw, both callbacks, getters, and the owner-only setMaxBet/setHouseCommissionPercentage/setMinBet/transferOwnership) offers another source or more gas. ownerBalance() is 0 while the contract holds 0.107 ETH, so that ETH sits in other addresses' balances, not the operator's. No call in 90 days and the last recovery was block 9,001,520 (2019): dormant, not closed for good, since bet() and deposit() still accept calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: LOW (an update path exists): no function in the dispatch table switches the random source or the ecrecover gas; the three owner-only setters only change the bet limits, the commission and the owner.
- Ruled out: not-affected: the contract still accepts bet() and deposit() calls; recoveries ran as recently as 2019, so the path is only dormant, not closed for good.
- Ruled out: A proxy: the tool reads no proxy, and the dispatch table has no delegatecall-style forwarder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
