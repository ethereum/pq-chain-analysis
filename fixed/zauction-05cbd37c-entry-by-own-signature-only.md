---
id: zauction-05cbd37c-entry-by-own-signature-only
format: 2
title: Auction bidders lose their bid if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a bidder with real code; the seller sends and loses the sale, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  name: ZAuction
  code: verified
  code_url: https://etherscan.io/address/0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell bidders to have their bids accepted before their account takes real code; the seller sends acceptBid.
evidence_level: source
checks:
- id: accept
  source: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  file: ZAuction.sol
  lines:
  - 734
  - 763
  has: function acceptBid(
  says: acceptBid is the sale entry point
  for:
  - evidence-1
  - what
- id: neq
  source: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  file: ZAuction.sol
  line: 748
  has: 'require(bidder != msg.sender, "zAuction: sale to self");'
  says: the bidder must differ from the seller who calls
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: rec
  source: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  file: ZAuction.sol
  lines:
  - 826
  - 832
  has: return hash.recover(signature);
  says: recover delegates to hash.recover
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  file: ZAuction.sol
  line: 128
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls ecrecover directly
  for:
  - evidence-2
- id: cmp
  source: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  file: ZAuction.sol
  line: 761
  has: bidder == recover(toEthSignedMessageHash(data), signature),
  says: the recovered signer must equal the named bidder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0'
  file: ZAuction.sol
  line: 775
  has: SafeERC20.safeTransferFrom(token, bidder, msg.sender, bid - (bid / 10));
  says: acceptBid pulls the bidder's tokens to the seller
  for:
  - evidence-3
  - what
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05cbd37c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZAuction, verified source: bidders sign bids; acceptBid requires the bidder to differ from the caller
    (the seller sends it), recovers the bidder with ecrecover and requires it to equal the named bidder, then pulls
    the bidder''s tokens with safeTransferFrom. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: the seller
    sends acceptBid and the bidder is refused as sender, so a bidder whose account takes real code cannot vouch
    and loses the sale; its tokens stay in its wallet. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptBid requires bidder != msg.sender and requires ecrecover to equal the named bidder; the seller sends; checks pass."
  claims: "c0e89017b52c8cc6ccd3e8d8bb81587c0894f76191cb6692e95f8b9cc1dadfee"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends the call and loses the sale when the bidder's signature fails, so it calls the bidder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The seller sends the call and loses the sale if the bidder's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "2a377faab8f9cf0e72643d217be80b5f695a6840a0fd65424abc62dae8d315c7"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: neq and pull show the seller sends acceptBid and loses the sale when the bidder's signature fails, so it calls that wallet first: covered"
  claims: "2a377faab8f9cf0e72643d217be80b5f695a6840a0fd65424abc62dae8d315c7"
related: []
---

## What happens

Bidders sign bids that a seller accepts through acceptBid; ecrecover must return the bidder, who cannot be the caller. The seller sends the call and loses the sale if that signature fails, so it can call the bidder's wallet first, which vouches.

## Evidence

- [acceptBid](https://etherscan.io/address/0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0#code) requires bidder != msg.sender and bidder == recover(toEthSignedMessageHash(data), signature).
- [recover](https://etherscan.io/address/0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0#code) calls hash.recover, which reaches ecrecover.
- [acceptBid](https://etherscan.io/address/0x05cbd37ca528b7ea50800aa80ddd0f9f30c952f0#code) pulls the bidder's tokens with safeTransferFrom; the seller sends it.

## Reviewer notes

### Mechanism

acceptBid requires startblock <= block.number < expireblock, minbid <= bid, and bidder != msg.sender. It builds the bid data hash, requires bidder == recover(toEthSignedMessageHash(data), signature), the bid not consumed and bid > cancelprice, then transfers bid minus a tenth from bidder to msg.sender and a tenth from bidder to registrar.minterOf(tokenid), and transfers the NFT from msg.sender to bidder. recover calls hash.recover, which calls ecrecover. The seller sends the call and loses the sale when the bidder's signature fails, so it can call the bidder's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the bidder: acceptBid requires bidder != msg.sender, so the seller sends it.
- Ruled out: Bidder tokens stay in its wallet under allowance and move only when acceptBid passes.
- Ruled out: State at the block: an auction inside its window with an unconsumed bid is open to the seller.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
