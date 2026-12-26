---
id: marketplace-8eac95b4-entry-by-own-signature-only
format: 2
title: Accounts that take real code can no longer list or make offers here
status: confirmed
severity: INFORMATIONAL
justification: 'In auctions an admin closes, the admin earns 0, so a signer with real code cannot vouch; the other paths are covered.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  name: Marketplace
  code: verified
  code_url: https://etherscan.io/address/0x8eac95b4e4978266d239d9aac72be98fda58463c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeda3b6b5009d1656d17d185903af314c3fcb746b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users that listing and making offers here stop once their accounts take real code; EIP-7702 delegations
  keep working.
evidence_level: source
checks:
- id: verify
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 939
  has: ).toEthSignedMessageHash().recover(_signature) == _signer;
  says: _verifySignature compares the ECDSA signer of the order hash with the expected party
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oz-ecrecover
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/openzeppelin/utils/cryptography/ECDSA.sol
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover call with no code check
  for:
  - action
  - what
- id: buy-seller
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 353
  has: _verifySignature(order, sellerSignature, order.tokenOwner),
  says: buy requires the seller's signature
  for:
  - evidence-1
  - what
- id: buy-caller
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 311
  has: require(order.buyer == msg.sender, "msg.sender should be the buyer");
  says: buy is sent by the buyer
  for:
  - evidence-2
  - what
- id: sell-buyer
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 517
  has: _verifySignature(order, buyerSignature, order.buyer),
  says: sell requires the buyer's signature
  for:
  - evidence-1
  - what
- id: sell-caller
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 475
  has: order.tokenOwner == msg.sender,
  says: sell is sent by the token owner
  for:
  - evidence-2
  - what
- id: auction-seller
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 680
  has: _verifySignature(order, sellerSignature, order.tokenOwner),
  says: executeAuction requires the seller's signature
  for:
  - evidence-1
- id: auction-buyer
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 686
  has: _verifySignature(order, buyerSignature, order.buyer),
  says: executeAuction also requires the buyer's signature, even when the buyer sends it
  for:
  - evidence-1
- id: auction-caller
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  lines:
  - 627
  - 630
  has: order.buyer == msg.sender || adminAddress == msg.sender,
  says: executeAuction may be sent by the buyer itself or by the admin
  for:
  - what
  - notes
- id: nft-move
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  lines:
  - 785
  - 789
  has: IERC721(_order.tokenContract).safeTransferFrom(
  says: the NFT moves from the seller to the buyer in the filling call
  for:
  - justification
  - whose
- id: pay-pull
  source: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  file: contracts/mojito/marketplace/Marketplace.sol
  line: 850
  has: IERC20(_paymentToken).safeTransferFrom(_from, _to, _amount);
  says: WETH payment goes from the buyer to each payee in the filling call
  for:
  - justification
  - whose
- id: no-1271
  bytecode: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - what
- id: admin
  call: '0x8eac95b4e4978266d239d9aac72be98fda58463c'
  fn: adminAddress()(address)
  is: '0xeda3b6b5009d1656d17d185903af314c3fcb746b'
  says: the admin is the same account as the owner
  for:
  - notes
- id: admin-code
  code: '0xeda3b6b5009d1656d17d185903af314c3fcb746b'
  is: empty
  says: the owner and admin is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0xeda3b6b5009d1656d17d185903af314c3fcb746b'
  min: 52
  says: the owner and admin has sent transactions
  for:
  - notes
- id: "rate"
  call: "0x8eac95b4e4978266d239d9aac72be98fda58463c"
  fn: "platformFeePercentage()(uint256)"
  is: "0"
  says: "the platform fee is 0 at the block"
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
- who: r-8eac95b4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mojito Marketplace (verified, not a proxy): buy is sent by the buyer and checks the seller''s ECDSA
    listing signature, sell is sent by the token owner and checks the buyer''s offer signature, executeAuction checks
    both; no ERC-1271 path; the NFT and payment move straight between the parties. PQ-21, INFORMATIONAL, impact
    liveness, whose users. Kept as not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194,
    details on #209): the signer of a listing or offer never sends the call that checks it (checks buy-caller, sell-caller).
    Corrections by the reader: the author left unfixed out and the refuter agreed; I applied the ruling, narrowed
    title, What happens and action to listing and making offers (an auction buyer may send executeAuction itself
    and vouch, now in ruled out), and added whose users (checks nft-move, pay-pull).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: buy is sent by the buyer and checks the seller's signature, sell is sent by the token owner and checks the buyer's, _verifySignature is a plain ECDSA recover with no ERC-1271 selector in the code, and NFT and payment move straight between the parties. The signer of a listing or offer never sends the transaction that checks it, so unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194); the auction buyer's self-sent case is ruled out in the notes."
  claims: "44864762d74e9e36eedc177c36017240039faa2562c2dbe4375330bd62549381"
