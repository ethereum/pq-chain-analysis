---
id: fndnftmarket-1578da82-signed-shortcut-lost
format: 2
title: Uninitialized FNDNFTMarket sellers lose private-sale signatures with real code
status: confirmed
severity: INFORMATIONAL
justification: An account with real code loses the signed private-sale shortcut; setBuyPrice and acceptOffer are
  direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  name: FNDNFTMarket
  code: verified
  code_url: https://etherscan.io/address/0x1578da82a22f758fe4094dd7513e783c62a50c62#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sellers whose accounts take real code to list with setBuyPrice or acceptOffer; buyFromPrivateSaleFor
  stops working for them.
evidence_level: source
checks:
- id: impl-code
  code: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  is: contract
  bytes: 21784
  says: the address holds the 21,784-byte FNDNFTMarket code at the block
  for:
  - what
- id: init-slot
  storage: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  slot: '0x0'
  is: '0x0'
  says: 'storage slot 0 is zero: the Initializable flags are unset at this address'
  for:
  - evidence-3
  - what
- id: init-open
  call: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  data: '0x8129fc1c'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'initialize() succeeds from an arbitrary address at the block: anyone can still set this contract up here'
  for:
  - evidence-3
  - what
- id: init-fn
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/FNDNFTMarket.sol
  line: 110
  has: function initialize() external initializer {
  says: initialize() is external and guarded only by the one-time initializer modifier
  for:
  - evidence-3
  - what
- id: init-flag
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 39
  - 44
  has: bool private _initialized;
  says: Initializable declares _initialized first, packed in slot 0
  for:
  - notes
- id: init-counter
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketAuction.sol
  lines:
  - 15
  - 23
  has: nextAuctionId = 1;
  says: initialize() sets the auction counter to 1 in the contract's own storage
  for:
  - what
- id: impl-counter
  storage: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  slot: '0x138d'
  is: '0x0'
  says: 'the auction counter at slot 5,005 is zero at this address: initialize() has not run here'
  for:
  - what
- id: proxy-then
  storage: '0xcda72070e455bb31c7690a170224ce43623d0b6f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001578da82a22f758fe4094dd7513e783c62a50c62'
  at: 14620000
  says: the market proxy's EIP-1967 implementation slot held this address at block 14,620,000
  for:
  - notes
- id: proxy-now
  storage: '0xcda72070e455bb31c7690a170224ce43623d0b6f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000060d0a9f06b4cd5ac1cc3824f7dad156693dbd328'
  says: the market proxy's EIP-1967 implementation slot names 0x60d0... at the block, not this address
  for:
  - notes
- id: proxy-code
  code: '0x60d0a9f06b4cd5ac1cc3824f7dad156693dbd328'
  is: contract
  bytes: 20565
  says: the proxy's current implementation runs 20,565 bytes of different code
  for:
  - notes
- id: proxy-counter
  storage: '0xcda72070e455bb31c7690a170224ce43623d0b6f'
  slot: '0x138d'
  is: 398121
  says: the same auction counter slot holds 398,121 in the proxy, the initialized market
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  is: 0
  says: the address holds 0 ETH at the block
  for:
  - notes
- id: ctor-proxy
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketPrivateSale.sol
  lines:
  - 76
  - 89
  has: constructor(address marketProxyAddress)
  says: the constructor builds the EIP-712 domain with the proxy address, so the immutables are set at deployment
  for:
  - notes
- id: buy-entry
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketPrivateSale.sol
  line: 133
  has: function buyFromPrivateSaleFor(
  says: buyFromPrivateSaleFor is the external signed private-sale entry point
  for:
  - evidence-1
  - what
- id: sig-seller
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketPrivateSale.sol
  line: 174
  has: address payable seller = payable(IERC721(nftContract).ownerOf(tokenId));
  says: the expected signer is the NFT's current owner
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketPrivateSale.sol
  line: 193
  has: if (digest.recover(v, r, s) != seller) {
  says: buyFromPrivateSaleFor recovers the seller's ECDSA signature and compares it with the NFT owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-buyprice
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketBuyPrice.sol
  line: 168
  has: function setBuyPrice(
  says: setBuyPrice is a direct call by the seller that lists an NFT at a buy price
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-offer
  source: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  file: contracts/mixins/NFTMarketOffer.sol
  line: 121
  has: function acceptOffer(
  says: acceptOffer is a direct call by the seller that accepts an offer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x1578da82a22f758fe4094dd7513e783c62a50c62'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1578da82-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the address is not locked out — FNDNFTMarket.initialize() is external and unrestricted
    and succeeds from any address at block 26,438,999 (slot 0 is 0, eth_call 0x8129fc1c returns 0x), so anyone can
    set the contract up here (nextAuctionId = 1; the immutables and the EIP-712 domain built with the proxy address
    are already in the code) and the seller-signed private sale buyFromPrivateSaleFor beside the direct calls setBuyPrice
    and acceptOffer then runs at this address; the row should be a (the card was edited after this answer)'
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Converted from removal to a dormant PQ-19 INFORMATIONAL notice after the second refuter showed
    FNDNFTMarket.initialize() succeeds from any address at the block (slot 0 zero, initializer open, sets nextAuctionId
    = 1) and buyFromPrivateSaleFor does not require initialized state: the implementation at this address is uninitialized
    and anyone can initialize it. buyFromPrivateSaleFor recovers the seller with ecrecover and compares it to the
    NFT owner, with no ERC-1271 path; direct setBuyPrice and acceptOffer stay open; a seller with real code loses
    the signed path, an EIP-7702 delegation still works. The proxy 0xcda72070... now runs a different implementation.
    Fix: tell sellers whose accounts take real code to list with setBuyPrice or acceptOffer. Objection resolved
    by writing the notice the refuter described.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 21 checks reproduce at block 26438999. The implementation is uninitialized with an open initializer (slot 0 zero, initialize() eth_call succeeds from 0xdead, nextAuctionId zero), buyFromPrivateSaleFor recovers the seller with ecrecover and compares to the NFT owner with no ERC-1271 selector, and setBuyPrice and acceptOffer are direct seller calls; PQ-19 INFORMATIONAL notice with dormancy stated is correct."
  claims: "3b0b1304bb95968ac5732888f68753bbb8166a23f45a32fd8b5c853441122b76"
related: []
---

## What happens

This FNDNFTMarket implementation is uninitialized; anyone can initialize it. A seller sells by ECDSA signature through buyFromPrivateSaleFor, or directly with setBuyPrice or acceptOffer. A seller with real code loses the signed path but keeps the direct calls; an EIP-7702 delegation still works.

## Evidence

- buyFromPrivateSaleFor in the [verified source](https://etherscan.io/address/0x1578da82a22f758fe4094dd7513e783c62a50c62#code) recovers the seller with ecrecover and requires it to equal the NFT's owner.
- [setBuyPrice](https://etherscan.io/address/0x1578da82a22f758fe4094dd7513e783c62a50c62#code) and [acceptOffer](https://etherscan.io/address/0x1578da82a22f758fe4094dd7513e783c62a50c62#code) are direct seller calls with no signature.
- [initialize](https://etherscan.io/address/0x1578da82a22f758fe4094dd7513e783c62a50c62#code) succeeds from an arbitrary address: the implementation is uninitialized and open.

## Reviewer notes

### Mechanism

buyFromPrivateSaleFor (NFTMarketPrivateSale.sol lines 133-214) builds the EIP-712 digest with the DOMAIN_SEPARATOR built in the constructor from the proxy address (lines 76-89), recovers the signer with ECDSA.recover (ECDSA.sol line 169, ecrecover) and reverts unless it equals the NFT's current owner (lines 174, 193). It calls no ERC-1271. The direct alternatives are setBuyPrice (NFTMarketBuyPrice.sol lines 168-203), which escrows the NFT and records msg.sender as seller, and acceptOffer (NFTMarketOffer.sol line 121), both called by the seller with no signature. FNDNFTMarket.initialize (FNDNFTMarket.sol line 110) is external with the one-time initializer modifier; slot 0 (Initializable's _initialized) is zero and a call from an arbitrary address succeeds at the block, setting nextAuctionId to 1 (NFTMarketAuction.sol lines 21-23), so the implementation is uninitialized and anyone can set it up here. It holds 0 ETH. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so buyFromPrivateSaleFor reverts for a seller whose account takes real code while setBuyPrice and acceptOffer stay open. The proxy 0xcda72070e455bb31c7690a170224ce43623d0b6f held this implementation at block 14,620,000 and now names 0x60d0a9f06b4cd5ac1cc3824f7dad156693dbd328 (20,565 bytes of different code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for sellers with code: buyFromPrivateSaleFor calls no ERC-1271, and neither isValidSignature selector is in the runtime code (checks no-1271, no-1271-legacy).
- Ruled out: A fixed gas cap on the way to ecrecover: the code uses the ECDSA library's ecrecover, which forwards the remaining gas; no literal gas amount is set.
- Ruled out: A failure with nobody migrating: no fixed gas amount, and the dossier holds no replay; the change bites only when a seller's account takes real code.
- Ruled out: A signature checked again after others relied on it: buyFromPrivateSaleFor verifies and consumes the signature in the same call (privateSaleInvalidated set at line 180).
- Ruled out: A closed path: initialize() succeeds from an arbitrary address at the block, so the contract can still be set up here; it is dormant, not closed.
- Ruled out: A copy in use: the proxy 0xcda72070e455bb31c7690a170224ce43623d0b6f now names 0x60d0a9f06b4cd5ac1cc3824f7dad156693dbd328 (20,565 bytes of different code), and the study's scan lists no proxy or clone running this code at the block.
- Ruled out: The implementation's own holdings: 0 ETH at the block (check eth-zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
