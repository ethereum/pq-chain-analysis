---
id: auctions-304b364a-entry-by-own-signature-only
format: 2
title: Guarantors whose accounts take real code can no longer back auctions here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  name: Auctions
  code: verified
  code_url: https://etherscan.io/address/0x304b364a16fcb99c6835075f5ca9db27388a98d8#code
  copies: 1
  admin: '0x81b13a3dd71ad8ce4c107cfbcd0dcc480999ef3f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell guarantors that once their account has real code they cannot sign bids here, and bids they signed earlier
  stop working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  line: 317
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: a bid counts only if ECDSA recovers the signer it names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcall
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  lines:
  - 290
  - 296
  has: _provisionalBid.guarantor
  says: isDataValid checks the bid's signature against the guarantor named in the bid and reverts otherwise
  for:
  - evidence-1
- id: isvalid
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  line: 99
  has: isDataValid(provisionalBid);
  says: createAuction checks the guarantor's bid first
  for:
  - action
  - evidence-2
  - justification
  - what
- id: seller
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  line: 105
  has: 'seller: msg.sender,'
  says: the caller of createAuction is recorded as the seller, so the seller sends the call that checks the guarantor's
    bid
  for:
  - justification
  - what
- id: pull
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  lines:
  - 133
  - 139
  has: IERC20(WETH_CONTRACT).safeTransferFrom(
  says: when the guarantor is not the seller, createAuction pulls the reserve price in WETH from the guarantor
  for:
  - evidence-2
  - what
  - whose
  - justification

- id: payseller
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  line: 141
  has: safeEthSend(auction.seller, reservePrice);
  says: the reserve price is paid to the seller
  for:
  - evidence-2
  - what
  - whose
  - justification

- id: weth
  call: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  fn: WETH_CONTRACT()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the token pulled from guarantors is WETH
  for:
  - what
- id: no-1271
  selector: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - evidence-1
  - what
- id: bypass
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  line: 272
  has: if (_provisionalBid.guarantor == msg.sender) return;
  says: the only path without a signature is a seller acting as its own guarantor
  for:
  - notes
- id: fee
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  lines:
  - 234
  - 238
  has: onlyOwner
  says: the owner's only setter is the protocol fee
  for:
  - notes
- id: owner
  call: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  fn: owner()(address)
  args: []
  is: '0x81b13a3dd71ad8ce4c107cfbcd0dcc480999ef3f'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x81b13a3dd71ad8ce4c107cfbcd0dcc480999ef3f'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: no-pause
  selector: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - notes
- id: finish
  source: '0x304b364a16fcb99c6835075f5ca9db27388a98d8'
  file: contracts/auctions/Auctions.sol
  lines:
  - 219
  - 223
  has: auction.guarantorFeeReceiver,
  says: finishAuction sends the NFT to the guarantor with safeTransferFrom
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-304b364a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Auctions: createAuction starts only with a bid that isDataValid recovers to the guarantor named in
    it (lines 99, 317), and the seller sends it (check seller, line 105); no ERC-1271 path; the owner sets only
    the protocol fee; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s
    interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in
    findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the seller check. Refuter
    agreed with the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Auctions: createAuction starts only with a bid that isDataValid recovers to the guarantor named in it (lines 99, 317), and the seller sends it (check seller, line 105); no ERC-1271 path; the owner sets only the protocol fee; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the seller check. Refuter agreed with the earlier text."
  claims: "7c56a51f776eeb3d2dda8a7fb44af11af4d9c95ff2ea364ef487bfa158e992aa"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the seller loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "9fb9a1c45a9b4afe4e3ec567b70d27d2256928441bf8bc36b1abf5ce68d9ee70"

related: []
---

## What happens

A seller starts an NFT auction with a bid its guarantor signed with ECDSA, and is paid the reserve price from the guarantor's WETH. The seller sends the call and loses the auction if the guarantor's signature fails, so it can call the guarantor's wallet first.

## Evidence

- [isDataValid](https://etherscan.io/address/0x304b364a16fcb99c6835075f5ca9db27388a98d8#code) accepts a bid only if ECDSA recovers the guarantor named in it; the code has no ERC-1271 path.
- [createAuction](https://etherscan.io/address/0x304b364a16fcb99c6835075f5ca9db27388a98d8#code) checks the bid, then pulls the guarantor's WETH for the reserve price and pays it to the seller.

## Reviewer notes

### Mechanism

createAuction (lines 94-150) calls isDataValid (line 99). isDataValid returns early when the guarantor named in the bid is msg.sender (line 272), which is a seller selling without a guarantor; otherwise it requires a reserve price and an unexpired bid, hashes the bid and calls verifySignature with the named guarantor (lines 290-296). verifySignature (line 317) adds the eth_sign prefix and requires OpenZeppelin's ECDSA recover to return the guarantor; recover reverts on an empty answer. createAuction records msg.sender as seller (line 105), takes the NFT from the seller, pulls the reserve price in WETH from the guarantor (lines 133-139), unwraps it and pays the seller (line 141). Under EIP-8151 alone a guarantor whose account has real code recovers nothing, so its bids fail and it cannot back an auction. buy and finishAuction pay out started auctions without a signature. The seller sends the call and loses by it (the auction does not start); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way for a guarantor to back an auction: the seller is always msg.sender (line 105) and the guarantor==msg.sender branch (line 272) means no guarantor, so a guarantor can only enter by its signature.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and the code has neither the selector nor the 0x1626ba7e magic.
- Ruled out: a rated re-check of a signature others relied on: the bid is checked in the same call that uses it, and a guarantor can already withdraw a bid by revoking its WETH approval, so migrating adds nothing for the seller.
- Ruled out: something failing with nobody migrating: the recovery goes through Solidity's ecrecover with all remaining gas; no fixed gas amount.
- Ruled out: an owner or pause that changes the path: the owner (an account without code at the block) can only set the protocol fee (lines 234-238); the code has no pause.
- Ruled out: outside EIP-8151: finishAuction sends the NFT to the guarantor with safeTransferFrom (lines 219-223), which a guarantor whose account has code without onERC721Received would refuse; that does not depend on a signature.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
