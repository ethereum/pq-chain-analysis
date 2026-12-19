---
id: etherdelta-60394f71-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code loses signed orders; placing the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  name: EtherDelta
  code: verified
  code_url: https://etherscan.io/address/0x60394f71266901a5930bb4e90db5dd26b77f8dad#code
  copies: 23
  family: 5303b4a37c32a0706272b97397eb461d
  upgradeable: 'no'
  admin: '0x38fa9dfb80cb129ed4334a5fff8ad3a7f86c0f00'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to place orders on chain with order() before moving their accounts to real code.
evidence_level: source
checks:
- id: sigtrade
  source: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  file: EtherDelta.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an on-chain order or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  file: EtherDelta.sol
  line: 248
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker place the order on chain by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcancel
  source: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  file: EtherDelta.sol
  line: 308
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the on-chain order or an ECDSA signature by the caller
  for:
  - what
- id: deposit
  source: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  file: EtherDelta.sol
  line: 215
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposits are credited to each user's own balance
  for:
  - whose
- id: fee
  call: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  fn: feeAccount()(address)
  args: []
  is: '0x38fa9dfb80cb129ed4334a5fff8ad3a7f86c0f00'
  says: fees go to the admin's address
  for:
  - whose
- id: bal-admin
  call: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x38fa9dfb80cb129ed4334a5fff8ad3a7f86c0f00'
  is: '163494666533743'
  says: the operator's address holds most of the ETH on the exchange
  for:
  - whose
- id: bal-user
  call: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x31c5a608ab3631eea961c84dcfc79566e4cc2d00'
  is: '996909580303'
  says: another depositor holds the rest
  for:
  - whose
- id: lasttrade
  tx: '0xc6c8cc0b5cca02addd6450748d5acbd6162039db80762adcaeec70aa267fe8c4'
  to: '0x60394f71266901a5930bb4e90db5dd26b77f8dad'
  ok: true
  says: a trade on this exchange in June 2018 (block 5,843,562), its latest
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
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EtherDelta copy (verified): trade and cancelOrder accept an order the maker stored with order()
    or one whose ECDSA signature recovers the maker (lines 248-308); order() and withdrawals are direct calls. A
    maker whose account takes real code loses only signed orders and cancels: a migration notice (PQ-19), re-rated
    from the old LOW to INFORMATIONAL. Whose is mixed: of 0.000164 ETH, about 99% is the admin''s (also the fee
    account) and the rest a depositor''s. The refuter was unsure only of ''latest trade June 2018'', which nothing
    backs past block 24,700,000; the reader reworded it to the latest known trade. Another EtherDelta copy in the
    family, 0x3115b83a, gets a row added from this one.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade and cancelOrder take orders[user][hash] or ecrecover == user (EtherDelta.sol:256,308), and order() (246-250) places the same order by a direct call, so only the signed path is lost"
  claims: "a5c0fdacc89d64388244bf26ac08bc96a6e325b9ad74c1f9b7c2ebcaa28c5e7a"
related: []
---

## What happens

This exchange fills a maker's order when the maker placed it on chain or signed it with ECDSA. A maker whose account takes real code loses signed orders and cancels; orders placed on chain still trade, and an EIP-7702 delegation keeps working. Its latest known trade is from June 2018.

## Evidence

- [trade](https://etherscan.io/address/0x60394f71266901a5930bb4e90db5dd26b77f8dad#code) accepts an order stored by order() or one whose ECDSA signature recovers to the maker.
- [A trade](https://etherscan.io/tx/0xc6c8cc0b5cca02addd6450748d5acbd6162039db80762adcaeec70aa267fe8c4), June 2018.

## Reviewer notes

### Mechanism

trade (EtherDelta.sol line 256) accepts an order when orders[user][hash] is set or ecrecover of the signed hash equals user. order (lines 246-250) sets orders[msg.sender][hash] by a direct call. cancelOrder (line 308) accepts the same two forms for msg.sender. availableVolume (line 292) is a view with the same test. Deposits and withdrawals (lines 214-240) are direct calls by the user; withdraw pays with call.value and all gas (line 222). The admin (also the fee account, an account without code at the block) can change only fees, the account-levels contract, the fee account and the admin; nothing over user balances. Of the 0.000164 ETH held, 0.0001635 ETH is the admin's own balance (its deposit and fees) and about 0.000001 ETH belongs to another depositor.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder compare ecrecover with the user and ask no contract (lines 256, 292, 308).
- Ruled out: funds locked: withdraw and withdrawToken are direct calls by the depositor (lines 219-240); withdraw forwards all gas.
- Ruled out: fixed gas: ecrecover is called with all gas from Solidity source; no constant gas.
- Ruled out: path closed: no pause or switch exists; anyone can still call order and trade, though nobody has since June 2018.
- Ruled out: other copies: the family has 23 addresses; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
