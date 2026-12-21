---
id: scentdexv6-9962584c-entry-by-own-signature-only
format: 2
title: ScentDex makers whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; that maker then cannot have orders filled
  here.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9962584c755f943f2c29df190da97008db216d16'
  name: ScentDexV6
  project: universal-scent-technology
  code: verified
  code_url: https://etherscan.io/address/0x9962584c755f943f2c29df190da97008db216d16#code
  copies: 1
  admin: '0xbd0b9e3ad05431183cdd3c317eebddcd4e7ad0c7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 119
impact: liveness
action: Tell makers that an account moved to real code can no longer sign orders here; an EIP-7702 delegation still
  works.
evidence_level: source
checks:
- id: recover
  source: '0x9962584c755f943f2c29df190da97008db216d16'
  file: project/contracts/ScentDexV6.sol
  lines:
  - 1273
  - 1274
  has: return recovered != address(0) && recovered == order.maker;
  says: the order's signature is recovered with ECDSA and must equal the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eoa-only
  source: '0x9962584c755f943f2c29df190da97008db216d16'
  file: project/contracts/ScentDexV6.sol
  line: 9
  has: EIP-1271 disabled
  says: 'the design disables ERC-1271: makers must be EOA signers'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0x9962584c755f943f2c29df190da97008db216d16'
  file: project/contracts/ScentDexV6.sol
  line: 1126
  has: if (!_verifySignature(order, signature, orderHash)) revert InvalidSignature();
  says: a fill reverts unless the maker's signature checks out
  for:
  - what
- id: maker-pays
  source: '0x9962584c755f943f2c29df190da97008db216d16'
  file: project/contracts/ScentDexV6.sol
  line: 1184
  has: permit2.transferFrom(order.maker, msg.sender, _toUint160(fillMakerAmount), order.makerToken);
  says: a fill moves the maker's own tokens to the taker
  for:
  - what
  - whose
- id: not-paused
  call: '0x9962584c755f943f2c29df190da97008db216d16'
  fn: paused()(bool)
  args: []
  is: false
  says: fills are not paused at the block
  for:
  - what
- id: not-killed
  call: '0x9962584c755f943f2c29df190da97008db216d16'
  fn: allOrdersCancelled()(bool)
  args: []
  is: false
  says: the one-way shutdown has not been used
  for:
  - what
- id: fill-tx
  tx: '0x2674b0c61307ebced56975a40be8bc769693c6a00c86104fabbb7a8d5fcb3b60'
  to: '0x9962584c755f943f2c29df190da97008db216d16'
  ok: true
  says: a real fillOrder with a signed maker order succeeded
  for:
  - evidence-2
- id: team
  source: '0x9962584c755f943f2c29df190da97008db216d16'
  file: project/contracts/ScentDexV6.sol
  line: 7
  has: 'Author: Universal Scent Technology'
  says: the verified source names its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9962584c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. ScentDexV6 0x9962584c fills a maker''s order only when the maker''s
    ECDSA signature recovers to the maker (lines 1126, 1273-1274), with no ERC-1271 path and no direct way to place
    an order: a maker whose account takes real code can no longer trade as maker, PQ-21, INFORMATIONAL; nothing
    locks because cancelOrder is a direct call. Trading is live at the block: fills not paused, the one-way shutdown
    unused, the cited pair enabled. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (ScentDexV6.sol:1273-1274) requires ECDSA recovery to equal the maker, no ERC-1271 path; node shows not paused, not cancelled-all, WETH/SDT pair enabled"
  claims: "0a9b1bb6d0ae5968656f40d1652db97409f7539c3abe04407cf907b2c2dd5d68"
related: []
---

## What happens

ScentDex fills a maker's limit order only if the maker's ECDSA signature recovers to the maker, and then moves the maker's tokens. A maker whose account takes real code can no longer trade as maker. At the block, fills are not paused and the owner's one-way shutdown is unused.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x9962584c755f943f2c29df190da97008db216d16#code) recovers the order's signer with ECDSA and requires it to equal the maker; there is no ERC-1271 path.
- [A real fill](https://etherscan.io/tx/0x2674b0c61307ebced56975a40be8bc769693c6a00c86104fabbb7a8d5fcb3b60) of a maker's ECDSA-signed order succeeded on 2026-11-08.

## Reviewer notes

### Mechanism

fillOrder and fillOrders (whenNotPaused) call _fillOrder, which reverts if allOrdersCancelled, checks expiry, nonce, allowed tokens, an enabled pair and the blacklist, then calls _verifySignature (line 1126). That function (lines 1273-1274) runs OpenZeppelin ECDSA.recover over the EIP-712 order digest and requires the result to equal order.maker; the header (line 9) says EIP-1271 is disabled, EOA signers only. On success the maker's tokens move to the taker through Permit2 transferFrom (lines 1184, 1201). No function places or fills a maker order without that signature. Under EIP-8151 a maker whose account has real code recovers to nothing, so its orders cannot be filled; it can still cancel by a direct call (cancelOrder, line 665). The contract escrows nothing: makers' tokens stay in their wallets until a fill.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for makers with code: _verifySignature has none (lines 1273-1274), and the header says EOA signers only (line 9).
- Ruled out: a direct path: no function places or fills an order for a maker without its signature; cancelOrder (line 665) is direct, so nothing is locked.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, nobody relied on it before; OpenZeppelin ECDSA calls ecrecover with all gas, no fixed amount. The dossier's replay of 0x2674b0c6 succeeds under EIP-8151 alone and fails only with code at the maker; it is not in the published replay record, so it is not cited.
- Ruled out: a closed path: at the block the contract is not paused and allOrdersCancelled is false; the WETH/SDT pair of the 2026-11-08 fill is enabled (read directly, not cited). The owner, an account without code, can pause it or shut it down for good with forceAllCancel.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
