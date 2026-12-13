---
id: marketnftmarketplacev2-74bbd77d-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer list or bid here
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its own account to real code loses order placement; nothing it holds is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  name: MarketNftMarketplaceV2
  code: verified
  code_url: https://etherscan.io/address/0x74bbd77d1d5365693ce043485c23bb48a92681f8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c6a0064ba8ea2f907981e9e493c58679a0d83bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell makers that an account moved to real code can no longer list or bid here; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover-maker
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  line: 591
  has: require(signer != address(0) && signer == o.maker, "bad maker signature");
  says: the recovered address must be the order's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-fn
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  lines:
  - 574
  - 593
  has: address signer = ecrecover(digest, v, r, s);
  says: the signature check recovers with ecrecover only, with no ERC-1271 branch in the function
  for:
  - action
  - evidence-1
  - what
- id: fill-ask
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  line: 503
  has: bytes32 digest = _requireValidSignature(o, signature);
  says: filling an ask requires the maker's signature
  for:
  - evidence-2
  - what
- id: accept-bid
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  line: 535
  has: bytes32 digest = _requireValidSignature(o, signature);
  says: accepting a bid requires the maker's signature
  for:
  - evidence-2
  - what
- id: cancel
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  lines:
  - 564
  - 570
  has: require(msg.sender == o.maker, "not maker");
  says: the maker cancels an order by calling directly, with no signature
  for:
  - evidence-2
  - what
- id: move-nft
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  line: 506
  has: _moveNft(o, o.maker, recipient);
  says: an ask moves the maker's own NFT straight from the maker; the market holds none
  for:
  - justification
  - what
- id: bid-pay
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  line: 542
  has: require(IERC20(o.currency).transferFrom(o.maker, msg.sender, q.proceedsToSeller), "payment failed");
  says: a bid is paid from the maker's own tokens at fill time; the market holds none
  for:
  - justification
  - what
- id: in-use
  code: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  is: contract
  bytes: 15544
  says: the market's code is in place at the block
  for:
  - notes
- id: fee-receiver
  call: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  fn: feeReceiver()(address)
  args: []
  is: '0x3c6a0064ba8ea2f907981e9e493c58679a0d83bb'
  says: an ask with a fee sends ETH to this fee receiver (line 509) with a plain call
  for:
  - notes
- id: f-fee-code
  code: '0x3c6a0064ba8ea2f907981e9e493c58679a0d83bb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the fee receiver is an account with an EIP-7702 delegation, not real code
  for:
  - notes
- id: fee-send
  source: '0x74bbd77d1d5365693ce043485c23bb48a92681f8'
  file: src/MarketNftMarketplaceV2.sol
  lines:
  - 613
  - 617
  has: '(bool ok, ) = payable(to).call{value: amount}("");'
  says: ETH goes out by a plain call with all gas, and a refusal reverts the fill
  for:
  - notes
- id: fee-accept
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702DeleGatorCore.sol
  line: 170
  has: receive() external payable { }
  says: the fee receiver's delegated code accepts plain ETH transfers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74bbd77d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT marketplace: listings and bids fill only when the maker''s ECDSA signature recovers to the maker,
    and no direct call places an order, so this is PQ-21 (entry by own signature only), not PQ-19; makers keep their
    assets and can cancel directly. Moved from LOW PQ-19 to INFORMATIONAL PQ-21, a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fills require ecrecover == maker, no ERC-1271 (recover-maker, recover-fn, fill-ask, accept-bid); no on-chain order placement, so PQ-21; cancel is direct (cancel); assets stay with makers"
  claims: "9e3e705a6d0ece9aafb4ae306c0dc8694b3a1e6f25f8740cd983c5cd652eeea0"
related: []
---

## What happens

This NFT market fills a listing or a bid only when the maker's ECDSA signature recovers to the maker. A maker whose account moves to real code can no longer list or bid; an EIP-7702 delegation keeps working. Its NFTs and tokens stay with it, and it can still cancel its orders by a direct call.

## Evidence

- [_requireValidSignature](https://etherscan.io/address/0x74bbd77d1d5365693ce043485c23bb48a92681f8#code) recovers with ECDSA and requires the order's maker; it asks no ERC-1271 wallet.
- [fillAsk and acceptBid](https://etherscan.io/address/0x74bbd77d1d5365693ce043485c23bb48a92681f8#code) both require it; cancel needs only a call from the maker.

## Reviewer notes

### Mechanism

fillAsk and fillAskFor call _fillAsk, and acceptBid fills a bid; both reach _requireValidSignature (lines 574-593), which hashes the order with EIP-712, rejects a cancelled or filled order hash and an expired order, recovers the 65-byte signature with ecrecover and requires the recovered address to equal o.maker. There is no ERC-1271 branch and no function that stores an order on chain, so an order exists only as the maker's signature. An ask moves the maker's NFT straight from the maker to the recipient (line 506) and forwards the buyer's ETH to the fee receiver and the maker (lines 509-510); a bid pays the seller with transferFrom from the maker (lines 540-542) and moves the seller's NFT to the maker. At the block the fee receiver is 0x3c6a0064ba8ea2f907981e9e493c58679a0d83bb, an account with an EIP-7702 delegation whose code has a payable receive, so asks with a fee can be filled; the fee admins can change it with setFeeReceiver. cancel (lines 564-570) marks an order hash as inactive when the maker calls it directly. Under EIP-8151 a maker whose account has real code recovers to nothing, so it cannot list or bid; as a taker it can still buy with fillAsk and sell with acceptBid by direct calls. The contract has no proxy and no upgrade function; the owner and fee operators set fees only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed shortcut beside a direct call (the row's old root issue): no function places an ask or a bid on chain; fillAsk, fillAskFor and acceptBid are the taker's functions and all three require the maker's signature (lines 480-561). The maker cannot place an order by a direct call, and the recovered address is the maker named in the order, which only lets it enter the market, so the root issue is entry by one's own signature only.
- Ruled out: an exit that needs the signature: the contract takes no custody; the NFT goes from the maker to the recipient (line 506), the bid is paid from the maker by transferFrom (line 542), and the ETH sent is forwarded in the same call (lines 509-510).
- Ruled out: a signature another party relied on: the signature is checked in the same call that fills the order; a pending order of a maker that migrates becomes unfillable, and no taker has acted on it yet.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (line 590), which forwards all gas.
- Ruled out: a stuck reentrancy lock: locked is set and cleared in the same call (lines 151-156), and a revert unwinds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
