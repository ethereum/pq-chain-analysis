---
id: pixlnft-56b43114-entry-by-own-signature-only
format: 2
title: Pix.ls offer makers cannot trade by signature once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  name: PixlNFT
  project: pix-ls
  code: verified
  code_url: https://etherscan.io/address/0x56b4311450f6ae2a43450f5c8ee57d799028f88e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: If you open the market, tell makers to finish or cancel their offers before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 122
  has: return ecrecover(geth_modified_hash, v, r, s);
  says: signerOfHash returns what ecrecover recovers, with no other way to check a signer
  for:
  - evidence-1
  - what
- id: maker
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 211
  - 214
  has: require(offer.maker==_signer, "maker not signer");
  says: an offer counts when the recovered signer is the maker named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: accept
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 267
  - 274
  has: bytes32 _offer_hash = _getValidOfferHash(offer, signature, true, true, msg.value);
  says: acceptOffer checks the maker's signature in the call that fills the offer
  for:
  - evidence-2
  - what
- id: not-maker
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 228
  has: require(caller!=offer.maker, "caller is the maker");
  says: the maker cannot send the call that fills its own offer
  for:
  - evidence-2
  - justification
  - what
- id: taker
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 231
  has: require(caller==offer.taker || offer.taker==address(0), "caller not the taker");
  says: the sender is the named taker, or any other account when none is named
  for:
  - evidence-2
  - justification
  - what
- id: move
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 284
  - 291
  has: _safeTransfer(offer.maker, caller, offer.makerIds[i], "");
  says: filling an offer moves the maker's tokens from its own wallet to the sender
  for:
  - evidence-2
  - whose
  - justification

- id: pay
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 317
  - 318
  has: (bool success, ) = offer.maker.call{value:_earned}("");
  says: the sender's ETH, less the market fee, goes to the maker
  for:
  - whose
  - justification

- id: cancel
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 246
  - 254
  has: require(caller == offer.maker || caller == owner(), "caller not maker or contract owner");
  says: the maker, or the contract owner, cancels an offer by a direct call without a signature
  for:
  - action
- id: pause-gate
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 225
  has: require(!marketPaused, "marketplace paused");
  says: no offer can be filled while the market is paused
  for:
  - evidence-3
  - what
- id: paused
  call: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  fn: marketPaused()(bool)
  is: true
  says: the market is paused at the block
  for:
  - action
  - evidence-3
  - what
