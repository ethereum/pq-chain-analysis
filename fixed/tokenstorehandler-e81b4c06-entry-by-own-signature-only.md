---
id: tokenstorehandler-e81b4c06-entry-by-own-signature-only
format: 2
title: Totle stops filling TokenStore orders of makers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the Totle user loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  name: TokenStoreHandler
  project: totle
  code: verified
  code_url: https://etherscan.io/address/0xe81b4c063f106be42b854d605f5d6738e161e44d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x583d03451406d179182efc742a1d811a9e34c36b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers that orders signed from an account with real code no longer fill through this handler; an EIP-7702
  delegation still does.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  file: TokenStoreHandler.sol
  line: 825
  has: data.v, data.r, data.s) != data.user || block.number > data.expires
  says: the order counts only if ecrecover of its hash returns the maker named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyself
  source: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  file: TokenStoreHandler.sol
  lines:
  - 495
  - 496
  has: require(msg.sender == address(this));
  says: the order checks run only when the handler calls itself
  for:
  - what
- id: onlytotle
  source: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  file: TokenStoreHandler.sol
  lines:
  - 378
  - 379
  has: require(msg.sender == totlePrimary);
  says: the handler's entry functions accept only the totlePrimary contract as caller
  for:
  - evidence-2
  - justification
  - what
- id: primary
  call: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  fn: totlePrimary()(address)
  is: '0x99eca38b58ceeaf0fed5351df21d5b4c55995314'
  says: the only caller allowed is Totle's primary contract 0x99ec...5314
  for:
  - evidence-2
  - justification
  - what
- id: whitelist
  call: '0x99eca38b58ceeaf0fed5351df21d5b4c55995314'
  fn: handlerWhitelistMap(address)(bool)
  args:
  - '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  is: true
  says: Totle's primary contract still lists this handler
  for:
  - evidence-2
  - what
  - justification

- id: unpaused
  call: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  fn: paused()(bool)
  is: false
  says: the handler is not paused at the block
  for:
  - evidence-2
- id: totle
  source: '0xe81b4c063f106be42b854d605f5d6738e161e44d'
  file: TokenStoreHandler.sol
  line: 374
  has: contract TotleControl is Ownable {
  says: 'the verified source is Totle''s: its access control is TotleControl'
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e81b4c06, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Totle TokenStoreHandler: fills a TokenStore order only when ECDSA recovers the named maker (line
    825; no ERC-1271), and only TotlePrimary 0x99ec...5314 may call it; the handler is whitelisted and not paused.
    PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209):
    the maker loses and a taker sends the checking call through TotlePrimary. TokenStore''s own trade checks the
    same signature; that is TokenStore''s card, not this one. Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Totle TokenStoreHandler: fills a TokenStore order only when ECDSA recovers the named maker (line 825; no ERC-1271), and only TotlePrimary 0x99ec...5314 may call it; the handler is whitelisted and not paused. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the maker loses and a taker sends the checking call through TotlePrimary. TokenStore's own trade checks the same signature; that is TokenStore's card, not this one. Refuter agrees; no corrections."
  claims: "4facf7ff99f1447f76601ca2ac2b8e31bc23a52afbc211c7728b375cd708ab3d"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the Totle user sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the Totle user loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "c785cf582604e359b2ef5dbe44f9a53906726dba60e40605363f2c7c904d16d0"

related: []
---

## What happens

Totle's TokenStore handler fills a maker's signed order only if ECDSA recovers the maker named in it. The Totle user who sends the call loses the buy or sell if the maker's signature fails, so it can call the maker's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [staticExchangeChecks](https://etherscan.io/address/0xe81b4c063f106be42b854d605f5d6738e161e44d#code) returns false unless ecrecover of the order hash equals the maker, data.user.
- [onlyTotle](https://etherscan.io/address/0xe81b4c063f106be42b854d605f5d6738e161e44d#code) admits only totlePrimary 0x99ec…5314, which lists this handler; the handler is not paused.

## Reviewer notes

### Mechanism

TotlePrimary (0x99eca38b58ceeaf0fed5351df21d5b4c55995314, set in totlePrimary) calls staticExchangeChecks(bytes) on this handler (onlyTotle, lines 378-379); the handler forwards the payload to itself, and TokenStoreHandler.staticExchangeChecks(OrderData) (onlySelf, lines 495-496) computes sha256(exchange, takerToken, takerAmount, makerToken, makerAmount, expires, nonce), recovers the eth_sign-prefixed hash with ecrecover and returns false unless the result equals data.user, the maker (line 825). performBuyOrder and performSellOrder then call exchange.trade with the same signature. The Totle user sends the call and loses by it (the buy or sell fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Owner 0x583d...c36b (an account without code) can pause the handler or change totlePrimary.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for makers with code: staticExchangeChecks has none (lines 823-828).
- Ruled out: a closed path: the handler is not paused at the block and TotlePrimary's handlerWhitelistMap returns true for it.
- Ruled out: a maker relaying the call itself as a non-party: only TotlePrimary may call, and a maker sending through it would be the taker of its own order.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
