---
id: bullieversemarketplace-452b145f-entry-by-own-signature-only
format: 2
title: Signed sell orders stop filling for sellers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  name: BullieverseMarketPlace
  code: verified
  code_url: https://etherscan.io/address/0x452b145fdab90d3771063f0860445232e58b3f7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbecca544da77c293e1017a621da5f44374500317'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers an account with real code can no longer have orders filled here, and deploy a marketplace that
  asks them through ERC-1271.
evidence_level: source
checks:
- id: code
  code: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  is: contract
  bytes: 9729
  says: the address runs 9,729 bytes of contract code at the block
  for:
  - notes
- id: seller-arg
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 134
  - 145
  has: address payable seller,
  says: fillOrder takes the seller address as a caller argument
  for:
  - what
- id: fill-sig
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 176
  - 179
  has: _validateSellerSignature(buyOrder, signature),
  says: fillOrder requires a valid seller signature before filling
  for:
  - evidence-1
  - what
- id: recover
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  line: 220
  has: address recoveredAddress = ECDSA.recover(digest, signature);
  says: the order signature is recovered with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eq-seller
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  line: 221
  has: return recoveredAddress == buyOrder.seller;
  says: the recovered address must equal the seller named in the order
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover precompile call with all remaining gas
  for:
  - evidence-2
  - what
- id: zero-check
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: ECDSA.sol
  lines:
  - 169
  - 172
  has: if (signer == address(0))
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-2
  - what
- id: recover-throws
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: ECDSA.sol
  lines:
  - 102
  - 106
  has: _throwError(error);
  says: recover reverts when tryRecover returns an error
  for:
  - evidence-2
  - what
- id: throw-error
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes recover revert
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature(bytes,bytes) selector
  for:
  - action
  - evidence-2
  - what
- id: buyer-arg
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 285
  - 292
  has: buyOrder.seller, msg.sender,
  says: the fill passes the seller and msg.sender as the buyer to the transfer
  for:
  - evidence-1
  - justification
  - what
- id: nft-from-seller
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  line: 386
  has: erc721.safeTransferFrom(seller, buyer, tokenId);
  says: an ERC-721 order moves the NFT from the seller's wallet to the buyer
  for:
  - evidence-1
  - justification
  - what
- id: nft-1155
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  line: 400
  has: erc1155.safeTransferFrom(seller, buyer, tokenId, quantity, "");
  says: an ERC-1155 order moves the seller's tokens to the buyer
  for:
  - notes
- id: approval
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  line: 379
  has: erc721.isApprovedForAll(seller, address(this)),
  says: the marketplace pulls the NFT through the seller's prior approval
  for:
  - evidence-1
- id: paused
  call: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: when-not-paused
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 146
  - 150
  has: whenNotPaused
  says: fillOrder only runs when the contract is not paused
  for:
  - notes
- id: owner
  call: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  fn: owner()(address)
  is: '0xbecca544da77c293e1017a621da5f44374500317'
  says: the owner at the block is the 0xbecca account
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xbecca544da77c293e1017a621da5f44374500317'
  is: empty
  says: the owner is an account without code at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xbecca544da77c293e1017a621da5f44374500317'
  is: 798
  says: the owner had sent 798 transactions by the block
  for:
  - notes
