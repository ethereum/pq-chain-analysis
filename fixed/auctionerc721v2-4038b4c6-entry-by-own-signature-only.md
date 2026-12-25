---
id: auctionerc721v2-4038b4c6-entry-by-own-signature-only
format: 2
title: Buyers whose accounts take real code cannot join this auction
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a buyer with real code; the owner sends and loses the sale, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  name: AuctionERC721V2
  code: verified
  code_url: https://etherscan.io/address/0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde7be13e080ff8d015d716f1cc61f3ff036c9a0b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell buyers to close auctions before their account takes real code; the owner can restart the path through
  changeSystemSigner.
evidence_level: source
checks:
- id: owner-only
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  lines:
  - 2325
  - 2326
  has: require(seller == msg.sender, "NFT owner is not a seller");
  says: only the current NFT owner can send closeAuction; the buyer cannot send its own check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: close-bidder
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  lines:
  - 2337
  - 2341
  has: verifyBidderSign(asset, trade, buyerSig, nonce);
  says: closeAuction checks the buyer's signature before transferring the NFT
  for:
  - evidence-3
  - what
- id: path
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  lines:
  - 2325
  - 2337
  has: verifyBidderSign(asset, trade, buyerSig, nonce);
  says: before verifyBidderSign, closeAuction calls ownerOf, nonceHolder and erc20TransferProxy.userBalance, never
    the buyer
  for:
  - notes
- id: bidder-recover
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 2368
  has: address isBidder = StringLibrary.recover(messageSigned, buyerSig.v, buyerSig.r, buyerSig.s);
  says: verifyBidderSign recovers the bidder's address from the buyer's signature
  for:
  - evidence-1
  - what
- id: bidder-match
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 2369
  has: require(trade.buyer == isBidder, "owner should sign correct message");
  says: the recovered address must equal trade.buyer, the buyer named in the trade
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 1343
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: StringLibrary.recover calls the ecrecover precompile with the signature
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function and asks no signer contract
  for:
  - action
  - evidence-1
- id: no-1271-magic
  bytecode: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e does not appear in the runtime code
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b does not appear in the runtime code
  for:
  - notes
- id: buyer-balance
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 2214
  has: return token.balanceOf(user);
  says: the buyer's balance checked is its own token balance, not a deposit here
  for:
  - evidence-3
- id: pull-buyer
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 2359
  has: erc20TransferProxy.erc20safeTransferFrom(IERC20(trade.erc20Token), trade.buyer, msg.sender, sellerSlash);
  says: the sale pulls the buyer's payment from the buyer's own account to the seller
  for:
  - evidence-3
- id: proxy-transfer
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 2210
  has: require(token.transferFrom(from, to, value), "failure while transferring");
  says: the transfer proxy moves tokens from the buyer's account with transferFrom
  for:
  - evidence-3
- id: system-sign
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  line: 2374
  has: require(systemSigner == isSystemSigner, "system signer should sign correct message");
  says: the system signer is a separate stored key checked after the buyer's signature
  for:
  - notes
