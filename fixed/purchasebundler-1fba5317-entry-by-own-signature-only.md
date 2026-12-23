---
id: purchasebundler-1fba5317-entry-by-own-signature-only
format: 2
title: Signed orders stop for makers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A maker's signed order must recover to the maker by ECDSA; a maker address holding code is not asked
  ERC-1271.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  name: PurchaseBundler
  code: verified
  code_url: https://etherscan.io/address/0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd07a25e6a22e9158162699490aa6a9464e14c50a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/PurchaseBundler.sol
  has: contract PurchaseBundler is
  says: the contract's name
  line: 30
  for:
  - name
- id: inherit
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/PurchaseBundler.sol
  has: TradeMarketplace,
  says: the contract inherits the order marketplace code
  line: 35
  for:
  - notes
- id: exec
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/TradeMarketplace.sol
  has: _executeOrder(order, msg.sender);
  says: executeOrder runs an order for its caller as taker
  lines:
  - 33
  - 35
  for:
  - what
- id: valid
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/TradeMarketplace.sol
  has: _isValidOrder(order);
  says: an order's execution begins with the validity check
  lines:
  - 37
  - 38
  for:
  - what
- id: sigcheck
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/TradeMarketplace.sol
  has: _hasValidSignature(order);
  says: the validity check starts with the signature check
  lines:
  - 90
  - 92
  for:
  - what
- id: recover
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/TradeMarketplace.sol
  has: address signer = ECDSA.recover(hash, order.signature);
  says: the signature is recovered with ECDSA
  lines:
  - 114
  - 118
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  file: src/lib/callbacks/TradeMarketplace.sol
  has: if (signer != order.maker) {
  says: the recovered address must equal the order's maker
  lines:
  - 114
  - 120
  for:
  - evidence-1
  - justification
  - what
- id: nocode
  call: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  data: '0xc7ee908b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000a11ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0de1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000c0de2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: an order with a bad signature reverts at the signature check for a maker address with no code
  for:
  - what
- id: stub
  call: '0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62'
  data: '0xc7ee908b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000a11ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0de1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000c0de2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts the same way when the maker address holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x1fba5317, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording only: the ''Found by'' line (study text about joining or registering) does not describe
    this contract''s order path'
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: A maker''s signed order must recover to the maker by ECDSA; a maker address
    holding code is not asked ERC-1271. (candidate); the refuter was agree, with these remarks the reader accepted
    as wording or stated limits: wording only: the ''Found by'' line (study text about joining or registering) does
    not describe this contract''s order path.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: TradeMarketplace._hasValidSignature (lines 114-120) ECDSA-recovers and compares to order.maker; nocode and stub revert 0x8baa579f with only the maker code differing."
  claims: "f9b3cfc0300c052c1a40f695757df463c82d84567cf4f9079b402130ad80a10d"
related: []
---

## What happens

An order is executed after its signature recovers by ECDSA to the order's maker. A maker address that holds code answering the ERC-1271 magic value is not asked: the call still reverts at the signature check.

## Evidence

- [executeOrder and the signature check](https://etherscan.io/address/0x1fba531724ea2493a15bf5c4ea05f6ab5c0fcd62#code) recover the signer with ECDSA and compare it with the maker.

## Reviewer notes

### Mechanism

Checks exec, valid, sigcheck, recover and compare show the path from executeOrder to the ECDSA recovery and the maker comparison; checks nocode and stub differ only in the code at the maker address and revert the same way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for makers with code: checks nocode and stub show none is asked.

### Questions

- Whether any function lets a maker place an order without a signature is not shown by a check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
