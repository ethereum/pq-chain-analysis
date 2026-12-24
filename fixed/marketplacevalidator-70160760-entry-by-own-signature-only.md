---
id: marketplacevalidator-70160760-entry-by-own-signature-only
format: 2
title: Solav listings stop selling once the seller's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the counterparty loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70160760482936fabe14932deb00f0e26974bc80'
  name: MarketplaceValidator
  project: solav
  code: verified
  code_url: https://etherscan.io/address/0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea#code
  proxy_of: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5ffcef8288ccafa09e78fa6eaa5a1063bd71a538'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish or cancel listings before moving to real code, or upgrade this validator to accept
  ERC-1271.
evidence_level: source
checks:
- id: order-sig
  source: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  file: contracts/utils/MarketplaceValidator.sol
  line: 178
  has: address signer = ECDSAUpgradeable.recover(digest, order.signature);
  says: the signer of a listing is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: order-check
  source: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  file: contracts/utils/MarketplaceValidator.sol
  line: 228
  has: 'if (admins[signer] ? marketplace == order.seller : signer == order.seller) {'
  says: a listing is valid when its signer is the seller it names, or an admin for the marketplace's own listings
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: ecrecover is called with no gas amount, and an empty answer is an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  has: 1626ba7e
  absent: true
  says: the running code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  has: 20c13b0b
  absent: true
  says: the running code holds no legacy isValidSignature selector
  for:
  - notes
- id: domain
  call: '0x70160760482936fabe14932deb00f0e26974bc80'
  fn: name()(string)
  is: Solav Marketplace
  says: the proxy names itself Solav Marketplace
  for:
  - what
- id: team
  source: '0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  file: contracts/utils/MarketplaceValidator.sol
  line: 25
  has: string public constant name = "Solav Marketplace";
  says: the verified source names the marketplace Solav
  for:
  - project
- id: impl
  storage: '0x70160760482936fabe14932deb00f0e26974bc80'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cea64408bd3a8da438f6bc6ffa7f38a3bc1118ea'
  says: the proxy runs the verified MarketplaceValidator code
  for:
  - action
- id: proxy-admin
  storage: '0x70160760482936fabe14932deb00f0e26974bc80'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000005ffcef8288ccafa09e78fa6eaa5a1063bd71a538'
  says: the proxy's admin contract
  for:
  - action
- id: proxy-admin-owner
  call: '0x5ffcef8288ccafa09e78fa6eaa5a1063bd71a538'
  fn: owner()(address)
  is: '0xC18bA551d878475D3E0da7cAD126225CeFA2BcF3'
  says: the proxy's admin contract has a live owner, who can upgrade the validator
  for:
  - action
- id: owner-eoa
  code: '0xc18ba551d878475d3e0da7cad126225cefa2bcf3'
  is: empty
  says: that owner is an account without code
  for:
  - notes
- id: owner
  call: '0x70160760482936fabe14932deb00f0e26974bc80'
  fn: owner()(address)
  is: '0xC18bA551d878475D3E0da7cAD126225CeFA2BcF3'
  says: the same account owns the validator and can add and remove admins
  for:
  - notes
- id: mkt-uses
  storage: '0x9804e119000f5f3515034f236a234a702be29ed3'
  slot: '0x12f'
  is: '0x00000000000000000000000070160760482936fabe14932deb00f0e26974bc80'
  says: the marketplace stores this proxy as its validator
  for:
  - what
- id: mkt-impl
  storage: '0x9804e119000f5f3515034f236a234a702be29ed3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a4347804e4e4f942baa213c988f816d9f392e6a9'
  says: the marketplace runs the verified Marketplace code cited here
  for:
  - notes
- id: trade-addr
  call: '0x9804e119000f5f3515034f236a234a702be29ed3'
  fn: tradeAddress()(address)
  is: '0xc3CE68Cec39186F5f1ff84526F30a2fEC2c08F69'
  says: the marketplace sends purchases to this trade contract
  for:
  - notes
