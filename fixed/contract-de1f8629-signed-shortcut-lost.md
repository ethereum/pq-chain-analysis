---
id: contract-de1f8629-signed-shortcut-lost
format: 2
title: Exchange makers with real code lose signed orders; on-chain orders stay
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a maker who moves its own account to real code; on-chain orders and withdrawals stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  code: bytecode
  code_url: https://etherscan.io/address/0xde1f8629556f07ad575858f2dcc586a6428466a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf297c5a63a26cf53ae8ce53d53626b1fee69d47e'
value:
  usd: 36
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers moving to real code to place orders on chain with order(); their signed orders stop filling.
evidence_level: bytecode
checks:
- id: sig-ok
  call: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  at: 5588557
  fn: availableVolume(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '20000000000000'
  - '0x78b039921e84e726eb72e7b1212bb35504c645ca'
  - '1000000000000000000'
  - '5598371'
  - '2128013295'
  - '0xec657f0e97a01b40a1a491677284a2f4380e916e'
  - '28'
  - '0x6e4141f0ad404b4d5e007a19ba4909a4e53dc5dc4de51b1ed792512ed48a4a11'
  - '0x52fd58aba9338e1b1e65297f3b7c71d20dd65c80b987e1a1c45c9663b962475f'
  is: '20000000000000'
  says: with the maker's real signature the order is available to fill
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  at: 5588557
  fn: availableVolume(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '20000000000000'
  - '0x78b039921e84e726eb72e7b1212bb35504c645ca'
  - '1000000000000000000'
  - '5598371'
  - '2128013295'
  - '0xec657f0e97a01b40a1a491677284a2f4380e916e'
  - '27'
  - '0x6e4141f0ad404b4d5e007a19ba4909a4e53dc5dc4de51b1ed792512ed48a4a11'
  - '0x52fd58aba9338e1b1e65297f3b7c71d20dd65c80b987e1a1c45c9663b962475f'
  is: '0'
  says: 'the same order with a wrong v is not available: the recovered address must be the maker'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-onchain
  call: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  at: 5588557
  fn: orders(address,bytes32)(bool)
  args:
  - '0xec657f0e97a01b40a1a491677284a2f4380e916e'
  - '0x564111cc400087fb6e07331baa58fc01f9558abfe5d2a455e9a4c267f08f036d'
  is: 'false'
  says: the order was not placed on chain before it was filled
  for:
  - evidence-1
  - what
- id: filled
  call: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0xec657f0e97a01b40a1a491677284a2f4380e916e'
  - '0x564111cc400087fb6e07331baa58fc01f9558abfe5d2a455e9a4c267f08f036d'
  is: '20000000000000'
  says: the order hash used above is the one that was filled
  for:
  - evidence-1
- id: trade-tx
  tx: '0xe482c45a7ef38aeca0346414fb8b0e7d8d5368bbbc33814132666dd151bd4587'
  to: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  ok: true
  says: the trade on the signed order succeeded
  for:
  - evidence-1
- id: order-sel
  selector: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order(), the direct way to place an order
  for:
  - action
  - evidence-2
  - what
- id: order-store
  bytecode: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  has: 6001600660003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16
  says: order() writes true into the orders mapping (slot 6) under the caller's address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trade-reads-orders
  bytecode: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  has: '50506040518051905090506006600087'
  says: after hashing the order, trade reads the orders mapping (slot 6) under the named maker
  for:
  - what
- id: withdraw-call
  bytecode: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160405160006040518083038185876187965a03f1
  says: withdraw sends ETH to the caller with nearly all remaining gas, without a signature
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  absent: true
  says: no ERC-1271 isValidSignature call in the code
  fn: isValidSignature(bytes32,bytes)
  for:
  - what
- id: no-1271-legacy
  selector: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  absent: true
  says: no legacy isValidSignature call in the code
  fn: isValidSignature(bytes,bytes)
  for:
  - what
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH
  for:
  - whose
- id: bal-user1
  call: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xec657f0e97a01b40a1a491677284a2f4380e916e'
  is: '10100000000000000'
  says: one user has 0.0101 ETH on its books
  for:
  - whose
- id: bal-user2
  call: '0xde1f8629556f07ad575858f2dcc586a6428466a1'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x24fc0a9f73ded4ba9a8b78e9df59c1f71d557e36'
  is: '9900000000000000'
  says: another user has 0.0099 ETH; together all the ETH held
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de1f8629, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta-style exchange: signed orders use ecrecover only, order() and withdraw stay direct;
    PQ-19 INFORMATIONAL, candidate on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: In this EtherDelta-style exchange, trade accepts an order by ecrecover == user or by the on-chain orders mapping, and order() and withdraw stay direct with no ERC-1271. sig-ok and sig-bad show a real signed order. whose users is backed by internal balances equal to the ETH held. PQ-19 INFORMATIONAL, a candidate on bytecode."
  claims: "37f7a43865a1a7b8e3aea07f2bce839b7f9c0b8d7066a010c7b2ce6450c09ef9"
related: []
---

## What happens

This exchange fills an order when the maker's ECDSA signature recovers to the maker, or when the maker placed it on chain by a direct call. A maker whose account takes real code loses signed orders; an EIP-7702 delegation keeps working. On-chain orders and withdrawals stay.

## Evidence

- [A filled order](https://etherscan.io/tx/0xe482c45a7ef38aeca0346414fb8b0e7d8d5368bbbc33814132666dd151bd4587) was accepted on its maker's ECDSA signature alone; it was never placed on chain.
- [The contract's code](https://etherscan.io/address/0xde1f8629556f07ad575858f2dcc586a6428466a1#code) has order(), which records the caller's order, and pays withdrawals to the caller with no signature.

## Reviewer notes

### Mechanism

Unverified code; read from its disassembly. trade (selector 0x0a19b14a) hashes the order with sha256 over this address and the order fields, then accepts it when orders[user][hash] (storage slot 6) is true or when ecrecover of the prefixed hash equals user, and the order has not expired or been overfilled. order (0x0b927666) sets orders[msg.sender][hash] = true with no signature, so a maker can place the same order by a direct call. availableVolume (0x46be96c3) applies the same test as a view: at block 5,588,557 it returns 20,000,000,000,000 for the order of the cited transaction with its real v of 28 and 0 with v of 27, while orders[maker][hash] is false, so the signature alone gated it; orderFills for that hash is 20,000,000,000,000 at the pinned block. withdraw (0x2e1a7d4d) debits the caller's ETH balance and sends it to the caller with a call forwarding all gas but 34,710, reverting on failure. The taker is msg.sender and signs nothing. At the pinned block the contract holds 0.02 ETH, which equals the internal ETH balances of the two makers seen in its trades (0.0101 and 0.0099 ETH).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector is in the code; EXTCODESIZE appears only before token transfers.
- Ruled out: a fixed gas amount for the recovery: every precompile call forwards GAS minus 0x646e, not a constant below 6,100.
- Ruled out: a pause or deprecation guard: the code has no such selector; only the order's own expiry and fill limit gate trade.
- Ruled out: the address only an implementation: it is called directly, holds users' balances and is not a proxy target in the dossier.
- Ruled out: funds locked: withdraw pays the caller its ETH without a signature, by a call that is not a 2,300-gas transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