- id: unpause
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 102
  - 104
  has: function unPauseContract() external onlyOwner {
  says: the owner can unpause the contract with unPauseContract
  for:
  - evidence-3
  - what
- id: only-owner
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: Ownable.sol
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - evidence-3
  - what
- id: fill-calls
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  line: 189
  has: _fillBuyOrder(buyOrder, signature);
  says: fillOrder fills the order only after the signature check
  for:
  - notes
- id: cancel-seller
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 459
  - 461
  has: payable(msg.sender),
  says: cancelListing builds the order with the caller as seller
  for:
  - notes
- id: cancel-sig
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 471
  - 475
  has: _validateSellerSignature(buyOrder, signature),
  says: cancelListing requires the caller's signature on that order
  for:
  - notes
- id: cancel-all
  source: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  file: MarketPlace.sol
  lines:
  - 435
  - 445
  has: cancelPreviousSellOrders(
  says: cancelAllPreviousListing is a direct call that asks the registry to cancel prior orders
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x452b145fdab90d3771063f0860445232e58b3f7e'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: eip1967-impl
  storage: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the code is fixed here'
  for:
  - notes
- id: registry-payment
  storage: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  slot: '0x2'
  is: '0x0000000000000000000000000b8a8cbe086027ba2638e32e4d54632a731c721b'
  says: the payment token registry slot holds a contract address at the block
  for:
  - notes
- id: registry-cancel
  storage: '0x452b145fdab90d3771063f0860445232e58b3f7e'
  slot: '0x3'
  is: '0x000000000000000000000000a86280737765a9af5da421110e5a32d6a12ee690'
  says: the cancellation registry slot holds a contract address at the block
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
- who: r-452b145f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BullieverseMarketPlace: fillOrder recovers the seller named in the order with ECDSA and moves the
    NFT from the seller''s wallet to msg.sender (the buyer); the buyer sends, so a seller whose account takes real
    code cannot vouch; no ERC-1271 selector in the runtime code; the contract is paused at the block and its owner
    (0xbecca544, a code-less account with nonce 798) can unpause it, so the path is dormant and reopenable. PQ-21,
    INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00
    on #4194: the signer loses, and another party (the buyer) sends the checking call, which the card''s check names;
    until the owner rules, such rows do not move to fixed/. The refuter agreed with no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MarketPlace.sol 134-190, 195-222: fillOrder requires ECDSA.recover(digest, signature) == buyOrder.seller (lines 220-221), moves the NFT from the seller to msg.sender, no ERC-1271 selector; contract paused, owner 0xbecca544 is a code-less EOA (nonce 798) that can unpause; holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (buyer sends, seller cannot vouch)."
  claims: "3773096b03fc7115805aad9428c4c3d484fa7d4169e2a23219cb0f1a6707c0d0"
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
  claims: "bcc289c98764f9cfddc339d2d6dbc78400faff00b14709156708c83e6056c2f3"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seller-arg and eq-seller show the buyer fills the seller's signed order and loses the purchase when the signature fails: covered"
  claims: "bcc289c98764f9cfddc339d2d6dbc78400faff00b14709156708c83e6056c2f3"
related: []
---

## What happens

A buyer fills a seller's order here if ECDSA recovers the seller. The contract is paused; its owner can unpause it. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [fillOrder](https://etherscan.io/address/0x452b145fdab90d3771063f0860445232e58b3f7e#code) requires ECDSA to recover the seller named in the order and moves the NFT from the seller's wallet to the caller, the buyer.
- [ECDSA.recover](https://etherscan.io/address/0x452b145fdab90d3771063f0860445232e58b3f7e#code) calls ecrecover with all remaining gas; the runtime code has no ERC-1271 selector, so a seller with real code is not asked through its wallet.
- [The contract](https://etherscan.io/address/0x452b145fdab90d3771063f0860445232e58b3f7e) is paused at the block; its owner, an account without code, can unpause it.

## Reviewer notes

### Mechanism

fillOrder (MarketPlace.sol, lines 134-190) takes the seller and order fields, checks payment, and requires _validateSellerSignature(buyOrder, signature) (lines 176-179). _validateSellerSignature (lines 195-222) hashes the EIP-712 BuyOrder, recovers the signer with ECDSA.recover (line 220) and requires it to equal buyOrder.seller (line 221). ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 169) and reverts on an empty recovery (lines 169-172, 102-106, 27). _fillBuyOrder (line 189) passes buyOrder.seller and msg.sender to _transferNFT (lines 285-292), which moves the NFT from seller to buyer (ERC-721 line 386, ERC-1155 line 400) through the seller's approval (line 379). No ERC-1271 selector is in the runtime code. The contract is paused at the block; owner 0xbecca544da77c293e1017a621da5f44374500317 is an account without code with nonce 798, and unPauseContract (lines 102-104) is onlyOwner (Ownable.sol line 43), so it can reopen. Under EIP-8151 a seller whose account has real code recovers nothing, so fillOrder reverts; an EIP-7702 delegation still recovers. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A signature re-checked later: the order signature is checked and consumed in the same call that fills it (fill-sig, fill-calls), so this is a notice, not a rated finding.
- Ruled out: A direct call that sells for the seller: fillOrder needs the seller's signature; cancelListing the caller's own (cancel-seller, cancel-sig); cancelAllPreviousListing only cancels (cancel-all).
- Ruled out: The seller sending the checking call: fillOrder passes msg.sender as buyer (buyer-arg), so a seller calling it would transfer the NFT to itself; the buyer sends.
- Ruled out: Funds locked: the NFT stays in the seller's wallet until a fill (nft-from-seller, approval); the contract holds no ETH (eth-balance).
- Ruled out: A closed path: it is paused (paused, when-not-paused), but the owner is an account without code with nonce 798 (owner, owner-eoa, owner-nonce) and unPauseContract is onlyOwner (unpause, only-owner); the card states the dormancy.
- Ruled out: A proxy or upgrade: the EIP-1967 slot is empty (eip1967-impl), the tool's facts found no delegatecall; the action names a new deployment.
- Ruled out: The registries are set to contract addresses (registry-payment, registry-cancel).
- Ruled out: Other copies: the tool's facts list none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
