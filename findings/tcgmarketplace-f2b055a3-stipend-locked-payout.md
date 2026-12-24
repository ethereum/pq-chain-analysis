---
id: tcgmarketplace-f2b055a3-stipend-locked-payout
format: 2
title: 'One bidder''s code keeps a TCGMarketplace seller from closing its auction'
status: confirmed
severity: INFORMATIONAL
justification: 'Closing or cancelling an auction refunds all losing bidders by transfer; one coded bidder makes it revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf2b055a357d9a185b9466b220042e96603525484"
  name: "TCGMarketplace"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf2b055a357d9a185b9466b220042e96603525484#code
  proxy_of: "0xf0f3fff2538f96c0f8db5008c9e5b3a4fdcfb402"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa4ee9b74f7c2a7eef4e36afc4efd98ebc997ced3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Refund with call, or let losing bidders claim after the close; until then a coded bidder has to claim its own bid.'
evidence_level: source
checks:
- id: record
  source: '0xf0f3fff2538f96c0f8db5008c9e5b3a4fdcfb402'
  file: contracts/marketplace/Marketplace.sol
  line: 1011
  has: '_auctionBidders[_listingId].add(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xf0f3fff2538f96c0f8db5008c9e5b3a4fdcfb402'
  file: contracts/marketplace/Marketplace.sol
  line: 1325
  has: 'payable(bidder).transfer(bidAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: impl
  storage: '0xf2b055a357d9a185b9466b220042e96603525484'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0f3fff2538f96c0f8db5008c9e5b3a4fdcfb402'
  says: 'the proxy runs implementation 0xf0f3fff2'
  for: [what, evidence-1, notes]
- id: sale
  tx: '0x872129ad27f3cfd45fc3d703330a1338da3e6b3563454a495092a384b3536955'
  to: '0xf2b055a357d9a185b9466b220042e96603525484'
  ok: true
  says: 'a sale that paid its seller in ETH, in block 25,376,266'
  for: [evidence-2]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf2b055a357d9a185b9466b220042e96603525484']
  is: 0
  says: 'the contract holds 0 ETH'
  for: [evidence-2, whose, notes]
- id: eth-allowed
  call: "0xf2b055a357d9a185b9466b220042e96603525484"
  fn: allowNativeToken()(bool)
  is: true
  says: "sellers can price a listing in ETH at the block"
  for: [what, evidence-2, notes]
- id: eth-auction
  call: "0xf2b055a357d9a185b9466b220042e96603525484"
  fn: getListing(bytes32)((bytes32,uint256,address,uint256,uint256,address,address,uint8,uint64))
  args: ["0xcc27cb2efdf7666285516f02f403da9a0f9c60a848ac78b24f0e9c3be719ba9d"]
  at: 25293501
  is: ["0xcc27cb2efdf7666285516f02f403da9a0f9c60a848ac78b24f0e9c3be719ba9d", 39767, "0x6898e4394abfd96a3d8044dc2f0b5d38dd03ef05", 1, 5000000000000000000, "0x0000000000000000000000000000000000000000", "0x91511123e59a9095f5c3c67a03ea5f266385fcce", 1, 1783764287]
  says: "an auction (type 1) priced in ETH (payment token zero) was listed in block 25,293,501"
  for: [evidence-2, notes]
- id: eth-auction-tx
  tx: "0x577ab2402b35c3cb5b40cdd828056ae515ed5a0821e943cd8dceffdc55977c84"
  to: "0xf2b055a357d9a185b9466b220042e96603525484"
  ok: true
  says: "the transaction that listed it"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29dd2-117d-7322-92a0-00fc0653b705, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified _refundBiddersExcept pays every losing ETH bidder by transfer in one loop, so one coded bidder reverts the close; an ETH auction exists and none had a bid."
  claims: "61fed8226208f3e15035781ca096597f441b5b987b32d855bf4a6ab35ab07c0a"
related: []
---

## What happens

TCGMarketplace refunds an auction's losing bidders with transfer when the seller or a manager closes or cancels it. If one bidder's account has code that can't take the 2,300-gas stipend, that call reverts, and the seller can't be paid or get its token back while that bid is still there.

## Evidence

- [_refundBiddersExcept](https://etherscan.io/address/0xf0f3fff2538f96c0f8db5008c9e5b3a4fdcfb402#code) pays every losing bidder of an ETH auction with transfer in one loop, inside endAuction and the cancel functions.
- [The marketplace](https://etherscan.io/address/0xf2b055a357d9a185b9466b220042e96603525484#code) takes auctions priced in ETH: one was listed in block 25,293,501. No auction had a bid by the block. A sale in block 25,376,266 paid its seller in ETH.

## Reviewer notes

### Mechanism

placeBid stores each bidder of an auction (line 1011). endAuction, for the seller or a manager, and cancelListing and cancelListingByManager call _refundBiddersExcept, which pays each losing bidder in turn (line 1325). A refusal reverts the whole call, so the winner's token and the seller's payment stay in the marketplace.

A bidder can take its own bid back with claimBid as long as its account's code takes a 2,300-gas transfer once warm, and that takes it out of the list. The others can't do it for it. Auctions priced in a token are not affected.

At the block: balance 0 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the refund loop was read in the source, not run.
- Ruled out: a skip of a bidder that refuses its refund: none.
- Auctions priced in ETH: the marketplace allows them (`eth-allowed`), and 18 of the 26 auctions listed up to the block were priced in ETH, the last in block 25,293,501 (`eth-auction`). XATU has no BidPlaced event and no direct placeBid call for any auction, so no refund has been due yet.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4544: the question answered: it runs auctions priced in ETH, and none has had a bid. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
