---
id: bullieversemarketplace-7b93af38-entry-by-own-signature-only
format: 2
title: Bullieverse sellers whose accounts take real code can no longer sell here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  name: BullieverseMarketPlace
  project: bullieverse
  code: verified
  code_url: https://etherscan.io/address/0x7b93af38ec7ffd483ab725a56fb3130e7e346100#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbecca544da77c293e1017a621da5f44374500317'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers that buyers cannot fill their signed orders here once their account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  line: 220
  has: ECDSA.recover(digest, signature);
  says: the order's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: compare
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  line: 221
  has: return recoveredAddress == buyOrder.seller;
  says: the recovered address must be the seller named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  lines:
  - 176
  - 179
  has: _validateSellerSignature(buyOrder, signature),
  says: fillOrder reverts unless the seller's signature is valid
  for:
  - action
  - evidence-2
  - what
  - justification

- id: sender
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  lines:
  - 134
  - 150
  has: whenNotPaused
  says: 'fillOrder is external with no caller gate: whoever buys sends it'
  for:
  - what
  - justification

- id: buyer
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  lines:
  - 285
  - 292
  has: msg.sender,
  says: the NFT goes from the named seller to the caller of fillOrder, so the buyer is the sender
  for:
  - evidence-2
  - what
  - justification

- id: move721
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  line: 386
  has: erc721.safeTransferFrom(seller, buyer, tokenId);
  says: an ERC-721 moves from the seller's own wallet only inside the sale
  for:
  - evidence-2
  - justification
- id: move1155
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  line: 400
  has: erc1155.safeTransferFrom(seller, buyer, tokenId, quantity, "");
  says: an ERC-1155 moves from the seller's own wallet only inside the sale
  for:
  - evidence-2
  - justification
- id: cancel
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  lines:
  - 435
  - 442
  has: msg.sender,
  says: cancelAllPreviousListing cancels the caller's own orders for a token, with no signature
  for:
  - notes
- id: precompile
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the built-in ecrecover with no fixed gas
  for:
  - what
- id: no1271
  bytecode: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector is nowhere in the code
  for:
  - action
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is nowhere in the code
  for:
  - evidence-1
  - what
- id: open
  call: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  fn: paused()(bool)
  is: false
  says: the marketplace is not paused at the block
  for:
  - evidence-3
- id: registry
  storage: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  slot: '0x3'
  is: '0x000000000000000000000000a86280737765a9af5da421110e5a32d6a12ee690'
  says: the cancellation registry fillOrder asks is set
  for:
  - evidence-3
- id: registrant
  call: '0xa86280737765a9af5da421110e5a32d6a12ee690'
  data: '0x083d089d000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  is: 0x
  says: the cancellation registry accepts this marketplace's call, which a sale of an ERC-721 needs
  for:
  - evidence-3
- id: name
  source: '0x7b93af38ec7ffd483ab725a56fb3130e7e346100'
  file: contracts/MarketPlace.sol
  line: 64
  has: keccak256(bytes("Bullieverse"))
  says: the signing domain in the verified source names Bullieverse
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b93af38, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bullieverse marketplace; PQ-21, INFORMATIONAL. A seller sells only through an ECDSA-signed order
    that the buyer submits; it can still cancel by a direct call. unfixed: no-vouch under the ruling of 2026-12-21
    on #209: the signer is the one who loses, and someone else sends the checking call. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillOrder needs ECDSA.recover to equal the seller (MarketPlace.sol 176-179, 220-221) and sends the NFT to the caller; not paused, and the registry accepts this marketplace but refuses another caller."
  claims: "736ca61456b8c8f5bc5f25f6e302be51d13822a715d4f5a51fac41c32d7b3c4b"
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
  claims: "619e9df2b30edbfff1b690f616ebc08a427f87533dcab58bf18a446563960dfd"

related: []
---

## What happens

Bullieverse's marketplace sells an NFT when a buyer submits an order the seller signed with ECDSA. The buyer sends the sale and loses it if the seller's signature fails, so it can call the seller's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSellerSignature](https://etherscan.io/address/0x7b93af38ec7ffd483ab725a56fb3130e7e346100#code) requires the ECDSA-recovered address to equal the seller; the code has no ERC-1271 path.
- [fillOrder](https://etherscan.io/address/0x7b93af38ec7ffd483ab725a56fb3130e7e346100#code) checks that signature, then moves the NFT from the seller to the caller.
- The [marketplace](https://etherscan.io/address/0x7b93af38ec7ffd483ab725a56fb3130e7e346100#code) is not paused at the block, and its cancellation registry accepts its calls.

## Reviewer notes

### Mechanism

fillOrder (MarketPlace.sol from line 134, whenNotPaused, with no caller restriction) builds the order with the seller argument and requires _validateSellerSignature: OpenZeppelin ECDSA.recover over the EIP-712 digest (line 220) must equal the seller (line 221). It then checks the seller's cancellation block in the registry and moves the NFT from the seller to msg.sender, who pays the seller in ETH or an approved ERC-20. No function lists an NFT by a direct call, so a signed order is how a seller sells here. Under EIP-8151 alone a seller with real code recovers to nothing and ECDSA.recover reverts. The buyer sends the call and loses by it (the purchase fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The owner can pause, set the registries, wallets and fees; none of these changes the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for sellers: neither isValidSignature selector is in the code, and the validation only calls ECDSA.recover.
- Ruled out: a direct way to sell: the external functions are fillOrder, two cancel functions and owner settings; none lists an NFT for its caller.
- Ruled out: a signature relied on earlier and checked later: the buyer pays in the same call that checks the signature, and the seller can cancel by a direct call.
- Ruled out: a closed path: not paused, both registries set, and the cancellation registry accepts this marketplace's call at the block. WETH, USDC and USDT are not approved payment tokens at the block; ETH needs no approval.
- Ruled out: a fixed gas amount: the library uses the built-in ecrecover, which forwards the remaining gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
