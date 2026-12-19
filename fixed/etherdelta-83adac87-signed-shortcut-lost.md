---
id: etherdelta-83adac87-signed-shortcut-lost
format: 2
title: EtherDelta makers whose accounts take real code must post orders with order()
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders of makers with real code stop filling; order() and withdrawals stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83adac87a332f17628ff60d46238b490a052feba'
  name: EtherDelta
  code: verified
  code_url: https://etherscan.io/address/0x83adac87a332f17628ff60d46238b490a052feba#code
  copies: 7
  family: fd57e7a5f1d8dda1ed7c2b25e9318879
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Post orders with order() instead of signing them off chain from maker accounts that will take real code.
evidence_level: source
checks:
- id: trade
  source: '0x83adac87a332f17628ff60d46238b490a052feba'
  file: EtherDelta.sol
  lines:
  - 254
  - 259
  has: (orders[user][hash] || ecrecover(
  says: trade fills an order stored by its maker or whose signature recovers to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x83adac87a332f17628ff60d46238b490a052feba'
  file: EtherDelta.sol
  lines:
  - 246
  - 250
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order under the same hash with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x83adac87a332f17628ff60d46238b490a052feba'
  file: EtherDelta.sol
  lines:
  - 219
  - 224
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller's own ETH balance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x83adac87a332f17628ff60d46238b490a052feba'
  file: EtherDelta.sol
  lines:
  - 214
  - 217
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposits are credited to each user's own balance
  for:
  - evidence-2
  - whose
- id: order-call
  call: '0x83adac87a332f17628ff60d46238b490a052feba'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
- id: withdraw-call
  call: '0x83adac87a332f17628ff60d46238b490a052feba'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x83adac87a332f17628ff60d46238b490a052feba'
  is: '0'
  says: the exchange holds no ETH
  for:
  - evidence-3
  - what
- id: admin
  call: '0x83adac87a332f17628ff60d46238b490a052feba'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the admin is the zero address, so nobody can call the admin setters
  for:
  - evidence-3
  - what
- id: fee-acct
  call: '0x83adac87a332f17628ff60d46238b490a052feba'
  fn: feeAccount()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the fee account is the zero address
  for:
  - evidence-3
  - whose
- id: fee-take
  call: '0x83adac87a332f17628ff60d46238b490a052feba'
  fn: feeTake()(uint256)
  is: '0'
  says: the take fee is zero
  for:
  - evidence-3
  - whose
- id: fee-make
  call: '0x83adac87a332f17628ff60d46238b490a052feba'
  fn: feeMake()(uint256)
  is: '0'
  says: the make fee is zero
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
  pattern: PQ-19
reviews:
- who: r-83adac87, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta copy: trade fills a stored order or one whose signature ecrecovers to the maker, no
    ERC-1271; order() and withdraw need no signature; admin, fee account and fees are zero, holds no ETH. LOW to
    INFORMATIONAL signed-shortcut notice (PQ-19). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts a stored order or an ecrecover match to the maker (trade, order); withdraw needs no signature (withdraw); admin and fees zero (admin, fee-acct)"
  claims: "1e5999652dda060ea9799de5897ec3dc432e5c6eb1b469af261fe8efae96f4b0"
related: []
---

## What happens

This EtherDelta fills a maker's order when the maker posted it on chain with order() or signed it with ECDSA. A maker whose account takes real code loses only the signed route; an EIP-7702 delegation keeps it, and withdrawals take no signature. It holds no ETH, and its admin is the zero address.

## Evidence

- [trade](https://etherscan.io/address/0x83adac87a332f17628ff60d46238b490a052feba#code) fills an order the maker stored with order() or whose signed hash recovers to the maker by ecrecover; no ERC-1271.
- [withdraw](https://etherscan.io/address/0x83adac87a332f17628ff60d46238b490a052feba#code) pays a user's own ETH balance with no signature; deposits are credited to each user.
- The [exchange](https://etherscan.io/address/0x83adac87a332f17628ff60d46238b490a052feba) holds no ETH; its admin, fee account and fees are all zero.

## Reviewer notes

### Mechanism

trade (lines 252-263) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is set or ecrecover of the prefixed hash equals the maker named in the call; tradeBalances then moves balances. order() (lines 246-250) sets orders[msg.sender][hash] for the caller with no signature, so a maker with real code still places orders by a direct call. cancelOrder (lines 306-311) accepts the same two routes for msg.sender. withdraw (219-224) and withdrawToken (234-240) pay the caller's own balance with no signature, forwarding all gas but a constant. The recovery is a raw ecrecover, no library and no ERC-1271 path. Deployed at block 4,913,246 (code empty at 4,913,245). At block 26,438,999 admin, feeAccount, accountLevelsAddr, feeMake, feeTake and feeRebate are all zero; with admin zero nobody can call the admin setters (lines 181-212). It holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch: trade, availableVolume and cancelOrder compare the raw ecrecover result with the maker (lines 256, 292, 308); no signature-checker library is used.
- Ruled out: a fixed gas amount for the recovery: every CALL in the runtime code forwards GAS minus a constant (for example PUSH2 0x646e GAS SUB CALL), none a constant below 6,100.
- Ruled out: PQ-15: the signed order is checked in the same trade call that uses it, and the maker can always cancel it or post it with order().
- Ruled out: a proxy or clone use: the tool read no proxy slots and no DELEGATECALL; the dossier lists no copies or dependents for this address.
- Ruled out: early use: logs of this address from block 4,913,246 to 4,921,245 are empty; later activity was not scanned (no wide log scans).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
