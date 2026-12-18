---
id: comptrollerlib-ae9de829-sender-gas-limits
format: 2
title: Enzyme fund trades sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: The fund owner's wallet sets the gas limit; a real trade sent with a tight limit reverts under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae9de8298826d662e5ea571b2a94897bba1c778e'
  name: ComptrollerLib
  project: enzyme
  code: verified
  code_url: https://etherscan.io/address/0x03f7f3b8da875881206655d8099b9dacf721f1ef#code
  proxy_of: '0x03f7f3b8da875881206655d8099b9dacf721f1ef'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the fund owner's wallet re-estimate trade gas limits under EIP-8151 instead of reusing today's tight
  estimates.
evidence_level: executed
checks:
- id: impl
  storage: '0xae9de8298826d662e5ea571b2a94897bba1c778e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000003f7f3b8da875881206655d8099b9dacf721f1ef'
  says: the comptroller proxy runs ComptrollerLib 0x03f7f3b8...f1ef
  for:
  - what
- id: vault
  call: '0xae9de8298826d662e5ea571b2a94897bba1c778e'
  fn: getVaultProxy()(address)
  is: '0x542cb01f1f014b2dc34901ef6f3b3fd9624c113b'
  says: the comptroller controls vault 0x542cb01f...113b
  for:
  - what
- id: owner
  call: '0x542cb01f1f014b2dc34901ef6f3b3fd9624c113b'
  fn: getOwner()(address)
  is: '0xcb7e67bf8d9c0401194fd9ac5f2e58ceb6758a1c'
  says: the vault's owner is the trade's sender 0xcb7e67bf...8a1c
  for:
  - action
  - evidence-1
  - justification
  - what
- id: im
  call: '0xae9de8298826d662e5ea571b2a94897bba1c778e'
  fn: getIntegrationManager()(address)
  is: '0x31329024f1a3e4a4b3336e0b1dfa74cc3fec633e'
  says: its integration manager is 0x31329024...633e, the extension the trade called
  for:
  - what
- id: route
  source: '0x03f7f3b8da875881206655d8099b9dacf721f1ef'
  file: contracts/release/core/fund/comptroller/ComptrollerLib.sol
  line: 244
  has: IExtension(_extension).receiveCallFromComptroller(__msgSender(), _actionId, _callArgs);
  says: callOnExtension passes the caller and the call on to the extension
  for:
  - what
- id: tx
  tx: '0xe1fea8c66a8cc81837a011b5dcf7a385c52eae81a208f6d8b97247642c2ccac4'
  to: '0xae9de8298826d662e5ea571b2a94897bba1c778e'
  ok: true
  says: a real trade to this comptroller, limit 550,839, gasUsed 463,491, succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  code: '0xcb7e67bf8d9c0401194fd9ac5f2e58ceb6758a1c'
  is: delegation
  says: the sender is an EIP-7702 account that sets its own gas limit
  for:
  - action
  - evidence-1
  - justification
- id: r-today
  replay: '0xe1fea8c66a8cc81837a011b5dcf7a385c52eae81a208f6d8b97247642c2ccac4'
  run: today
  ok: true
  says: the trade succeeds replayed as sent, 463,491 gas
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0xe1fea8c66a8cc81837a011b5dcf7a385c52eae81a208f6d8b97247642c2ccac4'
  run: eip8151
  ok: false
  says: under EIP-8151 alone the same trade reverts at its 550,839 limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bt-rec
  source: '0xd20c024560cca40288c05bab650ac087ae9b0f6e'
  file: contracts/trading/BatchTrade.sol
  lines:
  - 502
  - 503
  has: address recoveredAddress = hash.toEthSignedMessageHash().recover(_trade.signature);
  says: BatchTrade recovers each trade's signature with ECDSA
  for:
  - evidence-2
  - what
- id: bt-gas
  bytecode: '0xd20c024560cca40288c05bab650ac087ae9b0f6e'
  has: 90526080810185905260019060a0016020604051602081039080840390855afa
  says: BatchTrade's recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xfd3e9d654ac9ebb3fedc67db737995d6ff049fe4'
  is: empty
  says: BatchTrade's trade signer has no code
  for:
  - evidence-2
- id: bb-rec
  source: '0xbbbbbbb520d69a9775e85b458c58c648259fad5f'
  file: src/base/BebopSigning.sol
  line: 147
  has: address signer = ecrecover(hash, v, r, s);
  says: Bebop recovers EIP-712 order signatures with ecrecover
  for:
  - evidence-3
  - what
- id: bb-gas
  bytecode: '0xbbbbbbb520d69a9775e85b458c58c648259fad5f'
  has: 838052039060015afa
  says: Bebop's recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - evidence-3
  - what
- id: maker-code
  code: '0xc4d50263c1e89b65b63c830ff93fadc957064fa4'
  is: empty
  says: the trade's Bebop maker has no code
  for:
  - evidence-3
- id: accnow
  call: '0x542cb01f1f014b2dc34901ef6f3b3fd9624c113b'
  fn: getAccessor()(address)
  is: '0xae9de8298826d662e5ea571b2a94897bba1c778e'
  at: 26538999
  says: the vault still uses this comptroller at block 26,538,999
  for:
  - notes
