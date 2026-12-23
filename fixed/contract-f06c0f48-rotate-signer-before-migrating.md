---
id: contract-f06c0f48-rotate-signer-before-migrating
format: 2
title: MINTShop owner must hand over ownership before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf06c0f48632dfb86921c140fc532da1ed3989e89'
  code: bytecode
  code_url: https://etherscan.io/address/0xf06c0f48632dfb86921c140fc532da1ed3989e89#code
  proxy_of: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  copies: 2
  family: 4b69c6188f589874c75500f4a799997f
  upgradeable: 'yes'
  admin: '0xee0c0a628364bea85f246b01c9a2b41348ee5a1e'
value:
  usd: 2039
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the code hashes with the Ethereum signed-message prefix
  for:
  - evidence-1
  - justification
  - what
- id: ownercmp
  bytecode: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  has: 6033546001600160a01b0316
  says: the code loads the owner from slot 0x33
  for:
  - evidence-1
  - justification
  - what
- id: bid
  says: the signed bid function is in the code
  bytecode: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  has: 632d33f581
  for:
  - what
- id: buy
  says: the signed buy function is in the code
  bytecode: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  has: 637ecc70c1
  for:
  - what
- id: settle
  says: the signed settle function is in the code
  bytecode: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  has: 63b1ad061a
  for:
  - what
- id: rotate
  selector: '0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26'
  fn: transferOwnership(address)
  says: the owner can hand ownership to another key
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xf06c0f48632dfb86921c140fc532da1ed3989e89'
  fn: owner()(address)
  is: '0x997d256d684e423BbE08054CE7780Faf8680BAd2'
  says: the owner, whose signature the shop requires, is set
  for:
  - action
  - evidence-1
  - justification
- id: ownercode
  code: '0x997d256d684e423bbe08054ce7780faf8680bad2'
  is: empty
  says: the owner is an account without code today
  for:
  - evidence-1
  - justification
- id: bidtx
  tx: '0xa23a636ac4dcbd682646dedfa273ca996e32e9c239cb47fd9024e0c22898b687'
  to: '0xf06c0f48632dfb86921c140fc532da1ed3989e89'
  ok: true
  says: a bid with a 65-byte signature succeeded
  for:
  - evidence-2
- id: openbid
  call: '0xf06c0f48632dfb86921c140fc532da1ed3989e89'
  data: '0xf4d5ab45000000000000000000000000958fb0efe14b56a0d0ab3e3f2b443ca7a8a0a474000000000000000000000000000000000000000000000000001ffffffffffffe'
  is: '0x00000000000000000000000010d12c13c549eee0024313bf23a4ed3694e684c6000000000000000000000000000000000000000000000000006a94d74f4300000000000000000000000000000000000000000000000000000000000000000001'
  says: an auction still holds a bidder's 0.03 ETH as its open bid
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f06c0f48, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the linked bid tx carried 0.01 ETH, not the 0.03 ETH held now; the card should say
    the auction (same bidder) still holds 0.03 ETH from a later bid, or link that later tx (the card was edited
    after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified auction shop (a proxy): bids, sales and settlements need an Ethereum signed message
    recovering to the owner in slot 0x33 (no ERC-1271); the owner (no code) can hand ownership to a new key. Re-rated
    LOW -> INFORMATIONAL PQ-17 (migration notice): no owner-only function does a bid, sale or settlement directly
    (0x3e98811d is owner-only and does something else). Not paused; holds 1.13 ETH, 0.03 ETH of it an open bid (users).
    Candidate on bytecode evidence. Reader correction from the refuter: the evidence bullet now says the linked
    bid carried 0.01 ETH and the open 0.03 ETH is the same bidder''s later bid.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has the signed-message prefix, owner load from slot 0x33 and the bid/buy/settle selectors; owner has no code; transferOwnership exists; 0.03 ETH open bid held"
  claims: "155554b9abe4dce9a555c53333142abecbb99e500923f8038b5f45ab55a815f5"
related: []
---

## What happens

This NFT shop takes bids, sales and auction settlements only with a signature from its owner, recovered with ECDSA. If the owner's account takes real code, these calls fail and open bids stay held until ownership moves; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xdd75e4ce077095e2b11b19a1d251aa8bd3f6da26#code) recovers an Ethereum signed message and compares the signer with the owner, an account without code.
- [A bid](https://etherscan.io/tx/0xa23a636ac4dcbd682646dedfa273ca996e32e9c239cb47fd9024e0c22898b687) carried the owner's signature; the same bidder's later 0.03 ETH bid is still held for the open auction.

## Reviewer notes

### Mechanism

The proxy runs unverified code (decompiled with heimdall). Selectors 0x2d33f581 (bid, payable), 0x7ecc70c1 (buy/mint, payable) and 0xb1ad061a (settle) each build a hash, prefix it with the Ethereum signed-message header, require a 65-byte signature with low s and v 27/28 (OpenZeppelin ECDSA), recover it with ecrecover (staticcall to precompile 1) and require recovered != 0 and recovered == owner (slot 0x33). owner() at the block is 0x997d256d684e423bbe08054ce7780faf8680bad2, an account without code (nonce 1175). transferOwnership (0xf2fde38b) and renounceOwnership are owner-only. No owner-only function mints, bids or settles directly, so the owner has no direct path for the same act. The contract holds 1.13 ETH; an outbid bidder is refunded only by a new signed bid, and settlement needs the owner's signature too. Not paused (paused() false). No call in the last 90 days; the last known recovery was at block 18,338,849, recovering the owner. No PUSH20 address constants: the five PUSH20 values are ASCII revert strings (bid time is invalid!, fee rate is invalid! twice, auction is not over!, Pausable: not paused, signature 'v' value). PUSH32 values are event topics, revert strings, the signed-message prefix and the secp256k1 half-order.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for an owner with code: the final selector 0x1626ba7e is absent from the code.
- Ruled out: A direct owner path doing the same act: owner-only functions are pause, unpause, fee setter (0x3e98811d), transferOwnership and renounceOwnership; none bids, buys or settles.
- Ruled out: Retirement: the contract is not paused and its owner is live; it is dormant, not retired.
- Ruled out: The row counts a second address running this code; the dossier lists no copy, so it is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
