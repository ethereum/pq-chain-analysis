---
id: tokenstore-1ce7ae55-signed-shortcut-lost
format: 2
title: Token.Store makers with real code lose signed orders; withdraw stays
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a maker who moves its own account to real code; taking and withdrawing stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  name: TokenStore
  code: verified
  code_url: https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code
  copies: 3
  family: 13af5b8e797258873f7e456a8c10b390
  upgradeable: 'no'
  admin: '0x44a93f553bd529c19386b2ddfa30f458b0bc3b20'
value:
  usd: 1144303
  whose: users
  basis: held
activity:
  txs_90d: 72
impact: liveness
action: Tell makers moving to real code that their signed orders stop filling; they can still take and withdraw.
evidence_level: source
checks:
- id: trade
  source: '0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  file: TokenStore.sol
  line: 219
  has: _v, _r, _s) != _user ||
  says: the order signature must recover to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-caller
  source: '0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  file: TokenStore.sol
  line: 224
  has: _user, msg.sender, _amount);
  says: the taker is the caller and signs nothing
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  file: TokenStore.sol
  lines:
  - 174
  - 177
  has: if (!msg.sender.call.value(_amount)()) {
  says: withdraw pays the caller its ETH balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw-token
  source: '0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  file: TokenStore.sol
  lines:
  - 194
  - 198
  has: if (!Token(_token).transfer(msg.sender, _amount)) {
  says: withdrawToken pays the caller its token balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: not-deprecated
  call: '0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  fn: deprecated()(bool)
  is: 'false'
  says: the exchange is not deprecated at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1ce7ae55, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token.Store: a maker with real code can no longer have signed orders filled, but takes orders
    and withdraws (full gas) by direct call; no ERC-1271. Re-rated MEDIUM to INFORMATIONAL, PQ-19. Refuter agreed
    with no objection.'
related: []
---

## What happens

Token.Store fills an order only when its ECDSA signature recovers to the maker. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working. It still takes orders as caller and withdraws by direct call; nothing is locked.

## Evidence

- [trade](https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code) requires the maker's recovered ECDSA signature; the taker is the caller.
- [withdraw and withdrawToken](https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code) pay the caller its own balance without a signature.

## Reviewer notes

### Mechanism

trade (TokenStore.sol 215-227) recovers the order signature with ecrecover and reverts unless it equals _user, the maker (line 219); the taker is msg.sender and signs nothing (tradeBalances is called with msg.sender, line 224). availableVolume (line 273) applies the same test as a view. cancelOrder (289-297) requires the recovered signer to be msg.sender, but a maker with real code needs no cancel: its orders no longer recover. withdraw (174-181) and withdrawToken (194-201) pay msg.sender from its balance with no signature; ETH goes out by call.value with all gas. deprecated() is false at the block, so deposits are open.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: trade compares ecrecover directly (line 219).
- Ruled out: funds locked: withdraw and withdrawToken need no signature (lines 174-201).
- Ruled out: the address only an implementation: it is called on its own (72 transactions in 90 days per the dossier) and holds balances itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