- id: system-setter
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  lines:
  - 2288
  - 2292
  has: function changeSystemSigner(address _newSystemSigner) public {
  says: the owner can replace the system signer with changeSystemSigner
  for:
  - action
  - justification
  - what
- id: cancel
  source: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  file: contracts/9_ERC721AuctionSaleV2/AuctionERC721V2.sol
  lines:
  - 2429
  - 2435
  has: function cancelAuction(IERC721 token, uint256 tokenId) public {
  says: cancelAuction only bumps the nonce and does not place a bid
  for:
  - notes
- id: owner-call
  call: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  fn: owner()(address)
  is: '0xde7be13e080ff8d015d716f1cc61f3ff036c9a0b'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xde7be13e080ff8d015d716f1cc61f3ff036c9a0b'
  is: 87
  says: the owner is a live account that has sent 87 transactions
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xde7be13e080ff8d015d716f1cc61f3ff036c9a0b'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: system-signer-call
  call: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  fn: systemSigner()(address)
  is: '0x5470131b1c7a231b15c083795276e87efdd713cd'
  says: the stored system signer at the block
  for:
  - notes
- id: system-signer-nonce
  nonce: '0x5470131b1c7a231b15c083795276e87efdd713cd'
  is: 0
  says: the system signer has never sent a transaction
  for:
  - what
- id: system-signer-code
  code: '0x5470131b1c7a231b15c083795276e87efdd713cd'
  is: empty
  says: the system signer has no code at the block
  for:
  - notes
- id: no-proxy
  storage: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-pause
  selector: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  fn: paused()
  absent: true
  says: the code has no paused function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch needs the signer's own code to run first in the transaction; otherwise real code recovers nothing
  for:
  - evidence-2
  - justification
  - what
- id: last-sale
  logs: '0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b'
  topic: '0x1810a9da2a0d61229153e4b5ad4ef71d683334e71977fb4e02801c984090c9b3'
  from: 15574333
  to: 15574333
  count: 1
  has: 17cd7d2cb060e45436a0f683abbd44f02293f823
  says: the last AuctionClosed event is at block 15,574,333
  for:
  - justification
  - what
- id: token-nonce
  call: '0xaf982933111e834707a94b85cfdf8b059b0270bb'
  fn: getNonce(address,uint256)(uint256)
  args:
  - '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  - 1
  is: 1
  says: the token sold in the last auction still has nonce 1 at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4038b4c6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card leaves activity unestablished and does not state the dormancy; the census tail
    row records 2 callers, 24 recoveries and last recovery block 15,574,333 (2022-09-20), the last AuctionClosed
    log is at that block and its token nonce is still 1, and the live owner (nonce 87, no code) can change the system
    signer and restart the path, so the notice must state the dormancy. (the card was edited after this answer)'
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AuctionERC721V2: closeAuction (AuctionERC721V2.sol 2323-2364) requires seller == msg.sender (2325-2326,
    the NFT owner) and calls verifyBidderSign (2337), which recovers the buyer with StringLibrary.recover (2368,
    ecrecover at 1343) and requires trade.buyer == isBidder (2369); the buyer cannot send or vouch; no ERC-1271
    path; the contract holds 0 ETH. The path is dormant: the last AuctionClosed event and the census''s last recovery
    are at block 15,574,333 (2022-09-20), the token''s nonce is still 1, and the owner 0xde7be13e... (code-less,
    nonce 87) can call changeSystemSigner (2288-2292) to restart it. PQ-21, INFORMATIONAL, liveness. Kept in findings/
    with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party
    (the NFT owner) sends the checking call, which the card''s check names; until the owner rules, such rows do
    not move to fixed/. Corrected by the reader after the refuter''s objection: the card now states the dormancy
    and the owner''s restart path in What happens, justification, action, mechanism and ruled out; the new sentences
    are backed by the last-sale, token-nonce, owner-nonce and system-setter checks.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AuctionERC721V2.sol 2323-2370: closeAuction requires seller == msg.sender (2325-2326), calls verifyBidderSign (2337) which recovers the buyer with StringLibrary.recover (2368, ecrecover at 1343) and requires trade.buyer == isBidder (2369); no ERC-1271 selector; dormant since block 15,574,333 (2022-09-20), token nonce 1, owner 0xde7be13e (code-less, nonce 87) can call changeSystemSigner (2288-2292); holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (NFT owner sends, buyer cannot vouch)."
  claims: "f42eaca7886af684f3f29b96d9f4c2c6551cc3e0ff572c2c14a4393ac28656cb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the call and loses the sale when the buyer's signature fails, so it calls the buyer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and loses the sale if the buyer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "a299dfb5718291a41f0b1212ebcc1ae304aa78a455db3959eabb56d0e9fad1b6"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-only and close-bidder show the NFT's owner sends closeAuction and loses the sale when the buyer's signature fails: covered"
  claims: "a299dfb5718291a41f0b1212ebcc1ae304aa78a455db3959eabb56d0e9fad1b6"
related: []
---

## What happens

This auction settles when the NFT's owner sends closeAuction with the buyer's ECDSA signature. It is dormant since 2022; a new system signer restarts it. The owner sends the call and loses the sale if that signature fails, so it can call the buyer's wallet first, which vouches.

## Evidence

- [closeAuction](https://etherscan.io/address/0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b#code) recovers the bidder with ECDSA and requires it to equal trade.buyer; no ERC-1271 path.
- [closeAuction](https://etherscan.io/address/0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b#code) can only be sent by the NFT owner, who loses the sale if the buyer's signature fails.
- [Payment](https://etherscan.io/address/0x4038b4c6d0e8f52c7f30b9ec47aa27c430ffcb5b#code) is pulled from the buyer's own token balance after the signature check, so a failed check moves nothing.

## Reviewer notes

### Mechanism

closeAuction (AuctionERC721V2.sol 2323-2364) requires seller == msg.sender (2325-2326), where seller is the current NFT owner, so only the owner sends it. It checks the buyer's own token balance via erc20TransferProxy.userBalance (token.balanceOf(buyer), 2214), then calls verifyBidderSign (2337). verifyBidderSign (2366-2370) builds prepareMessage(token, tokenId, offeredPrice, sellerFee, nonce), recovers the signer with StringLibrary.recover (ecrecover at line 1343) and requires trade.buyer == isBidder (2369). It then transfers the NFT to trade.buyer (2341) and pulls payment from the buyer via erc20safeTransferFrom (2354, 2359), which calls token.transferFrom(buyer, to, value) (2210). Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so trade.buyer == address(0) fails the require and the sale reverts; nothing of the buyer's moves or locks. The owner sends the call and loses the sale when the buyer's signature fails, so it can call the buyer's wallet first, whose code vouches. The path is dormant: the last AuctionClosed event and the census's last recovery are at block 15,574,333 (2022-09-20), and the token's nonce is still 1. The owner 0xde7be13e... (code-less, nonce 87) can call changeSystemSigner (2288-2292) to replace the system signer and restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector and both magic values are absent and verifyBidderSign only calls StringLibrary.recover (2368).
- Ruled out: a direct call for the buyer: closeAuction is the only function that transfers the NFT or pulls payment (2323-2364); cancelAuction only bumps the nonce (2429-2435).
- Ruled out: a signature another party acted on (PQ-15): the buyer's signature is checked in the same call that moves the NFT and pulls payment (2337-2359).
- Ruled out: a stored key for the buyer: verifyBidderSign compares with trade.buyer named in the call. The separate systemSigner check (2374) is a stored key the owner replaces with changeSystemSigner (2288-2293), a rotation notice of its own.
- Ruled out: a fixed gas amount: no gas argument on the ecrecover call (1343); the dossier has no replay.
- Ruled out: a closed path: the path is dormant, not closed: the last AuctionClosed event and the census's last recovery are at block 15,574,333 (2022-09-20), the token's nonce is still 1, and the owner 0xde7be13e... (code-less, nonce 87) can call changeSystemSigner (2288-2292) to restart the path.
- Ruled out: locked funds: the payment is pulled from the buyer's own account only after the signature check passes (2214, 2210, 2337, 2359).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
