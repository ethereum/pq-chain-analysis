---
id: kudoemarketplacev1-59de49fe-entry-by-own-signature-only
format: 2
title: Kudoe sellers whose accounts take real code can no longer list NFTs for sale
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  name: KudoeMarketplaceV1
  project: kudoe
  code: verified
  code_url: https://etherscan.io/address/0x59de49fe37dc09c8f166c3050633363c3ae0ba0e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef07262ccc19e4321166c3df0ccd5999537e9ec5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers to keep an account without real code for listing NFTs here, before they migrate.
evidence_level: source
checks:
- id: recover
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  line: 774
  has: return ecrecover(hash, v, r, s);
  says: verifySignature returns the bare ecrecover result, with no other way to ask the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller-match
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  line: 552
  has: require(verifySignature(params.signature[0],hashStruct,eip712DomainHash) == params.seller
  says: buy() requires the address recovered from the listing signature to equal the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-seller
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  line: 549
  has: require(params.seller != msg.sender
  says: buy() refuses a call sent by the seller, so someone else has to send it
  for:
  - evidence-2
  - what
  - justification

- id: sweep
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  lines:
  - 577
  - 584
  has: buy(
  says: 'sweep() is the other way to buy: it runs buy() for each item with the same sender and the same checks'
  for:
  - what
- id: buyer-pays
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  lines:
  - 618
  - 625
  has: msg.sender,
  says: the sender of buy() pays, and the price less fees goes to the seller
  for:
  - evidence-2
  - what
  - whose
  - justification

- id: buyer-gets
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  line: 563
  has: IERC721(params.erc721).transferFrom(params.seller,msg.sender,params.tokenId);
  says: a listed NFT moves straight from the seller's account to the sender of buy() at the sale
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: buyer-mint
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  line: 557
  has: MintingContract.safeMint(msg.sender,params.uri);
  says: a listing of a not yet minted NFT mints it to the sender of buy()
  for:
  - evidence-2
  - what
- id: guards
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  lines:
  - 547
  - 553
  has: == signerWallet
  says: buy() checks the listing's state, its end time, the sender and two signatures; it has no pause switch
  for:
  - evidence-3
- id: signer-set
  call: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  fn: signerWallet()(address)
  is: '0xbf0ffa8e6c4d86ea6caebca3b225ae34252eef71'
  says: the marketplace's second signing key is set
  for:
  - evidence-3
- id: signer-eoa
  code: '0xbf0ffa8e6c4d86ea6caebca3b225ae34252eef71'
  is: empty
  says: the second signing key is an account without code
  for:
  - notes
- id: signer-setter
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  lines:
  - 677
  - 679
  has: signerWallet = _newAddress;
  says: the owner replaces the second signing key by a direct call
  for:
  - notes
- id: owner
  call: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  fn: owner()(address)
  is: '0xef07262ccc19e4321166c3df0ccd5999537e9ec5'
  says: the owner is set
  for:
  - notes
- id: owner-live
  nonce: '0xef07262ccc19e4321166c3df0ccd5999537e9ec5'
  min: 27
  says: the owner account has sent transactions
  for:
  - notes
- id: nft-set
  call: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  fn: MintingContract()(address)
  is: '0xf69fb894c4ae27ead248a75bb9dd14a4761d2ed8'
  says: the marketplace mints on this NFT contract
  for:
  - evidence-3
- id: nft-owner
  call: '0xf69fb894c4ae27ead248a75bb9dd14a4761d2ed8'
  fn: owner()(address)
  is: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  says: the marketplace owns that NFT contract
  for:
  - evidence-3
- id: nft-name
  call: '0xf69fb894c4ae27ead248a75bb9dd14a4761d2ed8'
  fn: name()(string)
  is: KudoeNFT
  says: the NFT contract the marketplace owns is named KudoeNFT
  for:
  - evidence-3
  - project
- id: project
  source: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  file: KudoeMarketplaceV1.sol
  line: 457
  has: contract KudoeMarketplaceV1
  says: the verified source names the marketplace Kudoe
  for:
  - project
  - what
- id: no-1271
  bytecode: '0x59de49fe37dc09c8f166c3050633363c3ae0ba0e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59de49fe, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''a listed NFT stays in that account until it is sold'' is false for a supported
    kind of listing. With tokenType 0 (lines 556-558) no NFT exists before the sale: buy() mints it to the buyer,
    so nothing is in the seller''s account. The author''s own check buyer-mint shows it. It should say, for example:
    ''Affects a seller who moves its account to real code; NFTs already in that account stay there.'' (the card
    was edited after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KudoeMarketplaceV1: buy recovers the seller''s listing signature and refuses the seller as sender.
    PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The second signing key is replaced
    by the owner''s direct call: covered, no row. Correction by the reader on the refuter''s objection: the justification
    no longer says a listed NFT stays in the seller''s account, since one kind of listing mints the NFT at the sale.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. KudoeMarketplaceV1: buy recovers the seller's listing signature and refuses the seller as sender. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead"
  claims: "d0adca4031b142fe9442f9629232bd620746dc9115e808f1add5e308383cee43"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "df1e1ad25deb5fd6576c1147bd8c13f6bc3c3248bdd140ccb9994c876753dd90"

related: []
---

## What happens

Kudoe's marketplace sells an NFT when a buyer submits a listing the seller signed with ECDSA. The buyer sends the sale and loses it if the seller's signature fails, so it can call the seller's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x59de49fe37dc09c8f166c3050633363c3ae0ba0e#code) requires the address recovered from the listing signature to be the seller.
- [buy](https://etherscan.io/address/0x59de49fe37dc09c8f166c3050633363c3ae0ba0e#code) refuses the seller as sender; whoever sends it pays and receives the NFT.
- Sales are open: the marketplace's own signing key is set and it owns the [KudoeNFT contract](https://etherscan.io/address/0xf69fb894c4ae27ead248a75bb9dd14a4761d2ed8).

## Reviewer notes

### Mechanism

buy (KudoeMarketplaceV1.sol 541-574) hashes the listing as EIP-712 data and calls verifySignature (752-775, a bare ecrecover) twice: signature[0] must recover to params.seller (552) and signature[1] to signerWallet (553). It then pulls the price from msg.sender to the collaborators, the seller and escrow (594-637), and mints the NFT to msg.sender (tokenType 0) or moves it from the seller to msg.sender. sweep (577-584) loops over buy. Line 549 refuses params.seller as msg.sender, so the seller cannot send the call that checks its own signature. No function stores a listing for its caller, so a signature is the way to list. The buyer sends the call and loses by it (the sale fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The signed path is live by the guards: signerWallet is set, MintingContract is set and owned by this contract, and buy has no pause. Whether the holder of signerWallet still signs listings is off chain and not known.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: verifySignature (752-775) only calls ecrecover, and the ERC-1271 selector is absent.
- Ruled out: a direct call that lists: the state-changing functions are buy, sweep, cancelListing and owner-only setters and withdrawals; none records a listing for its caller.
- Ruled out: the second signing key (signerWallet, line 553) as the root issue: the owner, a live account, replaces it by a direct call to changeSignerWallet (677-679).
- Ruled out: cancelListing (641-650) as a loss: the caller must be the recovered signer, so the seller sends that call itself.
- Ruled out: a signature rechecked after another party relied on it: the buyer pays in the same call that checks the listing.
- Ruled out: funds locked here: a sale moves the price and the NFT directly between the parties, and the tool reads no ETH and no priced token at this address.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all available gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
