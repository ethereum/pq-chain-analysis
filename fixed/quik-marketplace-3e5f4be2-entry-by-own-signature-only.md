---
id: quik-marketplace-3e5f4be2-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code lose Quik fixed-price sales
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  name: Quik_Marketplace
  code: verified
  code_url: https://etherscan.io/address/0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x30378b04659f3bde6e23a8ba2e68b21d72014b8d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to list by auction, which takes no signature, once their accounts have real code.
evidence_level: source
checks:
- id: recover
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 2056
  has: return ecrecover(message, v, r, s);
  says: the sell order's signature is recovered with plain ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1921
  has: ') == seller, "Marketplace: Signer not seller or wrong data");'
  says: buyNFTDomain requires the recovered address to equal the seller argument
  for:
  - evidence-1
  - justification
  - what
- id: pay-eth
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1955
  has: withdrawETH(seller, sellingPrice.sub(sellerFee).sub(royaltyFee));
  says: an ETH sale pays the seller the price less fee and royalty
  for:
  - evidence-1
  - justification
  - what
- id: pay-token
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1946
  has: IERC20(tradeToken).transferFrom(msg.sender, seller, sellingPrice.sub(sellerFee).sub(royaltyFee));
  says: a QUIK sale pays the seller from the buyer
  for:
  - evidence-1
  - what
- id: all-gas
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1817
  has: 'payable(_reciever).call{value: _amount}("");'
  says: ETH payouts forward all gas, not a 2,300-gas stipend
  for:
  - notes
- id: auction
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1643
  has: 'seller: msg.sender,'
  says: setNFTDomainToAuction records the caller as seller, with no signature
  for:
  - action
  - evidence-2
  - what
- id: token-owner
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1573
  has: IERC721(_nft).ownerOf(_tokenId) == msg.sender,
  says: the auction listing requires the caller to own the token
  for:
  - action
  - evidence-2
- id: verified-setter
  source: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  file: Quik_Marketplace.sol
  line: 1868
  has: function AddVerifiedNFTDomain(address[] memory nft) external onlyOwner{
  says: the owner marks which collections may be traded
  for:
  - notes
- id: owner
  call: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  fn: owner()(address)
  args: []
  is: '0x30378b04659f3bde6e23a8ba2e68b21d72014b8d'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x30378b04659f3bde6e23a8ba2e68b21d72014b8d'
  is: empty
  says: the owner is a plain account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x30378b04659f3bde6e23a8ba2e68b21d72014b8d'
  is: 524
  says: the owner has sent 524 transactions, so it is a live key
  for:
  - notes
- id: trade-token
  call: '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  fn: tradeToken()(address)
  args: []
  is: '0x083726edb7b0300d8ce56f1e816efaef9c75d547'
  says: the trade token is QUIK at 0x0837…d547
  for:
  - notes
- id: quik-held
  call: '0x083726edb7b0300d8ce56f1e816efaef9c75d547'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  is: 0
  says: the marketplace holds no QUIK at the block
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d'
  is: 0
  says: the marketplace holds no ETH at the block
  for:
  - notes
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
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Quik marketplace: buyNFTDomain is sent and paid by the buyer (line 1946) and needs the seller''s
    EIP-712 sell order (chain id, nonce); auctions need no signature. Stays a candidate with its question on verified
    collections and use. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s
    ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party sends the checking call, which the
    card''s check names; until the owner rules, such rows do not move to fixed/. Corrected by the reader after the
    refuter: unfixed added and What happens rewritten to say who sends. Reviewer notes rewritten before filing so
    that none says the vouch covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyNFTDomain needs ecrecover == seller (line 1921, 2056), no 1271; auctions unsigned; checks ok; candidate keeps its use question; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "07e37fa6b5fe3063724a7944a6a2a470afc0994644f9578feac8db39e0721043"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the purchase when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the purchase if the seller's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "e328da7e5f9e8456b5089e3452ba18f11720191a1358e127944fc02edf3444cc"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: match and pay-eth show the buyer buys on the seller's signed order and loses the purchase when the signature fails: covered"
  claims: "e328da7e5f9e8456b5089e3452ba18f11720191a1358e127944fc02edf3444cc"
related: []
---

## What happens

Quik_Marketplace sells an NFT at a fixed price on the seller's signed order, which must recover to the seller. Auctions need no signature. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [buyNFTDomain](https://etherscan.io/address/0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d#code) requires the address ecrecover returns to equal the seller named in the call, then pays that seller.
- [setNFTDomainToAuction](https://etherscan.io/address/0x3e5f4be2cbf9486203959d31a51cd976f24b5e1d#code) lists a token for auction on a direct call from the token's owner, with no signature.

## Reviewer notes

### Mechanism

buyNFTDomain (lines 1891-1967) is gated by checkNFT (the collection must be marked verified by the owner through AddVerifiedNFTDomain) and a global nonce. It rebuilds an EIP-712 Sell struct (tokenAmount, nonce, nft, tokenId, seller, sellingPrice, quikTrade) under the domain Quik_Marketplace/1, recovers it with a plain ecrecover (recoverSigner, line 2056; no ERC-1271, no code-size branch) and requires the result to equal the seller argument (line 1921). It then pays the marketplace fee, the royalty and the rest to the seller, in QUIK by transferFrom from the buyer (line 1946) or in ETH by a call with all gas (lines 1955, 1817). The function moves no NFT itself. Under EIP-8151 a seller whose account has real code recovers nothing, so its sell orders fail; an EIP-7702 delegation still recovers. The auction path (setNFTDomainToAuction, lines 1612-1653) takes the seller as msg.sender after an ownerOf check and needs no signature. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for sellers with code: recoverSigner (lines 2045-2057) calls ecrecover only.
- Ruled out: a fixed gas amount to the precompile: ecrecover is called from Solidity with all remaining gas (line 2056).
- Ruled out: a 2,300-gas payout: withdrawETH forwards all gas with call (line 1817).
- Ruled out: the earlier note's claim that passing the check moves the seller's NFT to the buyer: buyNFTDomain (lines 1891-1967) only pays; it calls no NFT transfer.
- Ruled out: funds at stake here: the contract holds 0 ETH and 0 of its trade token QUIK at the block; the owner is a plain account with no code and 524 transactions.
- Ruled out: upgrade or proxy: no DELEGATECALL and no upgrade selector (the tool's read); the owner can only change settings and the verified collections.

### Questions

- Which NFT collections are marked verified at block 26,438,999? AddVerifiedNFTDomain emits no event, so only the owner's transactions (0x30378b04659f3bde6e23a8ba2e68b21d72014b8d) show it; and does any SaleSuccess log show buyNFTDomain in use? If none is verified the fixed-price path is dormant, and the live owner can open it again.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