- id: trade-impl
  storage: '0xc3ce68cec39186f5f1ff84526f30a2fec2c08f69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a044f5ccfdf628bd5b1711bbd21e597343d37da7'
  says: the trade contract runs the verified Trade code cited here
  for:
  - notes
- id: trade-uses
  storage: '0xc3ce68cec39186f5f1ff84526f30a2fec2c08f69'
  slot: '0x12f'
  is: '0x00000000000000000000000070160760482936fabe14932deb00f0e26974bc80'
  says: the trade contract stores this proxy as its validator
  for:
  - what
- id: mkt-open
  call: '0x9804e119000f5f3515034f236a234a702be29ed3'
  fn: paused()(bool)
  is: 'false'
  says: the marketplace is not paused
  for:
  - what
- id: eth-allowed
  call: '0x70160760482936fabe14932deb00f0e26974bc80'
  fn: allowedPaymenTokens(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'true'
  says: ETH is an allowed payment
  for:
  - what
- id: buy-sender
  source: '0xa4347804e4e4f942baa213c988f816d9f392e6a9'
  file: contracts/MarketplaceContract/Marketplace.sol
  lines:
  - 113
  - 125
  has: msg.sender
  says: buy passes its caller to the trade contract as the buyer
  for:
  - evidence-2
  - justification
  - what
- id: bidding-sender
  source: '0xa4347804e4e4f942baa213c988f816d9f392e6a9'
  file: contracts/MarketplaceContract/Marketplace.sol
  line: 188
  has: _auction.highestBidder = msg.sender;
  says: bidding records its caller as the bidder
  for:
  - evidence-2
  - justification
  - what
- id: bidding-validates
  source: '0xa4347804e4e4f942baa213c988f816d9f392e6a9'
  file: contracts/MarketplaceContract/Marketplace.sol
  line: 148
  has: _validate(order, amount);
  says: bidding checks the seller's signed listing in the bidder's call
  for:
  - evidence-2
- id: trade-validates
  source: '0xa044f5ccfdf628bd5b1711bbd21e597343d37da7'
  file: contracts/MarketplaceContract/Trade.sol
  line: 47
  has: _validate(_order, amount);
  says: a purchase checks the seller's signed listing in the buyer's call
  for:
  - evidence-2
  - justification

- id: validate-order
  source: '0xa044f5ccfdf628bd5b1711bbd21e597343d37da7'
  file: contracts/MarketplaceContract/Global/MarketplaceGlobal.sol
  line: 84
  has: require(validator.validateOrder(order), "Invalid Order");
  says: the purchase reverts unless this validator accepts the listing
  for:
  - evidence-2
  - what
- id: cancel
  source: '0xa4347804e4e4f942baa213c988f816d9f392e6a9'
  file: contracts/MarketplaceContract/Marketplace.sol
  lines:
  - 431
  - 436
  has: require(msg.sender == signer, "Not a signer");
  says: a seller cancels its own listing with a direct call that recovers its signature
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code that has not vouched, and still recovers
    an EIP-7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: used
  call: '0x9804e119000f5f3515034f236a234a702be29ed3'
  fn: getCurrentOrderNonce(address)(uint256)
  args:
  - '0x7E320d955Edd36c743129ef39484ba66844a8D0A'
  is: '8'
  says: the marketplace counts 8 used or cancelled listings signed by this seller
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-70160760, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and impact: the card leaves out the end of an auction. claim checks the seller''s signature
    again after the bidder has paid and the NFT is in the marketplace; if the seller took real code meanwhile, the
    highest bidder''s claim reverts. The card should say so, and impact liveness should be funds-locked or be justified.;
    pattern and unfixed: with that path the bidder, not only the signer, can lose; decide PQ-15 against a notice
    by the lane''s rule 4, and third-party against no-vouch by rule 2. (the card was edited after this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: the Solav marketplace''s validator proxy (implementation 0xcea64408): a listing counts only
    when the seller''s ECDSA signature recovers, and the buyer or bidder sends the call that checks it; no ERC-1271.
    Marketplace 0x9804e119 and its trade contract store this proxy and are open. PQ-21 INFORMATIONAL, liveness,
    unfixed no-vouch under the lead''s interim rule (2026-12-21, 15:00 UTC on #209); the proxy''s admin can upgrade.
    The refuter disagreed on three points, settled by the reader: the marketplace''s later re-check in claim (PQ-15)
    concerns the marketplace, which holds the bid, and gets its own row (signature-rechecked|0x9804e119); this card
    says so in its notes; and the sentence on signatures now speaks of a user''s listing, because an admin signs
    the marketplace''s own.'
- who: "reader-188"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: the Solav marketplace's validator proxy (implementation 0xcea64408): a listing counts only when the seller's ECDSA signature recovers, and the bu"
  claims: "d00e3aeed00bf80830d5e6ddd8285de9eb488d0788c1eb19f2ca1d7164825557"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the counterparty sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the counterparty loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "a54992a9b564d66bc17ad68ff67aa60311888599d1b3bda2239e8807968b9814"

related: []
---

## What happens

This contract checks listings for the Solav NFT marketplace, which is open. A listing counts only with the seller's ECDSA signature, and a bid checks it in the bidder's or buyer's call. Whoever sends it loses the purchase, bid or sale if it fails, so it can call the signer's wallet first.

## Evidence

- [validateOrder](https://etherscan.io/address/0xcea64408bd3a8da438f6bc6ffa7f38a3bc1118ea#code) recovers the signer of a listing with ECDSA and compares it with the seller the listing names.
- The marketplace's [buy and bidding](https://etherscan.io/address/0xa4347804e4e4f942baa213c988f816d9f392e6a9#code) take their caller as the buyer or bidder, and the seller's signature is checked in that call.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) stops recovering an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The proxy runs MarketplaceValidator 0xcea64408. The marketplace 0x9804e119 and its trade contract 0xc3ce68ce both store this proxy as their validator. A buyer calls Marketplace.buy (113-125), which passes msg.sender to Trade.buy; Trade.buy (47) calls _validate (MarketplaceGlobal 78-86), which calls _verifyOrderSig and validateOrder here. A bidder calls Marketplace.bidding (140-148), which runs the same _validate. validateOrder (218-231) recovers the signer and accepts when it equals order.seller, or, for an admin's signature, when order.seller is the marketplace. An empty recovery reverts in the ECDSA library. At the block the marketplace is not paused and ETH is an allowed payment token, so the guards leave ETH listings live. acceptOffer is sent by the seller (209-218) and checks the buyer's signed bid as well (Trade 87-88), so there the buyer is the signer who does not send; it is not payable and needs a paid amount above zero, so it needs an allowed ERC-20. The buyer, bidder or seller sends the call and loses by it (the purchase, bid or sale fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: neither isValidSignature selector is in the implementation (no-1271, no-1271-legacy).
- Ruled out: A listing without a signature: buy, bidding and acceptOffer in the marketplace all check the signed order, and no function records a listing by a direct call.
- Ruled out: An unused address: the marketplace and the trade contract both store this proxy as validator (mkt-uses, trade-uses), and the marketplace has counted 8 used or cancelled listings of one seller (used).
- Ruled out: A closed path: the marketplace is not paused and address zero, which stands for ETH, is an allowed payment token. WETH, USDT and USDC are not allowed; other ERC-20s were not listed.
- Ruled out: The admin keys (PQ-17): a signature by an admin counts for listings whose seller is the marketplace; the owner, an account without code, adds and removes admins by a direct call, so such a key can be replaced.
- Ruled out: A signature checked again later (PQ-15): the marketplace's claim recovers the seller's listing signature again after an auction; the marketplace 0x9804e119, which holds the bid and NFT, has its own row. This card covers new sales and stays liveness.
- Ruled out: Fixed gas (PQ-14): the library calls ecrecover without a gas amount.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
