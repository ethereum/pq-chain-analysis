---
id: onekindexchange-fedd045d-entry-by-own-signature-only
format: 2
title: NFT bidders whose accounts take real code can no longer have a bid accepted
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  name: OneKindExchange
  project: 1kind
  code: verified
  code_url: https://etherscan.io/address/0xfedd045d76bd0e4768c91df221c3e54141923395#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11f85fd8aaf5e910145b5539d3434822fe3092d1'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell bidders that bids from accounts with real code will be refused; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: accept
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 74
  - 80
  has: ) external onlyAdmin {
  says: acceptBid takes a signed bid, is restricted to admins, and checks the signature before it exchanges the
    assets
  for:
  - evidence-1
  - what
- id: gate
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 250
  - 256
  has: _admins[msg.sender] || msg.sender == owner(),
  says: onlyAdmin lets through an enabled admin or the owner
  for:
  - evidence-1
  - what
- id: compare
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/BidValidator.sol
  lines:
  - 16
  - 28
  has: signer == userBid.userWallet,
  says: the recovered address must equal the bidder named in the bid, with no other way to pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from ecrecover, and an empty answer is an invalid signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: exchange
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 121
  - 171
  has: msg.sender,
  says: exchangeAssets moves the bidder's WETH to exchangeWallet and the NFT to the bidder
  for:
  - evidence-2
- id: pull
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 146
  - 150
  has: exchangeWallet,
  says: WETH moves from the bidder's own wallet to the exchange wallet when the bid is accepted
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: deliver
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 154
  - 158
  has: userBid.userWallet,
  says: the exchange sends the NFT it holds to the bidder
  for:
  - what
  - whose
- id: withdraw
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 191
  - 203
  has: onlyOwner
  says: the owner can take an unsold NFT out to the exchange wallet, so unsold NFTs are the operator's
  for:
  - whose
- id: owner
  call: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  fn: owner()(address)
  is: '0x11f85fd8aaf5e910145b5539d3434822fe3092d1'
  says: the owner at the block
  for:
  - evidence-2
  - justification

- id: wallet
  call: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  fn: exchangeWallet()(address)
  is: '0x11f85fd8aaf5e910145b5539d3434822fe3092d1'
  says: the exchange wallet that receives the WETH is the owner's address
  for:
  - evidence-2
  - justification

- id: stranger
  call: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  data: '0x879d24b4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fedd045d76bd0e4768c91df221c3e54141923395000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'OneKindExchange: Sender does not have Admin Access'
  says: acceptBid sent by the bidder named in the bid is refused at the sender check
  for:
  - evidence-1
  - what
- id: owner-passes
  call: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  data: '0x879d24b4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fedd045d76bd0e4768c91df221c3e54141923395000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x11f85fd8aaf5e910145b5539d3434822fe3092d1'
  reverts_with: 'ECDSA: invalid signature'
  says: the same call sent by the owner passes the sender check and stops at the made-up signature
  for:
  - evidence-1
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfedd045d76bd0e4768c91df221c3e54141923395'
  is: 0
  says: the exchange holds no WETH at the block
  for:
  - notes
- id: team
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  line: 3
  has: 1kind.com - Exclusive NFTs
  says: the verified source names 1kind.com
  for:
  - project
  - what
- id: none-left
  call: '0xe2c9bc60f6d5456a7a8e4c1c88a276267daf8597'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfedd045d76bd0e4768c91df221c3e54141923395'
  is: 0
  says: the exchange holds no NFT of the collection it sold (symbol GK) at the block
  for:
  - what
- id: last-sale
  logs: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  topic: '0x681664f0f28a639562215a7f08ce418b5e6d1a341efd6ffd19275b9a90f5ffc0'
  from: 13878281
  to: 13878281
  count: 1
  has: 0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e2c9bc60f6d5456a7a8e4c1c88a276267daf8597
  says: token 32, the last of the collection, was sold at block 13,878,281, in December 2021
  for:
  - notes
- id: can-mint
  call: '0xe2c9bc60f6d5456a7a8e4c1c88a276267daf8597'
  fn: mint(address)(uint256)
  args:
  - '0xfedd045d76bd0e4768c91df221c3e54141923395'
  from: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  is: 33
  says: the exchange can still mint a next NFT to itself, so an admin or the owner can offer one again
  for:
  - what
- id: mint-fn
  source: '0xfedd045d76bd0e4768c91df221c3e54141923395'
  file: contracts/exchange/OneKindExchange.sol
  lines:
  - 85
  - 89
  has: .mint(address(this));
  says: an admin or the owner can have the exchange mint a new NFT to itself
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fedd045d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks of a running sale, but the exchange is dormant. It holds no NFT of its
    known collection (0 of 32) and sold the last one, token 32, at block 13,878,281 (December 2021). The card should
    say it has nothing on sale at the block, and that an admin or the owner can mint another NFT and accept bids
    again. (the card was edited after this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: 1Kind''s exchange accepts a bid only if its ECDSA signature recovers to the bidder, and only
    an admin or the owner sends the call, so unfixed no-vouch under the lead''s interim rule (2026-12-21, 15:00
    UTC on #209). PQ-21 INFORMATIONAL, liveness. The owner earns when a bid succeeds, because the exchange wallet
    is its own address; an admin earns nothing. The refuter disagreed on one sentence, which read as a running sale:
    the reader now says no NFT is on sale and that the exchange can offer more, with the refuter''s four checks.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: 1Kind's exchange accepts a bid only if its ECDSA signature recovers to the bidder, and only an admin or the owner sends the call, so unfixed no-v"
  claims: "6f63da8ba2a5f7cb512c4b6f706834ce4ef3bc67c89a80c23088305e5e2a0a6b"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner or admin sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "dc698c9cf38c28fb1069e5031ce46a71cdd5e92ed125dceb61ec5b5985f7b180"

related: []
---

## What happens

1Kind's exchange sells NFTs to bidders who sign a bid. Only an admin or the owner can submit it, and the recovered signature must be the bidder. The owner is the exchange wallet that receives the bid, so the owner or admin can call the bidder's wallet first. Admins can mint more.

## Evidence

- [acceptBid](https://etherscan.io/address/0xfedd045d76bd0e4768c91df221c3e54141923395#code) is open to admins and the owner; it checks the bidder's signature before it moves any asset.
- [An accepted bid](https://etherscan.io/address/0xfedd045d76bd0e4768c91df221c3e54141923395#code) pays the bidder's WETH to the exchange wallet, which is the owner's own address. It pays an admin who sends it nothing.

## Reviewer notes

### Mechanism

acceptBid (OneKindExchange.sol, lines 74-80) is onlyAdmin: the sender is in _admins or is owner(). It calls validateBid first, which recovers the EIP-712 bid with ECDSA and requires the result to equal userBid.userWallet, then exchangeAssets. Before the recovery no code of the bidder runs; the NFT delivery that calls the bidder's account comes after it. exchangeAssets pulls WETH from the bidder to exchangeWallet and sends the NFT to the bidder. Who earns: exchangeWallet and the owner are the same address at the block, so the owner receives the full bid when it sends acceptBid and also when an admin sends it (checks owner, wallet, pull). The path is open at the block: there is no pause or deadline, and a call from the owner passes the gate and reaches the signature check. A sale also needs an NFT held by the exchange and the bidder's WETH approval. Which NFTs it holds was not read; admins can mint new ones to it. The owner or an admin sends the call and its side earns the bid's WETH (the exchange wallet that receives the bid is the owner's address (checks owner, wallet, pull)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: validateBid only calls ECDSA.recover, and the selector 0x1626ba7e is not in the code.
- Ruled out: a direct call by the bidder: exchangeAssets is internal and acceptBid is its one caller. A bidder that is itself an admin or the owner could send acceptBid; which accounts are admins is not listed by any getter (isAdmin answers for one address; the owner is not in the mapping and passes as owner).
- Ruled out: a bid that was acted on and is checked later (a rated issue): the signature is checked in the call that uses it, and the bidder can lower its WETH allowance at any time without migrating.
- Ruled out: another way to deliver: the owner can withdraw an NFT to the exchange wallet and hand it over outside this contract; that is the owner's choice, not an act open to the bidder.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which is given the remaining gas.
- Ruled out: funds locked here: a bid's WETH stays in the bidder's wallet until acceptance, and the contract holds no WETH at the block.
- Ruled out: a closed path: the exchange holds none of the 32 NFTs of the collection it sold (0xe2c9bc60), the last sold in December 2021, but an admin or the owner can have it mint another, so the path is dormant.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