- id: ownnow
  call: '0x542cb01f1f014b2dc34901ef6f3b3fd9624c113b'
  fn: getOwner()(address)
  is: '0xcb7e67bf8d9c0401194fd9ac5f2e58ceb6758a1c'
  at: 26538999
  says: with the same owner at block 26,538,999
  for:
  - notes
- id: team
  source: '0x03f7f3b8da875881206655d8099b9dacf721f1ef'
  file: ComptrollerLib.sol
  line: 33
  has: '@author Enzyme Council'
  says: 'the verified source names the team: @author Enzyme Council'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae9de829, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: Enzyme ComptrollerLib proxy of vault ''JMS DEPOSTITED CRYPTO''; trade 0xe1fea8c6,
    sent by the vault owner''s EIP-7702 account (it sets the limit), recovers BatchTrade''s trade signer and a Bebop
    maker (both cold, no fixed gas) with a 550,839 limit 3,967 above the least that passes, and reverts in the EIP-8151
    replay. LOW PQ-18, liveness, candidate (no more-gas run). Refuter agreed with no objection (14 checks).'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team enzyme rests on `team`: contracts/release/core/fund/comptroller/ComptrollerLib.sol lines 33-33: /// @author Enzyme Council <security@enzyme.finance>"
  claims: "afaf3bfd44621073313fbeae68d5437184b88e0a7898617e393b297ab13d3367"
related: []
---

## What happens

This Enzyme fund's comptroller sends its owner's trades through its integration manager; one real trade recovers a BatchTrade trade signature and a Bebop maker's, with no fixed gas amount. Replayed under EIP-8151 at the owner's limit of 550,839, it reverts; it succeeds today.

## Evidence

- [A real trade](https://etherscan.io/tx/0xe1fea8c66a8cc81837a011b5dcf7a385c52eae81a208f6d8b97247642c2ccac4) sent by the fund's owner with a 550,839 gas limit succeeds replayed today and reverts replayed under EIP-8151.
- [BatchTrade](https://etherscan.io/address/0xd20c024560cca40288c05bab650ac087ae9b0f6e#code) recovers its trade signature with ECDSA and no fixed gas amount.
- [Bebop's settlement](https://etherscan.io/address/0xbbbbbbb520d69a9775e85b458c58c648259fad5f#code) recovers the maker's EIP-712 signature with ecrecover and no fixed gas amount.

## Reviewer notes

### Mechanism

ComptrollerProxy 0xae9de829...778e runs ComptrollerLib 0x03f7f3b8...f1ef (EIP-1967 slot). callOnExtension (ComptrollerLib.sol lines 232-245) passes __msgSender() and the call to the fee, integration or external-position manager; ComptrollerLib recovers no signature itself. Transaction 0xe1fea8c66a8cc81837a011b5dcf7a385c52eae81a208f6d8b97247642c2ccac4 (block 26,426,840) came from 0xcb7e67bf...8a1c, the owner of vault 0x542cb01f...113b and an EIP-7702 account (delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b), with limit 550,839 and gasUsed 463,491 after refunds. Its call reaches IntegrationManager 0x31329024...633e, adapter 0x5a1c0e89...79a8 (selector 0x03e38a2b) and BatchTrade 0xd20c0245...0f6e, which recovers the trade signature against tradeSigner 0xfd3e9d65...9fe4 (line 502), then Bebop's swapSingle with maker 0xc4d50263c1e89b65b63c830ff93fadc957064fa4 and a type-0 (EIP-712) maker signature recovered by ecrecover (BebopSigning.sol line 147). Neither signer has code; both recoveries are a STATICCALL to address 1 given GAS. An eth_call of the same calldata from the same sender at the end of block 26,426,839 passes at 546,872 gas and reverts at 546,871, so the limit was 3,967 above the least that passes (not re-runnable: state before the transaction's position in its block differs). Two cold recoveries add 6,200 under EIP-8151, more than that margin; the replay at its own position reverts under EIP-8151 alone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: ComptrollerLib recovers nothing, and BatchTrade and Bebop recover with no fixed gas amount (bytes 855afa / 60015afa).
- Ruled out: a signature refusal rather than gas: the trade signer and the Bebop maker have no code, so EIP-8151 still recovers both.
- Ruled out: the old BatchTrade gas card: this transaction calls this comptroller, not BatchTrade, so the gas row is this address's (see the BatchTrade review of 0xd20c0245...0f6e).
- Ruled out: the signer notices are other cards: batchtrade-d20c0245-rotate-signer-before-migrating and bebopsettlement-bbbbbbb5-order-sig-scheme-select; not folded here.
- Ruled out: a path closed since the block: the vault still names this comptroller as its accessor, with the same owner, at block 26,538,999.

### Questions

- Replay 0xe1fea8c66a8cc81837a011b5dcf7a385c52eae81a208f6d8b97247642c2ccac4 with run eip8151_more_gas: the dossier has only today and eip8151, so that a higher limit fixes it rests on the eth_call bisect and on the recoveries taking no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