- id: pause-set
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 86
  - 88
  has: function pauseMarket(bool pauseTrading) external onlyOwner {
  says: the contract owner pauses and reopens the market
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  fn: owner()(address)
  is: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
  says: the owner is set at the block
  for:
  - what
- id: reopen
  call: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  fn: pauseMarket(bool)()
  args:
  - false
  from: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
  is: 0x
  says: the owner's call to reopen the market succeeds at the block
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
  min: 760
  says: the owner account has sent 760 transactions
  for:
  - notes
- id: owner-eoa
  code: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: witness
  storage: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  slot: '0x10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no market witness is set, so no second signature is asked
  for:
  - notes
- id: mint
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/PixlNFT.sol
  line: 109
  has: require(_mintMarshal == signerOfHash(_mint_hash, marshalSignature), "bad mint details");
  says: minting checks a different key, the stored mint marshal
  for:
  - notes
- id: mint-set
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/PixlNFT.sol
  lines:
  - 43
  - 45
  has: _mintMarshal = newMarshal;
  says: the owner replaces the mint marshal by a direct call
  for:
  - notes
- id: marshal
  storage: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  slot: '0x12'
  is: '0x000000000000000000000000beef050f8156e2a31a8cde8c8e13fa38c5a5f726'
  says: the mint marshal is set at the block
  for:
  - notes
- id: supply
  call: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  fn: totalSupply()(uint256)
  is: 119
  says: 119 tokens exist at the block
  for:
  - notes
- id: f4-metadata
  bytecode: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  has: '0xa2646970667358221220f4c879b769c857d9449e84a25982c3acd7389f14a2f8f1318e231cad9f'
  says: the one delegate-call byte the code shows is part of the compiler's metadata hash, not an instruction
  for:
  - upgradeable
- id: no-impl
  storage: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no proxy implementation is set
  for:
  - upgradeable
- id: plain
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/PixlNFT.sol
  line: 24
  has: contract PixlNFT is ERC721Tradeable
  says: the address runs this contract itself, which has no upgrade function
  for:
  - upgradeable
- id: site
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/PixlNFT.sol
  line: 4
  has: https://pix.ls
  says: the verified source names the project's site, pix.ls
  for:
  - project
- id: starts-paused
  source: '0x56b4311450f6ae2a43450f5c8ee57d799028f88e'
  file: /F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  has: marketPaused = true;
  says: the constructor deploys the market already paused
  lines:
  - 33
  - 38
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56b43114, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4: ''its owner can reopen it'' says the market was open before. The constructor deploys
    it paused and no check shows it was ever opened. Say: ''The market is paused, as it was at deployment; its owner
    can open it.''; what-1: ''Traders sign offers that a taker fills'' states use that no check shows, and no fill
    is possible now. Say what the contract allows: ''While the market is open, token owners can sign offers for
    a taker to fill.''; action: ''If the market reopens'' has the same unbacked premise.  (the card was edited after
    this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PixlNFT: a taker fills an offer that recovers to its maker, and the maker is refused as sender. PQ-21
    INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The mint marshal is a key the owner
    replaces by a direct call: covered, no row. Corrections by the reader on the refuter''s three wording objections:
    the market was deployed paused and nothing shows it ever opened, so the card says ''open'', not ''reopen''.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. PixlNFT: a taker fills an offer that recovers to its maker, and the maker is refused as sender. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead's"
  claims: "630472118e1e6c6a11401c39f7ae5fe1910a7bf8726593a18ef7c55983ff5095"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "ac0fd3315aecc582602166f03e759b938193b59591b9c4df1e044488e23b1aa8"

related: []
---

## What happens

While its market is open, owners of these NFTs can sign offers for a taker to fill. The taker sends the fill and loses it if the maker's signature fails, so it can call the maker's wallet first. The market is paused, as at deployment; its owner can open it.

## Evidence

- [signerOfHash](https://etherscan.io/address/0x56b4311450f6ae2a43450f5c8ee57d799028f88e#code) recovers with ecrecover, and the result must equal the offer's maker.
- [acceptOffer](https://etherscan.io/address/0x56b4311450f6ae2a43450f5c8ee57d799028f88e#code) refuses the maker as caller; the taker sends it and receives the tokens.
- [marketPaused](https://etherscan.io/address/0x56b4311450f6ae2a43450f5c8ee57d799028f88e#readContract) is true, which stops fills; the owner can switch it with pauseMarket.

## Reviewer notes

### Mechanism

acceptOffer (ERC721Tradeable.sol 267-322) calls _getValidOfferHash (207-238): signerOfHash (102-123) recovers the maker's eth-signed offer hash with ecrecover and line 214 requires offer.maker to equal it. Line 228 refuses the maker as caller and line 231 wants the named taker, or anyone if none is named. The maker's tokens then move from its wallet to the caller and the ETH, less the fee, goes to the maker. No function lists an offer by a direct call. Under EIP-8151 alone a maker whose account has real code no longer recovers, so its offers revert; an EIP-7702 delegation still recovers. The taker sends the call and loses by it (the fill fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Such a user can still fill another account's offer as taker, cancel its own offers (246-257) and transfer its tokens. At the block the signed path is dormant: marketPaused is true, and pauseMarket(false) from the owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for makers: signerOfHash (102-123) only calls ecrecover.
- Ruled out: a direct call that lists an offer: the source has none; cancelOffer (246-257) only voids one.
- Ruled out: path closed for good: the market is paused, but the owner, a live account without code, can reopen it.
- Ruled out: a signature another party already acted on: the taker pays in the same call that checks it, and the maker can cancel before that.
- Ruled out: a second signature: the market witness is unset at the block (storage slot 16).
- Ruled out: the mint path, a separate issue: mint checks a stored mint marshal, which the owner replaces with setMintMarshal; it is set at the block and is not covered by this card.
- Ruled out: tokens of this collection held by the contract: _beforeTokenTransfer refuses transfers to the contract itself.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
