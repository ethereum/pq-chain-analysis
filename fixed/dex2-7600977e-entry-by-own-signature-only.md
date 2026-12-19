---
id: dex2-7600977e-entry-by-own-signature-only
format: 2
title: DEx.top traders whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves its own account to real code; ETH out is a 2,300-gas transfer.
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
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Tell traders to set a withdraw address or withdraw ETH before moving to real code, unless it accepts a 2,300-gas
  transfer.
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
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setwa
  source: '0x7600977eb9effa627d6bd0da2e5be35e11566341'
  file: Dex2.sol
  lines:
  - 145
  - 148
  has: traders[msg.sender].withdrawAddr = withdrawAddr;
  says: a trader sets its withdraw address once by its own call
  for:
  - action
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdrawEth itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin who submits a trade calls the trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdrawEth itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "d160df697f276d05af32432fd94539864bfef6b86fa80cbd6f308074e323f45d"
related: []
---

## What happens

DEx.top's admin submits trades; each new order counts only if its ECDSA signature recovers to the trader named in it. A trader whose account takes real code can place no new order; an EIP-7702 delegation keeps working. ETH leaves by a 2,300-gas transfer to the trader or its withdraw address.

## Evidence

- [parseNewOrder](https://etherscan.io/address/0x7600977eb9effa627d6bd0da2e5be35e11566341#code) reverts unless ecrecover returns the order's trader.
- [withdrawEth](https://etherscan.io/address/0x7600977eb9effa627d6bd0da2e5be35e11566341#code) pays with transfer, a 2,300-gas stipend.

## Reviewer notes

### Mechanism

exeSequence (lines 261-350) is admin-only. Its MatchOrders operation reads a stored order or parses a new one with parseNewOrder (lines 551-574), which recovers the signature under two message formats and reverts unless one equals the trader in the order key (lines 560-563). No other function creates an order, and no caller comparison bypasses the recovery. An order already stored keeps matching without a new signature. Withdrawals: the admin initiates them in exeSequence (0xDE02) without an on-chain signature, then anyone calls withdrawEth, which pays the trader or its one-time withdraw address with transfer (line 208). The admin at the block is an account with no code and nonce 234,368; the market status is 0, active.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a direct order path (PQ-19): orders enter only through parseNewOrder inside admin-only exeSequence.
- Ruled out: a closed market: marketStatus is 0 (active) and the admin key is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
