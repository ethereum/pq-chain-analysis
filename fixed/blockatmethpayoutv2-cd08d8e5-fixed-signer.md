---
id: blockatmethpayoutv2-cd08d8e5-fixed-signer
format: 2
title: BlockATM payout finance keys cannot be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a finance key's account takes real code; no function replaces the finance keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  name: BlockATMEthPayoutV2
  code: verified
  code_url: https://etherscan.io/address/0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248#code
  copies: 3
  family: adfd1a789f3797b57604649b2ffabdd1
  upgradeable: 'no'
  admin: '0x26fe53b4377dda7e1288bf4fdc5b5ad350bf4bb6'
value:
  usd: 25016
  basis: held
activity:
  txs_90d: 70
impact: liveness
action: Keep both finance keys free of real code, or deploy a new payout contract with new finance keys before migrating
  them.
evidence_level: source
checks:
- id: recover
  source: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  file: BlockATMEthPayoutV2.sol
  lines:
  - 1740
  - 1741
  has: if (!financeMap[signer]) revert NotTheFinance();
  says: the batch signature is recovered and must come from a finance address
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  file: BlockATMEthPayoutV2.sol
  line: 1346
  has: processList(newFinanceList, financeMap);
  says: the finance set is written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: list
  call: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  fn: getOwnerAddressList()(address[])
  args: []
  is:
  - '0x91b87d69debb9a2ce1c93ae67d2436e61a29a116'
  - '0x7aa3e9c8324c70cfa5028a429df8d1035b96aedb'
  says: two finance addresses at the block
  for:
  - action
  - justification
  - what
- id: nonce-now
  call: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  fn: globalNonce()(uint256)
  args: []
  is: '129'
  says: signed payout nonce at the block
  for:
  - what
- id: nonce-before
  call: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  fn: globalNonce()(uint256)
  args: []
  is: '114'
  at: 26300000
  says: 'signed payout nonce at block 26,300,000: payouts ran since'
  for:
  - what
- id: payout-tx
  tx: '0xa6d39a9f6ff990c0856f0244ebd78fdbb614e550e878b303fb31672989d90b7f'
  to: '0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248'
  ok: true
  says: a successful call to this contract whose recovery returned a finance key
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd08d8e5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlockATM''s ETH payout contract (v2): a batch payout sent by a proxy runs only when signed by
    one of two finance keys set in the constructor; financeMap and financeList are written nowhere else, so no function
    replaces them. Payouts ran up to the block (payout counter 114 at block 26,300,000, 129 at the block). A finance
    key that takes real code is refused: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL.
    The direct withdrawByFinancial path is switched off at the block (financeOperationsEnabled false), which the
    owner can switch on; the card keeps it under ruled out. The same check is filed once: the row''s signed-shortcut-lost
    sibling is covered by this card. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (BlockATMEthPayoutV2.sol:1740-1741) requires financeMap[signer]; financeMap is written only by processList in the constructor (1346); node confirms list and nonces"
  claims: "c5a54330c35be88eed0ee36f9a365e7ec06d3766b83bb09557940016d06fe2a7"
related: []
---

## What happens

This payout contract pays out a batch sent by a proxy only when the batch is signed by one of two finance keys fixed at deployment. Batch payouts ran up to the block. If a finance key's account takes real code, its signed batches are refused; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xcd08d8e570378ddb48dd5f7a5a0b702ddaa7e248#code) recovers the signer and requires it to be a finance address set only in the constructor.
- [A signed payout](https://etherscan.io/tx/0xa6d39a9f6ff990c0856f0244ebd78fdbb614e550e878b303fb31672989d90b7f) to this contract, shortly before the block.

## Reviewer notes

### Mechanism

payoutByProxy and batchPayoutWithAllowance call _validateProxyPayout, whose _validateSignature (lines 1724-1742) recovers the signer of the batch hash and reverts with NotTheFinance unless financeMap[signer]. financeMap is written only by processList in the constructor (line 1346); no other function writes it, and the owner is an immutable with no setter for finance keys. The contract is not a proxy. getOwnerAddressList returns two finance addresses, both without code at the block. globalNonce went from 114 (block 26,300,000) to 129, so signed payouts are in use. A finance key with real code can still call withdrawByFinancial directly (msg.sender check), but financeOperationsEnabled is false at the block; only the owner can enable it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: _validateSignature has none (lines 1724-1742).
- Ruled out: a setter for financeMap: only processList in the constructor writes it; burn() only sets a flag that nothing reads.
- Ruled out: the family replay (tx 0x34ef99...) runs at another address of this code, so it is not cited.
- Ruled out: a direct path: withdrawByFinancial lets a finance account move tokens by its own call, but it is disabled at the block (financeOperationsEnabled false) and is not a batch payout with fee.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
