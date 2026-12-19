---
id: sealedartmarket-2cbe14b7-entry-by-own-signature-only
format: 2
title: Bidders whose accounts take real code can no longer win sealed auctions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a bidder who moves its account to real code; its deposit still leaves without a signature.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  name: SealedArtMarket
  code: verified
  code_url: https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
value:
  usd: 22120
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell bidders to let their open sealed bids settle before moving their accounts to real code.
evidence_level: source
checks:
- id: sig
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/EIP712.sol
  lines:
  - 47
  - 48
  has: ecrecover(
  says: signatures are recovered with raw ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: verifybid
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/EIP712.sol
  lines:
  - 83
  - 92
  has: require(recoveredAddress != address(0), "sig");
  says: a bid is recovered with ecrecover and an empty result is refused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bidchk
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 331
  has: require(_verifyBid(bid) == bidWinner.winner, "!winner");
  says: an auction settles only if the bid's recovered signer is the winner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 333
  has: _balances[bidWinner.winner] -= amount;
  says: the winner's deposit pays for the NFT
  for:
  - evidence-1
- id: sealedwrap
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 365
  has: settleAuction(nftOwner, nftContract, auctionType, nftId, reserve, bid, bidWinner);
  says: the sealed-funding settlement goes through the same settleAuction check
  for:
  - what
- id: buyerdirect
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 408
  - 411
  has: if (msg.sender != sequencerStamp.buyer) {
  says: a buyer that sends matchOrders itself is not asked for its signature
  for:
  - what
- id: deposit
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 122
  - 124
  has: _balances[receiver] += msg.value;
  says: users deposit ETH credited to their own balance
  for:
  - whose
- id: startw
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 147
  - 149
  has: pendingWithdrawals[msg.sender][block.timestamp][nonce] = amount;
  says: any user starts a withdrawal without a signature
  for:
  - justification
  - what
- id: execw
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 161
  - 166
  has: _withdraw(amount);
  says: after the delay the pending withdrawal is paid without a signature
  for:
  - justification
  - what
- id: delay
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: forcedWithdrawDelay()(uint256)
  is: '172800'
  says: the withdrawal delay is two days at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  is: '12257756838837213004'
  says: the market holds about 12.26 ETH of deposits
  for:
  - whose
- id: seq
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: settleSequencer()(address)
  is: '0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac'
  says: the settle key is set and not disabled at the block
  for:
  - notes
- id: settle
  tx: '0x5e42bc5c4a02c3ca4acde88577daa75c46db2b489d876239ecf3ce55ce022891'
  to: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  ok: true
  says: a sealed auction was settled through settleAuction before the block
  for:
  - notes
- id: factory
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedFundingFactory.sol
  line: 14
  has: function deploySealedFunding(bytes32 salt, address owner) public {
  says: anyone can reveal a sealed funding into its owner's deposit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cbe14b7-e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The sealed-bid art market (verified): settleAuction settles a sealed auction only on the winner''s
    own ECDSA-signed bid, and no function takes a bid from the caller directly; no ERC-1271 path. A bidder whose
    account takes real code can no longer win a sealed auction: a migration notice (PQ-21, a row added in review),
    INFORMATIONAL, impact liveness, since deposits still leave with no signature (a revealed sealed funding, then
    the timed withdrawal). Not a duplicate: this address''s PQ-19 card covers matchOrders offers and rules sealed
    bids out, and its PQ-17 card covers the sequencer keys. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleAuction requires _verifyBid (raw ecrecover, SealedArtMarket.sol:331, EIP712.sol:83-92) to equal the winner, with no msg.sender or ERC-1271 path for a bid"
  claims: "0e4f79a0af7e6ebcd32c8d63649190143cd05f4f3d40c5350f5a58bdafa3258c"
related: []
---

## What happens

This NFT market settles a sealed auction only on the winner's own signed bid, with no way to bid on chain. A bidder whose account takes real code can no longer win; an EIP-7702 delegation keeps working. It can still buy by sending its own offer directly, and withdraw its deposit after two days.

## Evidence

- [settleAuction](https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code) requires the bid's recovered signer to be the winner whose deposit it charges.
- [_verifyBid](https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code) recovers the bid with ecrecover and refuses an empty result.

## Reviewer notes

### Mechanism

A bidder signs an EIP-712 Bid (auctionId, maxAmount) off chain. settleAuction (SealedArtMarket.sol 316-338), also reached from settleAuctionWithSealedBids (line 365), requires _verifyBid(bid) == bidWinner.winner (line 331) and the settleSequencer's signature over the winner (line 332), then debits the winner's deposit (line 333) and sends it the NFT. _verifyBid (EIP712.sol 83-92) returns the raw ecrecover result (_verifySig, lines 45-50) and requires it non-zero. No function registers a bid from msg.sender, and there is no ERC-1271 path, so under EIP-8151 a bidder whose account has real code recovers nothing and cannot be the winner. The same auction can still be sold by matchOrders, where a buyer that sends the call itself skips its own signature (lines 408-411), but that needs the seller's offer and the sequencer's attestation. Deposits leave without a signature by startWithdrawal and executePendingWithdrawal after forcedWithdrawDelay (172,800 s at the block). The sequencer and settleSequencer keys are set (not the guardian's 0xdead) and the market was in use before the block (a successful settleAuction transaction).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a bidder with code: _verifySig (EIP712.sol 45-50) uses only ecrecover and _verifyBid has no other branch (83-92).
- Ruled out: a direct bid: no function records a bid from msg.sender; settleAuction and settleAuctionWithSealedBids are the only paths that charge a winner by a bid.
- Ruled out: a closed path: sequencer and settleSequencer are both 0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac at the block, not 0xdead, and a settleAuction succeeded before the block (tx 0x5e42bc5c...).
- Ruled out: locked funds: a sealed funding can be revealed by anyone through the factory's public deploySealedFunding (SealedFundingFactory.sol 14-17), and the deposit then leaves by startWithdrawal and executePendingWithdrawal (147-166) with a full-gas call and no signature.
- Ruled out: a rated issue: ecrecover is called from Solidity with all gas, no constant gas; nothing fails with nobody migrating.
- Ruled out: covered by the other cards: the signed-shortcut-lost card covers matchOrders offers only and names sealed bids as this row; the rotate-signer card covers the sequencer keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
