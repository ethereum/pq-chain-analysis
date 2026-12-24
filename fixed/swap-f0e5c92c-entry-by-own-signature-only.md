---
id: swap-f0e5c92c-entry-by-own-signature-only
format: 2
title: Ribbon's Swap refuses bids from bidders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the seller earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  name: Swap
  project: ribbon-finance
  code: verified
  code_url: https://etherscan.io/address/0xf0e5c92cedd66c7985c354c35e2bc37e685b99da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x422f7bb366608723c8fe61ac6d923023dccbc3d7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell bidders to bid from an account without real code; an EIP-7702 delegation keeps working here.
evidence_level: source
checks:
- id: team
  source: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  file: contracts/utils/Swap.sol
  line: 41
  has: bytes32 public constant DOMAIN_NAME = keccak256("RIBBON SWAP");
  says: the contract signs bids under the domain name RIBBON SWAP
  for:
  - project
  - what
- id: recover
  source: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  file: contracts/utils/Swap.sol
  line: 465
  has: ecrecover(
  says: _getSignatory recovers a bid's signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  file: contracts/utils/Swap.sol
  lines:
  - 374
  - 376
  has: require(signatory == bid.signerWallet, "SIGNATURE_MISMATCHED");
  says: _swap requires the recovered signer to be the bidder named in the bid
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  file: contracts/utils/Swap.sol
  lines:
  - 417
  - 421
  has: bid.signerWallet,
  says: a settled bid pulls the bidding token from the bidder's own wallet to the seller, so the contract keeps
    no bidder funds
  for:
  - justification
- id: seller-settles
  source: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  file: contracts/utils/Swap.sol
  line: 167
  has: seller == msg.sender,
  says: only the offer's seller can send settleOffer
  for:
  - evidence-2
  - what
  - justification

- id: no1271
  bytecode: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: counter
  call: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  fn: offersCounter()(uint256)
  args: []
  is: '16'
  says: sixteen offers have been opened
  for:
  - what
- id: offer16
  call: '0xf0e5c92cedd66c7985c354c35e2bc37e685b99da'
  data: '0xa13f1c620000000000000000000000000000000000000000000000000000000000000010'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000973ab67f7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060df37a'
  says: 'swapOffers(16) has a zero seller and zero available size: the latest offer is settled in full'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0e5c92c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: third-party does not hold. The signer (bidder) loses, and the seller who sends settleOffer
    loses the sale too, so it can call the bidder''s wallet first; PQ-21 covers orders by vouch, so the card belongs
    in fixed/; what-2: ''the bidder cannot vouch in it'' is false. The vouch holds for the whole transaction whoever
    sends it, so it should say the bidder''s wallet vouches when the seller''s settlement calls it first; what-3
    (minor): offers 3 and 6, by the owner, are still open, so ''the latest  (the card was edited after this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ribbon Swap: settleOffer, sent only by the offer''s seller, fills an offer only with bids whose EIP-712
    ECDSA signature (chain id, nonce) recovers to the bidder named; no ERC-1271 path. PQ-21, INFORMATIONAL, liveness.
    Corrected by the reader: unfixed changed from third-party to no-vouch under the lead''s 2026-12-21 15:00 interim
    on #209 (the bidder loses and the seller sends the checking call, named by the seller-settles check). Corrected
    after the refuter: what-2 now says the bidder is filled only if the seller''s call runs its wallet first, and
    what-3 says only offer 16 is settled in full (offers 3 and 6 stay open). The refuter''s view that the card belongs
    in fixed/ is answered by the ruling.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleOffer is seller-only and each bid must recover to the named bidder; no 1271; offer 16 settled; checks ok: PQ-21 no-vouch per interim"
  claims: "078919279f513436ebf2e2c00ad51c3eca3b0a419e9c07287bd7279f1d8936b9"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the seller earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "46cd1d27e09dca5420ee0f37314dd703c3549ddc2c5f071dc3b4cd0c0d88c7db"

related: []
---

## What happens

Ribbon's Swap fills an offer with ECDSA-signed bids; each signer must be the bidder the bid names. The seller sends the settlement and receives the bidder's payment, so it can call the bidder's wallet first. Sixteen offers were opened, and offer 16 is settled in full.

## Evidence

- [_swap](https://etherscan.io/address/0xf0e5c92cedd66c7985c354c35e2bc37e685b99da#code) requires the address recovered from a bid to be the bidder it names, and asks no ERC-1271.
- [settleOffer](https://etherscan.io/address/0xf0e5c92cedd66c7985c354c35e2bc37e685b99da#code) can be sent only by the offer's seller.

## Reviewer notes

### Mechanism

createOffer (open to anyone) records msg.sender as an offer's seller. settleOffer requires msg.sender to be that seller and runs _swap for each bid. _swap recovers the bid's EIP-712 digest with the ecrecover builtin (_getSignatory), requires a non-zero result equal to bid.signerWallet, marks the bidder's nonce used, then moves the seller's oToken to the bidder and pulls the bidder's bidding token (less any referral fee) to the seller with transferFrom. There is no ERC-1271 path and no function by which a bidder places or fills a bid by a direct call. One failing bid reverts the whole settlement, so the seller has to drop it. The seller sends the call and its side earns the bidder's payment (the seller sends settleOffer and receives the bidder's tokens (checks seller-settles, pull)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The bidder's tokens stay in its own wallet, so nothing is locked. At the block offersCounter is 16 and offer 16 has a zero seller and zero available size (settled in full). The contract is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for bidders with code: the runtime code has no isValidSignature selector (1626ba7e) and _swap compares only the recovered address.
- Ruled out: a signature checked again after others relied on it: the bid is checked in the same call that uses it, and the bidder can already cancel it with cancelNonce without migrating.
- Ruled out: a fixed gas amount: _getSignatory uses the Solidity ecrecover builtin, which sets no constant gas below the new price.
- Ruled out: an owner path that fills bids: the owner can only set referral fees (setFee); it cannot settle or move tokens.
- Ruled out: a closed path: createOffer has no access check, so anyone can open a new offer.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