- who: "skylenet:T-01a29d9b-b00b-7193-b201-4bfcaa1db707, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy and sell are sent by the counterparty, so the signer cannot vouch; executeAuction may be sent by the buyer itself (auction-caller), whose wallet vouches for its own signature while the seller's still fails; no ERC-1271 path."
  claims: "bb4c62256d8f89084d719fcd9d11619153511cdfda7e477d20a8364350cc1556"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An admin, for some auctions sends the call and earns nothing: the platform fee is 0, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "621e61db679e2dd14503f43376e44a186157d743cae9f36fa143e62598647a07"
related: []
---

## What happens

This marketplace fills listings, offers and auctions on ECDSA signatures, not ERC-1271. In buy and sell the counterparty sends and would lose the trade, so it can call the signer's wallet first. An admin can also close an auction; the platform fee is 0, so there the sender loses nothing.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x8eac95b4e4978266d239d9aac72be98fda58463c#code) needs the ECDSA signer to be the seller in buy, the buyer in sell, and both in executeAuction.
- [buy](https://etherscan.io/address/0x8eac95b4e4978266d239d9aac72be98fda58463c#code) is sent by the buyer and sell by the token owner, neither with its own signature.

## Reviewer notes

### Mechanism

buy (lines 295-435) requires msg.sender to be order.buyer (311) and _verifySignature(order, sellerSignature, order.tokenOwner) (352-355). sell (442-600) requires msg.sender to be order.tokenOwner (474-477) and _verifySignature(order, buyerSignature, order.buyer) (516-519). executeAuction (608-770) is sent by the buyer or the admin (627-630) and checks both the seller's and the buyer's signature (679-688). _verifySignature (922-940) hashes the order fields with the chain id, applies the eth_sign prefix and compares OpenZeppelin ECDSA.recover with the expected party; recover calls ecrecover with all gas and reverts on a zero result. Payment is pulled from the buyer or sent with the call inside the same transaction (_handlePayment, 822-852), and _tokenTransaction (774-814) moves the NFT from the seller to the buyer directly, so the contract escrows neither.  buy, sell and an auction the buyer sends are covered: the sender loses the trade. An admin may send executeAuction too, and the platform fee is 0 at the block, so on that path the signers' wallets have no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a rated issue: each signature is checked in the same call that pays and moves the NFT; nobody acts on it earlier on chain, and recover forwards all gas to the precompile.
- Ruled out: an admin path that lists or fills for a user: the owner and admin (both 0xeda3b6b5009d1656d17d185903af314c3fcb746b, an account without code, nonce 52) can call executeAuction with WETH, which still checks both signatures; the other admin functions only change settings and withdraw ETH.
- Ruled out: a proxy or unused implementation: the address is a plain contract set up by its constructor (owner immutable, settings stored).
- Ruled out: an auction buyer: executeAuction may be sent by the buyer itself (auction-caller), whose wallet can then vouch for its own signature; the seller's signature in it is still another party's (auction-buyer).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: corrected the buyer's auction path: it can send executeAuction itself and vouch, but cannot have the admin close it; the seller's signature still fails once the seller has real code (#4543).
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: an admin, for some auctions sends the call and earns nothing: the platform fee is 0, so it stays no-vouch.
