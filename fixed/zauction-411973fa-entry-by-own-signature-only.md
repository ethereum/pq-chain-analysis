---
id: zauction-411973fa-entry-by-own-signature-only
format: 2
title: Bidders whose accounts take real code can no longer place bids here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a bidder with real code; the domain''s owner sends and loses the sale, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x411973fa81158a4c7767a0d6f7df62723fdd541f'
  name: ZAuction
  code: verified
  code_url: https://etherscan.io/address/0x04878d8924df52076626c8bdc28f9c5d3402a5cd#code
  proxy_of: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7c76e1e73956aac2e4f7a56a79fdc17e5214e4f0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell bidders that once their account has real code, sellers cannot accept their signed bids; buying at a
  listed price still works.
evidence_level: source
checks:
- id: impl
  storage: '0x411973fa81158a4c7767a0d6f7df62723fdd541f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000004878d8924df52076626c8bdc28f9c5d3402a5cd'
  says: the proxy runs the ZAuction implementation 0x04878d89
  for:
  - what
- id: cmp
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: contracts/Zauction.sol
  line: 156
  has: bidder == recover(toEthSignedMessageHash(data), signature),
  says: acceptBid requires the signature to recover the bidder named in the call
  for:
  - justification
  - what
- id: cmpv2
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: contracts/Zauction.sol
  line: 235
  has: bidder == recover(toEthSignedMessageHash(data), signature),
  says: acceptBidV2 requires the signature to recover the bidder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: contracts/Zauction.sol
  line: 213
  has: require(msg.sender == hub.ownerOf(domainTokenId), "Only Owner");
  says: only the domain's owner can accept a bid
  for:
  - what
- id: pull
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: contracts/Zauction.sol
  line: 654
  has: SafeERC20.safeTransferFrom(paymentToken, bidder, owner, bidActual);
  says: the bid is pulled from the bidder's own wallet to the seller
  for:
  - what
  - whose
- id: zero
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 79
  - 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that gives no address reverts
  for:
  - what
- id: no1271
  selector: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: buynow
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: contracts/Zauction.sol
  line: 375
  has: function buyNowV2(uint256 amount, uint256 domainTokenId) external {
  says: buyNowV2 buys a listed domain by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: setprice
  source: '0x04878d8924df52076626c8bdc28f9c5d3402a5cd'
  file: contracts/Zauction.sol
  line: 314
  has: 'require(msg.sender == owner, "zAuction: only owner can set price");'
  says: only the domain's owner sets its buy-now price
  for:
  - evidence-2
- id: hub
  call: '0x411973fa81158a4c7767a0d6f7df62723fdd541f'
  fn: hub()(address)
  is: '0x3f0d0a0051d1e600b3f6b35a07ae7a64ed1a10ca'
  says: the proxy is initialized with a domain hub
  for:
  - notes
- id: owner
  call: '0x411973fa81158a4c7767a0d6f7df62723fdd541f'
  fn: owner()(address)
  is: '0x1a1d3644fc9906b1ee3d35842789a83d33e99943'
  says: the contract's owner at the block
  for:
  - notes
- id: pa
  call: '0x7c76e1e73956aac2e4f7a56a79fdc17e5214e4f0'
  fn: owner()(address)
  is: '0x1a1d3644fc9906b1ee3d35842789a83d33e99943'
  says: the same account owns the ProxyAdmin, which can upgrade the proxy
  for:
  - notes
- id: ownercode
  code: '0x1a1d3644fc9906b1ee3d35842789a83d33e99943'
  is: contract
  says: the owner is a contract account
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns nothing for an account with real code unless its own code vouched; a 7702 delegation still
    recovers
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-411973fa, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZAuction proxy: acceptBid/acceptBidV2 are sent by the domain''s owner (line 213) and need the bidder''s
    ECDSA bid (chain id, bid nonce); buyNowV2 needs no signature. PQ-21, INFORMATIONAL, liveness. Kept in findings/
    with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party
    sends the checking call, which the card''s check names; until the owner rules, such rows do not move to fixed/.
    Corrected by the reader after the refuter: unfixed added and What happens rewritten to say who sends. Reviewer
    notes rewritten before filing so that none says the vouch covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptBid/acceptBidV2 recover the bidder by ECDSA (Zauction.sol 156, 235), no 1271 in the implementation; slot and checks ok; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "2f526de6b5d07d0a384c6f89429942625c52e80842064d57a40ddcfb279065f2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the domain's owner sends the call and loses the sale when the bidder's signature fails, so it calls the bidder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The domain's owner sends the call and loses the sale if the bidder's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "456913a49f5e9f079d909218080e17c083dbb4831f093d765328017f7857d88e"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seller and cmp show the domain's owner accepts the bid and loses the sale when the bidder's signature fails: covered"
  claims: "456913a49f5e9f079d909218080e17c083dbb4831f093d765328017f7857d88e"
related: []
---

## What happens

This auction lets a domain's owner accept a bid the bidder signed with ECDSA; the payment comes from the bidder's wallet. The domain's owner sends the call and loses the sale if that signature fails, so it can call the bidder's wallet first, which vouches.

## Evidence

- [acceptBidV2](https://etherscan.io/address/0x04878d8924df52076626c8bdc28f9c5d3402a5cd#code) requires that the signature recover the bidder named in the call; the code has no ERC-1271 path.
- [buyNowV2](https://etherscan.io/address/0x04878d8924df52076626c8bdc28f9c5d3402a5cd#code) sells a domain without a signature, at the price its owner set with setBuyPrice.

## Reviewer notes

### Mechanism

The proxy runs ZAuction. acceptBid (lines 127-186) and acceptBidV2 (lines 198-267) can be sent only by the domain's owner (lines 141, 213). They hash the bid terms, add the eth_sign prefix and require that ECDSA.recover return the bidder named in the call (lines 155-158, 234-237); OpenZeppelin's recover reverts on a zero result (ECDSA.sol line 80). paymentTransfers then pulls the bid from the bidder's wallet with transferFrom (lines 654-672) and the domain goes to the bidder. Under EIP-8151 a bidder whose account has real code recovers nothing, so its bids revert. No function places a bid by a direct call; buyNow and buyNowV2 (lines 331-429) let anyone buy at a price the domain's owner listed (setBuyPrice, line 314), and cancelBid (lines 435-448) lets a bidder cancel its own bid by a direct call. The contract keeps no deposits: tokens move between the parties' wallets. The owner of the implementation and of the ProxyAdmin is the same contract account, which can upgrade the proxy. The domain's owner sends the call and loses the sale when the bidder's signature fails, so it can call the bidder's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a bidder with code: the source has no isValidSignature and the implementation code has no 0x1626ba7e selector.
- Ruled out: a direct way to place a bid: the external functions are acceptBid, acceptBidV2, setBuyPrice, buyNow, buyNowV2, cancelBid, setTopLevelDomainFee and owner setters; buyNow buys only at the seller's listed price, so bidding is not a signed shortcut beside a direct call.
- Ruled out: a signature checked after another party relied on it: the seller checks the bid in the same call that pays and transfers, and the bidder can cancel without migrating (cancelBid, lines 435-448).
- Ruled out: an unused address: the proxy is initialized (owner and hub are set at the block).
- Ruled out: a gas amount: the recovery is Solidity's ecrecover with all gas forwarded; no fixed amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
