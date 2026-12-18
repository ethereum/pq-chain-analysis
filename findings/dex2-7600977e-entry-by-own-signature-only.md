---
id: dex2-7600977e-entry-by-own-signature-only
format: 2
title: "A trader’s fixed payout address may reject ETH from Dex2"
status: confirmed
severity: INFORMATIONAL
justification: "Moving a fixed payee to code that needs more than 2,300 gas can block ETH even when an order signature passes."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  name: Dex2
  code: verified
  code_url: https://etherscan.io/address/0x7600977eb9effa627d6bd0da2e5be35e11566341#code
  copies: 5
  family: 3072037f7cf1e581e685c36ee14d7d74
  upgradeable: 'no'
  admin: '0xfd2d91100c786fcb1f3e8103ca1880a869828b1f'
value:
  usd: 299224
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
unfixed: no-signature
action: "Tell traders to check the payout address before migration. If unset, choose one that accepts ETH with 2,300 gas."
evidence_level: source
checks:
- id: adminonly
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  lines:
  - 261
  - 262
  has: if (msg.sender != admin) revert();
  says: only the admin can submit a trading sequence
  for:
  - what
- id: neworder
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  line: 306
  has: makerOrder = parseNewOrder(
  says: a new order is parsed and its signature checked
  for:
  - what
- id: sig1
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  line: 560
  has: if (traderAddr != ecrecover(hash1, v, bytes32(body[i + 2]), bytes32(body[i + 3]))) {
  says: the order signature is recovered with ecrecover and compared with the trader
  for:
  - evidence-1
  - justification
  - what
- id: sig2
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  line: 563
  has: if (traderAddr != ecrecover(hash2, v, bytes32(body[i + 2]), bytes32(body[i + 3]))) revert();
  says: if the second format does not recover the trader either, the sequence reverts
  for:
  - evidence-1
  - justification
  - what
- id: ethout
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  line: 208
  has: withdrawAddr.transfer(truncatedWei);
  says: ETH is paid out with a 2,300-gas transfer
  for: [action, evidence-2, justification, what, notes]
- id: setwa
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  lines:
  - 145
  - 148
  has: traders[msg.sender].withdrawAddr = withdrawAddr;
  says: a trader sets its withdraw address once by its own call
  for: [action, what, justification, notes]
- id: admin
  call: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  fn: admin()(address)
  is: '0xfd2d91100c786fcb1f3e8103ca1880a869828b1f'
  says: the admin at the block
  for:
  - what
- id: adminlive
  nonce: '0xfd2d91100c786fcb1f3e8103ca1880a869828b1f'
  is: 234368
  says: the admin key has sent 234,368 transactions
  for:
  - what
- id: status
  call: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  fn: marketStatus()(uint8)
  is: 0
  says: the market is active
  for:
  - what
- id: payout
  source: "0x7600977eb9effa627d6bd0da2e5be35e11566341"
  file: Dex2.sol
  lines: [194, 208]
  has: "if (withdrawAddr == 0) withdrawAddr = traderAddr;"
  says: "withdrawEth defaults to the trader when no withdrawal address has been set"
  for: [what, justification, action, notes, whose]
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7600977e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DEx.top Dex2: a new order needs the trader''s own signature and enters only through the admin''s
    submissions; the market is active. ETH leaves by a 2,300-gas transfer (funds-locked for code that refuses it;
    the action names setting a withdraw address). Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL. Refuter
    agreed with no objection.'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Dex2.sol:145\u2013148 and 194\u2013208 show that the selected payee cannot be reset and withdrawEth uses transfer independently of order recovery."
  claims: "1391ee6264729d02857a3afdda2f32b348cd12721072905c81f3638e48271e67"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawEth pays the trader by transfer. That balance is the trader's, and a vouch does not raise the 2,300-gas stipend."
  claims: "96c84a1c7939a850d319287caab4791525f889853d8ade336807e0b01c11e7b4"
related: []
---

## What happens

The admin submits orders. Even if a trader’s new wallet vouches for its order signature, withdrawEth still sends ETH with 2,300 gas to the trader or a one-time payout address. If the chosen address gains code that needs more gas, the payment fails.

## Evidence

- [parseNewOrder](https://etherscan.io/address/0x7600977eb9effa627d6bd0da2e5be35e11566341#code) reverts unless ecrecover returns the order's trader.
- [withdrawEth](https://etherscan.io/address/0x7600977eb9effa627d6bd0da2e5be35e11566341#code) pays with transfer, a 2,300-gas stipend.

## Reviewer notes

### Mechanism

Only the admin submits exeSequence. parseNewOrder checks the trader under two hash formats (560–563); marketStatus is 0. A separate withdrawEth call pays a pending withdrawal without checking a signature. The default recipient is the trader. setWithdrawAddr can replace that default once, not change an address already set (145–149).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
