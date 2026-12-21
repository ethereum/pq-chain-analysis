---
id: contract-c634ea67-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code lose signed orders
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a maker who moves its own account to real code; orders posted on chain and withdrawals
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  code: bytecode
  code_url: https://etherscan.io/address/0xc634ea67c44a24c9407e265f6087fe6833f4e60d#code
  copies: 2
  family: 7401bfb7763b9113bbec425bd5912719
  upgradeable: 'no'
  admin: '0x2ef01b493d2e9736ad94de246e3d3c9c8790db1c'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers moving to real code to post orders on chain with order() instead of signing them; withdrawals
  need no signature.
evidence_level: bytecode
checks:
- id: trade-tx
  tx: '0xbc3cf3e7a3b34e283b83ed16a20aa0aedfb6699cc38cfd757cd27967a884aaf5'
  to: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  ok: true
  says: a trade call with a maker's v, r, s succeeded at this address in block 7,152,591
  for:
  - evidence-1
  - justification
  - what
- id: trade-log
  logs: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  topic: '0x6effdda786735d5033bfad5f53e5131abcced9e52be6c507b62d639685fbed6d'
  from: 7152591
  to: 7152591
  count: 1
  has: 0000000000000000000000003dd7c66c69ef3f5c2ca512fb0f5ee0c5daaed3ab0000000000000000000000002ef01b493d2e9736ad94de246e3d3c9c8790db1c
  says: the Trade event names the maker 0x3dd7...d3ab and, as taker, the caller 0x2ef0...db1c
  for:
  - evidence-1
  - what
- id: fills
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x3dd7c66c69ef3f5c2ca512fb0f5ee0c5daaed3ab'
  - '0xa48da556176799f0c337d016a9577b90fb48136f35c4905956c086dced0971f7'
  is: '500000000000000'
  says: the order hash computed from that trade's fields carries its fill, so the hash is the contract's own
  for:
  - evidence-1
  - justification
  - what
- id: not-onchain
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: orders(address,bytes32)(bool)
  args:
  - '0x3dd7c66c69ef3f5c2ca512fb0f5ee0c5daaed3ab'
  - '0xa48da556176799f0c337d016a9577b90fb48136f35c4905956c086dced0971f7'
  is: false
  says: that order was never recorded on chain, so it filled on the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: trade-sel
  selector: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the code has trade, which takes the maker's address and v, r, s
  for:
  - what
- id: order-sel
  selector: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order, which takes no signature
  for:
  - what
- id: order-direct
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: order(address,uint256,address,uint256,uint256,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  - '0x93c9291523cb95c0eb0bc379b0483f4d7fc05072'
  - 1
  - 99999999
  - 1
  from: '0x3dd7c66c69ef3f5c2ca512fb0f5ee0c5daaed3ab'
  is: ''
  says: a maker can post an order by direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-maker
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: withdraw(uint256)()
  args:
  - 2189200917
  from: '0x3dd7c66c69ef3f5c2ca512fb0f5ee0c5daaed3ab'
  is: ''
  says: the maker withdraws its whole ETH balance by direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check for a maker with code
  for:
  - evidence-2
  - justification
  - what
- id: no1271-a
  selector: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check either
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  is: '10000000000000000'
  says: the exchange holds 0.01 ETH
  for:
  - what
  - whose
- id: bal-admin
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x2ef01b493d2e9736ad94de246e3d3c9c8790db1c'
  is: '9999997810799083'
  says: almost all of it is the admin's own exchange balance
  for:
  - what
  - whose
- id: bal-maker
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x3dd7c66c69ef3f5c2ca512fb0f5ee0c5daaed3ab'
  is: '2189200917'
  says: the rest, 2,189,200,917 wei, is the maker's
  for:
  - whose
- id: admin
  call: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  fn: admin()(address)
  is: '0x2ef01b493d2e9736ad94de246e3d3c9c8790db1c'
  says: the account with that balance is the exchange's admin
  for:
  - whose
- id: trade-or-sig
  bytecode: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  has: 54906101000a900460ff1680610df557508573ffffffffffffffffffffffffffffffffffffffff166001826040518080
  says: in trade, the orders[user][hash] flag is loaded and, when set, a jump skips the ecrecover comparison with
    the maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: order-stores
  bytecode: '0xc634ea67c44a24c9407e265f6087fe6833f4e60d'
  has: '60016008600033'
  says: order() writes 1 into the orders mapping (slot 8) keyed by the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-c634ea67, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 and action: the author''s checks (selector, non-reverting order() simulation) do not
    show trade fills an order stored by order() without a signature; unproven as written. The bytecode does show
    it: add bytecode checks like trade-or-sig and order-stores (the card was edited after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta-style exchange (unverified): trade skips the signature for orders stored by order(),
    which takes none; a maker with real code loses only signed orders. PQ-19, INFORMATIONAL from LOW; bytecode,
    candidate. The refuter''s point (prove the order() path) is now backed by its two bytecode checks.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode trade skips the signature for orders flagged in slot 8, which order() sets for the caller; a 2019 trade filled a signed unstored order"
  claims: "1d76446707b4543b9c0406584e5be1f09a82c81943d6cfe31ac93da6c7801eb9"
related: []
---

## What happens

This exchange fills an order its maker signed off chain with ECDSA; the caller is the taker. A maker whose account takes real code loses signed orders; an EIP-7702 delegation keeps working. It can still post orders on chain and withdraw by direct call. It holds 0.01 ETH, nearly all the operator's.

## Evidence

- [A trade in 2019](https://etherscan.io/tx/0xbc3cf3e7a3b34e283b83ed16a20aa0aedfb6699cc38cfd757cd27967a884aaf5) filled an order its maker had signed off chain; the caller was the taker.
- [The code](https://etherscan.io/address/0xc634ea67c44a24c9407e265f6087fe6833f4e60d#code): order records an order for the caller, and trade fills a recorded order without checking a signature.

## Reviewer notes

### Mechanism

The selectors are EtherDelta's (trade, order, orders, cancelOrder, availableVolume, testTrade, withdraw, withdrawToken, admin, feeAccount) plus a changeFeeAccount2. In trade the bytecode hashes the order with sha256, loads orders[maker][hash] (slot 8) and, when set, jumps past the ecrecover comparison; otherwise the signature, under the signed-message prefix, must recover to the maker named in the call, as in EtherDelta. order() writes 1 into orders[caller][hash] and emits Order. In the 2019 trade (block 7,152,591) the admin, as caller, filled an order of 0x3dd7...d3ab: orderFills for that order hash (sha256 of this address and the order fields) is 0.0005 ETH, the amount filled, and orders for it is false, so it filled on the signature; the signature recovers to the maker. order() records an order for the caller with no signature. withdraw pays the caller from its balance by a call that forwards all gas but 34,710; withdrawToken calls the token. The 0.01 ETH held is the admin's own exchange balance plus 2,189,200,917 wei of the maker.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: neither isValidSignature selector is in the code.
- Ruled out: funds locked: withdraw pays the caller its balance without a signature (an eth_call from the maker succeeds).
- Ruled out: a separate forwarder: the recovery runs in this address's own code (no delegatecall; the 2019 trade called this address directly).
- Ruled out: a pause or close flag: the selectors show none; the admin can change fees, the fee account, the account-levels contract and the admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
