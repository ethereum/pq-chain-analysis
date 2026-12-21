---
id: erc721market-64e05692-entry-by-own-signature-only
format: 2
title: Erc721Market refuses orders from accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader's account takes real code; it can still fill others' orders, and the market
  escrows nothing.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  name: Erc721Market
  code: verified
  code_url: https://etherscan.io/address/0x64e05692acc2f1f1821777dbce45c04869a92453#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell traders to get pending orders filled before their accounts take real code, or to keep an EOA or an
  EIP-7702 delegation.
evidence_level: source
checks:
- id: recover
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: contracts/SigLib.sol
  lines:
  - 19
  - 23
  has: return recovered == signer;
  says: the signature is recovered with ECDSA and compared with the signer named by the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oz-revert
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 143
  has: if (signer == address(0)) {
  says: an empty recovery is an error, so ECDSA.recover reverts
  for:
  - action
  - what
- id: seller-sig
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: contracts/Erc721Market.sol
  line: 70
  has: 'signer: signedSale.sale.erc721SellerAddress,'
  says: processSale requires the signature of the seller named in the listing
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer-sig
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: contracts/Erc721Market.sol
  line: 109
  has: 'signer: signedOffer.offer.erc721BuyerAddress,'
  says: processOffer requires the signature of the buyer named in the offer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sale-caller
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: contracts/Erc721Market.sol
  line: 88
  has: 'erc721BuyerAddress: msg.sender,'
  says: the buyer of a listing is the caller, who signs nothing
  for:
  - evidence-2
  - justification
  - what
- id: offer-caller
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: contracts/Erc721Market.sol
  lines:
  - 115
  - 118
  has: msg.sender == signedOffer.offer.erc721SellerAddress
  says: the seller who accepts an offer is the caller, who signs nothing
  for:
  - evidence-2
  - justification
  - what
- id: swap
  source: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  file: contracts/Erc721Market.sol
  lines:
  - 230
  - 244
  has: erc721SellerAddress,
  says: the swap pulls the price from the buyer's account and the NFT from the seller's account with transferFrom
  for:
  - justification
  - what
- id: no-1271
  selector: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function and asks no signer contract
  for:
  - evidence-1
  - what
- id: paused
  call: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  fn: paused()(bool)
  is: false
  says: the market is not paused at the block
  for:
  - evidence-3
  - what
- id: pauser
  call: '0x64e05692acc2f1f1821777dbce45c04869a92453'
  fn: pauser()(address)
  is: '0x84a4cfbe296ec4cc1ee03f1a2f2a929cce7d4892'
  says: the pauser at the block
  for:
  - evidence-3
- id: pauser-code
  code: '0x84a4cfbe296ec4cc1ee03f1a2f2a929cce7d4892'
  is: empty
  says: the pauser is an account without code
  for:
  - evidence-3
- id: pauser-nonce
  nonce: '0x84a4cfbe296ec4cc1ee03f1a2f2a929cce7d4892'
  min: 27
  says: the pauser has sent transactions
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64e05692, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Erc721Market accepts a listing only with the seller''s ECDSA signature and an offer only with the
    buyer''s; no ERC-1271. A signer with real code can no longer place an order, but can still buy or accept directly;
    not paused. PQ-21, INFORMATIONAL, liveness. Refuter agreed; the card check''s objection (an unchecked ''no ETH''
    clause) was corrected by dropping it. Re-settled by the lead''s ruling of 2026-12-21 (#4194): a signer that
    cannot send the checking call itself is not covered, so the card says unfixed: no-vouch with a check of who
    sends. The counterparty sends the fill (checks sale-caller, offer-caller).'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: processSale takes msg.sender as buyer (line 88) and processOffer requires msg.sender == seller (115-118), so the maker never sends its check; paused() false, swap escrows nothing"
  claims: "1d3e975666c6004c850609c383333fca77a2fc12244a33476ce5da2bc107077a"
related: []
---

## What happens

Sellers list NFTs and buyers make offers by signing; the contract recovers the signer with ECDSA only and swaps from that account. An account with real code cannot place an order: the counterparty sends the fill, so its wallet cannot vouch. It can still buy or accept directly; not paused.

## Evidence

- [processSale and processOffer](https://etherscan.io/address/0x64e05692acc2f1f1821777dbce45c04869a92453#code) compare the ECDSA signer with the seller or buyer named in the order; there is no ERC-1271 path.
- [processOffer](https://etherscan.io/address/0x64e05692acc2f1f1821777dbce45c04869a92453#code) takes the seller as its caller, and processSale takes the buyer as its caller, with no signature from them.
- paused() is false; the [pauser](https://etherscan.io/address/0x84a4cfbe296ec4cc1ee03f1a2f2a929cce7d4892) is an account without code that has sent transactions.

## Reviewer notes

### Mechanism

processSale (lines 56-93) checks endAt, hashes the sale with EIP-712 and requires SigLib.isValidSignature with signer = sale.erc721SellerAddress; SigLib (lines 19-23) recovers with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns nothing, and compares with the named signer. It then checks and increments the seller's token nonce and swaps: the ERC-20 fee and price are pulled from msg.sender (the buyer) and the NFT from the seller (lines 214-245). processOffer (lines 95-143) does the same with signer = offer.erc721BuyerAddress and requires msg.sender == erc721SellerAddress (115-118). So placing a listing needs the seller's ECDSA signature and placing an offer the buyer's; no function places an order by a direct call. Taking an order needs no signature from the taker. incrementTokenNonce and incrementOfferNonce (145-173) let the caller cancel by a direct call. Both swap functions are whenNotPaused; the pauser can pause and unpause and pass the role, and the fee collector can pass its role; nothing else is configurable and nothing is escrowed. Under EIP-8151 a signer whose account has real code recovers nothing, so its orders, including ones signed before it migrated, stop filling; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) is not in the runtime code, and SigLib only recovers with ECDSA (lines 19-23).
- Ruled out: a direct call that places an order: only processSale and processOffer swap, and each needs the maker's signature (lines 66-74, 105-113); the taker side is a direct call (line 88, lines 115-118).
- Ruled out: a signature another party already acted on: a maker can cancel its order alone with incrementTokenNonce or incrementOfferNonce (lines 145-173), so migrating adds nothing.
- Ruled out: a failure with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount and no replay in the dossier.
- Ruled out: covered by the amended text: the counterparty sends processSale or processOffer (the buyer is msg.sender, and only the seller accepts an offer), so the order's signer cannot send the checking call; by the lead's ruling of 2026-12-21 (#4194): a signer that cannot send the checking call itself is not covered.
- Ruled out: dormant or closed: paused() is false; the pauser 0x84a4...4892 has no code and has sent 27 transactions, so it can pause but the path is open at the block.
- Ruled out: funds locked: swap moves the NFT and tokens directly between the two accounts with transferFrom (lines 214-245), so the contract keeps no deposits.
- Ruled out: use: the dossier has no use leads and logs were not read; whether any order was ever filled here is not established.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
