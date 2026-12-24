---
id: auctionerc721-f789b814-entry-by-own-signature-only
format: 2
title: Bidders whose accounts take real code can no longer win auctions here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the seller earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  name: AuctionERC721
  code: verified
  code_url: https://etherscan.io/address/0xf789b814aa4aa85c84d28ce6610826d602d546cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3685db4239b91816e268e815f9c7bdf41cd1917e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell bidders to sign bids from an account without real code; bids signed earlier stop settling once theirs
  takes it.
evidence_level: source
checks:
- id: close
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  lines:
  - 2348
  - 2363
  has: verifyBidderSign(asset, trade, buyerSig, nonce);
  says: closeAuction checks the bidder's signature before it moves anything
  for:
  - what
- id: sender
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  lines:
  - 2350
  - 2351
  has: require(seller == msg.sender, "NFT owner is not a seller");
  says: only the NFT's current owner can send closeAuction, the call that checks the bidder's signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  line: 1368
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the bid signature is recovered with the plain ecrecover precompile
  for:
  - action
  - evidence-2
  - what
- id: bidder
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  lines:
  - 2386
  - 2390
  has: require(trade.buyer == isBidder, "owner should sign correct message");
  says: the sale reverts unless the recovered address is the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nft
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  line: 2428
  has: transferProxy.erc721safeTransferFrom(token, msg.sender, buyer, tokenId);
  says: the NFT moves from the sender's own account to the buyer
  for:
  - whose
- id: seller-cut
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  line: 2378
  has: uint256 sellerSlash = offeredPrice.sub(creatorSlash).sub(sellerFeeToSlash);
  says: the seller's share is the offered price less the creator's royalty and the seller fee
  for:
  - evidence-1
  - what
  - justification

- id: pay-seller
  source: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  file: AuctionERC721.sol
  line: 2379
  has: erc20TransferProxy.erc20safeTransferFrom(IERC20(trade.erc20Token), trade.buyer, msg.sender, sellerSlash);
  says: the sender is paid from the buyer's own tokens, in the same call, after the signature check
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-2
- id: no-1271-magic
  bytecode: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - evidence-2
- id: op-nft
  call: '0x5192c67d94d4851bb22c6f9ce0e3d5c7df6928bc'
  fn: isOperator(address)(bool)
  args:
  - '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  is: true
  says: this contract is an operator of the NFT transfer proxy it uses
  for:
  - evidence-3
- id: op-erc20
  call: '0xe1aa65b61c5f6b0405a0d82f5582f8a278383a9f'
  fn: isOperator(address)(bool)
  args:
  - '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  is: true
  says: this contract is an operator of the ERC-20 transfer proxy it uses
  for:
  - evidence-3
- id: op-nonce
  call: '0x95be1bf10b4d66d0f7f76f9635e1e36967652a56'
  fn: isOperator(address)(bool)
  args:
  - '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  is: true
  says: this contract is an operator of the nonce holder it uses
  for:
  - evidence-3
- id: system-signer
  call: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  fn: systemSigner()(address)
  is: '0x89719871a8cb594ac43ca347d20a936dba20af9b'
  says: the system signer is set
  for:
  - evidence-3
- id: system-signer-code
  code: '0x89719871a8cb594ac43ca347d20a936dba20af9b'
  is: empty
  says: the system signer has no code, so its signatures recover
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless that account's own code vouched in the same
    transaction
  for:
  - what
- id: use-nft
  call: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  fn: transferProxy()(address)
  is: '0x5192c67d94d4851bb22c6f9ce0e3d5c7df6928bc'
  says: the helper contract this auction contract calls
  for:
  - evidence-3
- id: use-erc20
  call: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  fn: erc20TransferProxy()(address)
  is: '0xe1aa65b61c5f6b0405a0d82f5582f8a278383a9f'
  says: the helper contract this auction contract calls
  for:
  - evidence-3
- id: use-nonce
  call: '0xf789b814aa4aa85c84d28ce6610826d602d546cf'
  fn: nonceHolder()(address)
  is: '0x95be1bf10b4d66d0f7f76f9635e1e36967652a56'
  says: the helper contract this auction contract calls
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f789b814, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: AuctionERC721: only the NFT''s owner sends closeAuction, which recovers the bidder''s signature.
    PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The path is open by its guards;
    recent use was not established. Refuter agreed.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: AuctionERC721: only the NFT's owner sends closeAuction, which recovers the bidder's signature. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (l"
  claims: "22bc17c10eea156f87c06faed240fda0e4738c403f0428f98d7c1a767b8d32fc"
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
  claims: "4fcf48d0d95d1140b328deb7c811a48641a5993ac68393479df5f10e8178ef50"

related: []
---

## What happens

This contract closes an NFT auction when the NFT's owner sends the winning bid, signed by the bidder with ECDSA. The seller sends it and earns the price less fees, so it can call the bidder's wallet first. An EIP-7702 delegation still works.

## Evidence

- [closeAuction](https://etherscan.io/address/0xf789b814aa4aa85c84d28ce6610826d602d546cf#code) accepts only the NFT's current owner as sender and pays that sender from the bidder's tokens.
- [verifyBidderSign](https://etherscan.io/address/0xf789b814aa4aa85c84d28ce6610826d602d546cf#code) requires ecrecover to return the buyer named in the sale; the code has no ERC-1271 path.
- The [auction contract](https://etherscan.io/address/0xf789b814aa4aa85c84d28ce6610826d602d546cf) still has the rights to move NFTs, bid tokens and auction nonces, and its platform signer is set: the sale path is open.

## Reviewer notes

### Mechanism

closeAuction (lines 2348-2384) reads the NFT's ownerOf and requires it to be msg.sender, requires the offer to meet the reserve and the buyer to hold the price plus the buyer fee, then calls verifyBidderSign (lines 2386-2390): StringLibrary.recover (lines 1351-1369) calls ecrecover on the signed bid text and the result must equal trade.buyer. verifySystemSign (lines 2392-2395) requires a second signature, by the stored systemSigner. The NFT then moves from the sender to the buyer, and the buyer's approved ERC-20 pays the platform fees, the creator's royalty and, last, msg.sender. WHO SENDS: the NFT's current owner alone, that is the seller; a relayer, the platform and a buyer who does not already own the NFT are refused. DOES IT EARN: yes, it receives the offered price less the royalty and the seller fee; when the check fails it keeps the NFT and loses the sale. The buyer signs but sends nothing, so its account's code has not run in the seller's transaction unless the seller calls it first. The path is open at the block by its guards: this address is an operator of both transfer proxies and of the nonce holder, and systemSigner is set to an account without code. Whether the platform still signs sales was not established; the study's census lists its last recovery at block 12,828,506. The seller sends the call and its side earns the sale price (the seller sends closeAuction and is paid the price less fees (checks sender, seller-cut, pay-seller)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the buyer: the state-changing functions are closeAuction and cancelAuction (both for the NFT's owner) and the owner's settings; none buys without the bid signature.
- Ruled out: the buyer sending the call itself: only if it already owns the NFT, which is no purchase.
- Ruled out: an ERC-1271 path: neither the isValidSignature selector nor its magic value is in the code.
- Ruled out: a bid another party acted on: the bid is checked in the same call that settles it and moves the NFT and tokens.
- Ruled out: the system signer as a fixed key: the owner replaces it by a direct call to changeSystemSigner (lines 2313-2318), a separate covered matter.
- Ruled out: the mint signature in MintableToken: that contract is in the same source file but AuctionERC721 does not inherit it.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: not read: recent transactions and any unpriced token sent to it.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
