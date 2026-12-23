---
id: exchange-0016d347-entry-by-own-signature-only
format: 2
title: DMEX exchange users cannot trade once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; orders need that user's own ECDSA signature.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 3223
  basis: held
activity: {}
impact: liveness
action: Tell users that trades and order cancels need their ECDSA signature, so cancel open orders before moving
  to real code.
evidence_level: source
checks:
- id: onlyadmin
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 93
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: admin-only functions take the owner or an admin as caller
  for:
  - what
- id: tradeadmin
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 547
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: trade is admin-only
  for:
  - what
- id: makersig
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 592
  has: '!= t.maker)'
  says: trade requires the maker's ECDSA signature over its order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: takersig
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 599
  has: '!= t.taker)'
  says: trade requires the taker's ECDSA signature over its order
  for:
  - evidence-1
  - justification
  - what
- id: cancelsig
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  lines:
  - 824
  - 834
  has: == cancelAddresses[3]);
  says: cancelOrder is admin-only and requires the order user's ECDSA signatures
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 921
  says: the owner is an account that has sent transactions
  for:
  - what
- id: notdestroyed
  call: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  fn: destroyed()(bool)
  is: 'false'
  says: the contract is not marked destroyed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0016d347-entr, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: trade (line 542, onlyAdmin: owner or an admin, line 93) hashes each order with its user and returns
    0 unless ecrecover of the signed maker hash equals the maker (line 592) and of the taker hash equals the taker
    (line 599). batchOrderTrade (line 775, onlyAdmin) calls trade. cancelOrder (line 793, onlyAdmin) requires ecrecover
    of the order hash and of the cancel hash to equal the order user (lines 830, 834). No public function places,
    fills or cancels an order on the user''s own call. owner() is an EOA with nonce 921; destroyed() is false. INFORMATIONAL
    PQ-21 (was LOW), as the author found and the refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes and the source shows trade and cancelOrder are onlyAdmin and compare ecrecover with the maker, taker and order user, with no direct call to place or cancel an order. That fits PQ-21 (placing an order) as an INFORMATIONAL migration notice, and the action follows from it."
  claims: "81aebfc0761b6b29e5248c2f9e8668100bb14c7f430c176eee96774ab9c82704"
related: []
---

## What happens

Trade and cancelOrder, run by an admin, need the users' own ECDSA signatures; no function lets a user place or cancel an order directly. A user whose account takes real code can no longer trade or cancel; an EIP-7702 delegation keeps working. Its owner is a live account; it is not marked destroyed.

## Evidence

- [trade](https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code) requires the maker's and taker's ECDSA signatures; cancelOrder requires the order owner's.

## Reviewer notes

### Mechanism

trade (line 542, onlyAdmin: owner or an admin, line 93) hashes each order with its user and returns 0 unless ecrecover of the signed maker hash equals the maker (line 592) and of the taker hash equals the taker (line 599). batchOrderTrade (line 775, onlyAdmin) calls trade. cancelOrder (line 793, onlyAdmin) requires ecrecover of the order hash and of the cancel hash to equal the order user (lines 830, 834). No public function places, fills or cancels an order on the user's own call. owner() is an EOA with nonce 921; destroyed() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no path asks the signer's code; every recovery compares with the named user.
- Ruled out: Fixed gas: the recoveries use the Solidity ecrecover builtin with all gas.
- Ruled out: Duplicate: the signed withdrawal (adminWithdraw) and its direct withdraw are the separate card exchange-0016d347-signed-shortcut-lost; this card covers order entry and cancels only.
- Ruled out: Closed for good: destroyed() is false and the owner is a live EOA, so the admin can still run trades.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
