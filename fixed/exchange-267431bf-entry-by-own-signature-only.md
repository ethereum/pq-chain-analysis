---
id: exchange-267431bf-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer get orders filled
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x267431bf3d45b80c34869d45a679a4a59eaf2392#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6efd5665ab4b345a7ebe63c679b651f375dddb7e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers to trade before moving their accounts to real code; their orders need their ECDSA signature.
evidence_level: source
checks:
- id: sig
  source: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  file: Exchange.sol
  lines:
  - 400
  - 406
  has: require(isValidSignature(
  says: fillOrder requires the order signature to be valid for order.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  file: Exchange.sol
  lines:
  - 785
  - 790
  has: return signer == ecrecover(
  says: isValidSignature compares the maker with the ECDSA-recovered address only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maps
  source: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  file: Exchange.sol
  lines:
  - 301
  - 302
  has: mapping (bytes32 => uint) public cancelled;
  says: the only order state is the filled and cancelled amounts; no order is stored on chain
  for:
  - what
- id: taker
  source: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  file: Exchange.sol
  line: 396
  has: require(order.taker == address(0) || order.taker == msg.sender);
  says: 'the caller of fillOrder is the taker: the one the order names, or anyone for an open order'
  for:
  - evidence-2
  - what
  - justification

- id: wl
  source: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  file: Exchange.sol
  line: 346
  has: require(whitelist.isWhitelisted(msg.sender));
  says: only a whitelisted caller can send a fill
  for:
  - evidence-2
  - what
  - justification

- id: maker-pays
  source: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  file: Exchange.sol
  lines:
  - 435
  - 440
  has: order.maker,
  says: a fill moves the maker's own tokens from its wallet to the taker
  for:
  - whose
  - justification

- id: proxy
  call: '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  fn: TOKEN_TRANSFER_PROXY_CONTRACT()(address)
  is: '0xb714f66892dddf4a5567c279841dcd149e1798f1'
  says: the exchange moves tokens through this proxy
  for:
  - evidence-3
- id: auth
  call: '0xb714f66892dddf4a5567c279841dcd149e1798f1'
  fn: authorized(address)(bool)
  args:
  - '0x267431bf3d45b80c34869d45a679a4a59eaf2392'
  is: false
  says: the proxy does not authorize this exchange, so fills revert at the transfer
  for:
  - evidence-3
  - what
- id: auth-list
  call: '0xb714f66892dddf4a5567c279841dcd149e1798f1'
  fn: authorities(uint256)(address)
  args:
  - 0
  reverts: true
  says: the proxy's list of authorized addresses is empty
  for:
  - evidence-3
  - what
- id: proxy-owner
  call: '0xb714f66892dddf4a5567c279841dcd149e1798f1'
  fn: owner()(address)
  is: '0x6efd5665ab4b345a7ebe63c679b651f375dddb7e'
  says: the proxy's owner
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x6efd5665ab4b345a7ebe63c679b651f375dddb7e'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-live
  nonce: '0x6efd5665ab4b345a7ebe63c679b651f375dddb7e'
  min: 46496
  says: the owner has sent transactions, so its key is presumed live
  for:
  - what
- id: add-auth
  selector: '0xb714f66892dddf4a5567c279841dcd149e1798f1'
  fn: addAuthorizedAddress(address)
  says: the proxy's code has the function that authorizes an exchange
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-267431bf, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Exchange: fillOrder accepts a maker''s order only when the recovered address equals the maker (plain
    ecrecover, no ERC-1271), and a whitelisted taker sends each fill; fills are dormant at the block (the token
    transfer proxy authorizes nobody) but its live owner (no code, 46,496 transactions) can authorize the exchange
    again. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC
    on #209). The whitelist''s own owner signature (whitelistMe, at 0xaafe...cebd) is a separate contract, not on
    this card. Refuter agrees; no corrections.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Exchange: fillOrder accepts a maker's order only when the recovered address equals the maker (plain ecrecover, no ERC-1271), and a whitelisted taker sends each fill; fills are dormant at the block (the token transfer proxy authorizes nobody) but its live owner (no code, 46,496 transactions) can authorize the exchange again. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). The whitelist's own owner signature (whitelistMe, at 0xaafe...cebd) is a separate contract, not on this card. Refuter agrees; no corrections."
  claims: "0630a5b12a81a734355a5923309b42ec1514e7020320773833fa7c230d4af0b0"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "fb77f13aadea6a151f352399d6908160ba2130db1e75a5cd91d35bb26ce243fd"

related: []
---

## What happens

A fill needs the maker's ECDSA signature on the order; no direct call places one. The taker sends the fill and loses it if the maker's signature fails, so it can call the maker's wallet first. Fills are dormant: the token proxy authorizes nobody; its owner can add one.

## Evidence

- [fillOrder](https://etherscan.io/address/0x267431bf3d45b80c34869d45a679a4a59eaf2392#code) requires isValidSignature, which compares the ECDSA-recovered address with the order's maker.
- [fillOrder](https://etherscan.io/address/0x267431bf3d45b80c34869d45a679a4a59eaf2392#code) is sent by a whitelisted taker, the one the order names or any for an open order.
- The [token proxy](https://etherscan.io/address/0xb714f66892dddf4a5567c279841dcd149e1798f1#readContract) this exchange uses authorizes no address at the block; its owner can authorize one.

## Reviewer notes

### Mechanism

fillOrder (lines 370-484) is open to a whitelisted caller (onlyWhitelisted, line 346) that the order names as taker or anyone for an open order (line 396). It requires isValidSignature(order.maker, orderHash, v, r, s) (lines 400-406), which compares order.maker with ecrecover of the prefixed hash (lines 785-790); no ERC-1271 path exists. On success it moves the maker's tokens from the maker's wallet to the taker through the TokenTransferProxy (lines 435-447). The contract stores only filled and cancelled amounts (lines 301-302): no function places an order on chain, so without the vouch a maker whose account has real code cannot have any order filled. cancelOrder (line 513) checks msg.sender == maker and stays open by a direct call. The taker sends the call and loses by it (the fill fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. At the block the TokenTransferProxy (0xb714...98f1) authorizes no address, this exchange included, so every fill reverts at the transfer; its owner 0x6efd...db7e, an account with no code and 46,496 transactions, can authorize it again with addAuthorizedAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for makers with code: isValidSignature (lines 785-790) is a plain comparison with ecrecover.
- Ruled out: a direct order placement: the only order state is the filled and cancelled maps (lines 301-302); cancelOrder works by direct call (line 513).
- Ruled out: path closed for good: the token proxy's owner is a live account with no code and can authorize this exchange again (addAuthorizedAddress is in the proxy's code).
- Ruled out: whitelistMe (lines 267-273) belongs to the Whitelist contract at 0xaafe...cebd, a separate address; it compares the recovered address with that contract's owner, and the owner can also whitelist users directly (whitelistUser, line 263). It is not this address's code path.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
