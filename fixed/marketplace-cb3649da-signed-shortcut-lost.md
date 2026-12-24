---
id: marketplace-cb3649da-signed-shortcut-lost
format: 2
title: LegitArt sellers whose accounts take real code lose signed lazy-mint sales
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer or payer loses by the call, so it can call the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  name: MarketPlace
  project: legitart
  code: verified
  code_url: https://etherscan.io/address/0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xabeca293f1887e98b19a0a3867b8b8f4e63f4c77'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers to mint directly from their account, then list through their proxy, once their accounts take
  real code.
evidence_level: source
checks:
- id: verify
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlace.sol
  line: 204
  has: signer = ECDSA.recover(digest, _voucher.signature);
  says: _verify recovers the voucher's signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: seller-is-signer
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlace.sol
  lines:
  - 87
  - 100
  has: address seller = _verify(_voucher);
  says: the recovered signer is stored as the order's seller
  for:
  - evidence-1
  - what
- id: pay-seller
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlace.sol
  line: 83
  has: usdc.safeTransferFrom(payer, order.seller, _toSeller);
  says: the payer's USDC goes to the seller, a user of the marketplace
  for:
  - what
  - whose
  - justification

- id: lazy-buyer
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlace.sol
  lines:
  - 113
  - 116
  has: address buyerAndPayer = _getUserFromMsgSender();
  says: executeLazy is sent by the buyer's proxy, and the buyer pays
  for:
  - evidence-2
  - what
  - justification

- id: lazy-payer
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlace.sol
  lines:
  - 108
  - 111
  has: address payer = _msgSender();
  says: executeLazyOnBehalf is sent by whoever pays
  for:
  - evidence-2
  - what
  - justification

- id: place-order
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlaceCore.sol
  lines:
  - 147
  - 154
  has: address seller = _getUserFromMsgSender();
  says: placeOrder lists an NFT for the calling proxy's user, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: registry-auth
  call: '0xd547faea51355ff716ab5f6a1152af024db619a1'
  fn: contracts(address)(bool)
  args:
  - '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  is: true
  says: the proxy registry authorises this marketplace to move NFTs through users' proxies
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nft
  call: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  fn: legitArtNFT()(address)
  is: '0x3dc248187c15e0e82611eb40326cf6b24d01b75e'
  says: the marketplace mints and sells this NFT contract's tokens
  for:
  - notes
- id: mint-open
  call: '0x3dc248187c15e0e82611eb40326cf6b24d01b75e'
  data: '0x530f98fc000000000000000000000000000000000000000000000000000000e8d4a50fff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: any address can mint its own NFT directly with mint(uint256,string,uint256,address,uint256)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: held-nfts
  call: '0x3dc248187c15e0e82611eb40326cf6b24d01b75e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  is: 0
  says: the marketplace holds no LegitArt NFT in escrow at the block
  for:
  - notes
- id: title
  source: '0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b'
  file: contracts/MarketPlace.sol
  line: 18
  has: /// @title LegitArt Marketplace
  says: the verified source names the project LegitArt
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb3649da, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''mint and list through their proxy'' would make the proxy own the minted token and listing
    then fails; say ''mint directly from their account, then list through their proxy'' (the card was edited after
    this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LegitArt MarketPlace: a lazy-mint sale makes whoever ecrecover returns from the voucher the seller
    (_verify, ECDSA only); the buyer''s proxy or a payer sends the sale, and minting plus placeOrder stay open without
    a signature, so the author moved it from PQ-21 to PQ-19 signed-shortcut-lost, INFORMATIONAL, unfixed: no-vouch
    under the lead''s interim rule (15:00 UTC on #209). Correction by the reader on the refuter''s objection: the
    action now says mint directly from the account, then list through the proxy (minting through the proxy would
    leave the proxy owning the token, so the listing fails). Refuter otherwise agreed.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. LegitArt MarketPlace: a lazy-mint sale makes whoever ecrecover returns from the voucher the seller (_verify, ECDSA only); the buyer's proxy or a payer sends the sale, and minting plus placeOrder stay open without a signature, so the author moved it from PQ-21 to PQ-19 signed-shortcut-lost, INFORMATIONAL, unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Correction by the reader on the refuter's objection: the action now says mint directly from the account, then list through the proxy (minting through the proxy would leave the proxy owning the token, so the listing fails). Refuter otherwise agreed."
  claims: "680b244cdbfee306d36895a5a97fe210401e5592c984a5cf4a46b3b1d7846c51"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer or payer sends the call and loses the purchase when the voucher fails, so it can call the seller's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer or payer loses by the call, so it can call the wallet first.; checks re-ran on the node at the block"
  claims: "1813b012d7dcdea9738260b4dcc4040fa7690a9f783db0c4de6df46351829384"

related: []
---

## What happens

LegitArt's marketplace sells new artworks on vouchers sellers sign; the signer becomes the seller and is paid in USDC. A seller whose account takes real code loses this path; direct minting and listing still work. The buyer or payer loses by the call and can call the signer's wallet first.

## Evidence

- [_verify](https://etherscan.io/address/0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b#code) recovers the voucher's signer with ECDSA, and that address becomes the order's seller.
- [executeLazy](https://etherscan.io/address/0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b#code) is sent by the buyer's proxy, executeLazyOnBehalf by whoever pays.
- [placeOrder](https://etherscan.io/address/0xcb3649dab4a2e3ae89e139c1ad1a3ec8ec6f109b#code) lists a minted artwork for the caller's proxy user, with no signature.

## Reviewer notes

### Mechanism

executeLazy (MarketPlace.sol 113-116, buyer and payer = the calling AuthenticatedProxy's user) and executeLazyOnBehalf (108-111, payer = msg.sender, buyer an argument) call _executeLazy, which calls _storeOrder (86-106): _verify (198-205) recovers the EIP-712 NFTVoucher signer with OpenZeppelin ECDSA.recover, with no ERC-1271 path and no minter check, and that address is stored as the order's seller; the NFT is minted to the buyer by the LegitArt NFT (0x3dc2...b75e, where this marketplace holds MINTER_ROLE) and _processOrderPayment (57-84) pulls USDC from the payer to the fee beneficiary, gallerist and seller. cancelLazy (146-174) also recovers the signer and requires it to equal the calling proxy's user. Under EIP-8151 a seller whose account has real code no longer recovers, so its vouchers can be neither executed nor cancelled. Direct path: anyone may call the NFT's mint (an eth_call from an arbitrary address succeeds at the block), register a proxy at the registry 0xd547...19a1 (registerProxy), and call placeOrder (MarketPlaceCore 147-154) through that proxy; the registry authorises this marketplace (contracts() is true), so it can move the NFT into escrow; executeOrder or executeOrderOnBehalf then sells it with no signature. The buyer or payer sends the call and loses by it (the voucher sale fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature rechecked after others relied on it: the buyer pays only in the same call that checks the voucher, and before migrating the seller can cancel a voucher with cancelLazy, so migrating takes nothing a buyer already paid for.
- Ruled out: an ERC-1271 or code-size branch: _verify (lines 198-205) only calls ECDSA.recover.
- Ruled out: funds held: orders placed by placeOrder escrow NFTs, but cancelOrder and executeOrder need no signature; the NFT contract shows 0 NFTs held by this address at the block.
- Ruled out: entry only by own signature (the row's claim): the same sale is open by direct mint and placeOrder, so this is a signed shortcut, not an only entry.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
