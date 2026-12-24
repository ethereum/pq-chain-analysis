---
id: adxexchange-67c9232f-entry-by-own-signature-only
format: 2
title: AdEx advertisers can no longer place bids once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the publisher earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  name: ADXExchange
  project: adex
  code: verified
  code_url: https://etherscan.io/address/0x67c9232f2f449f7acd4dd784cc1f20395af5baae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f493c12c4f5ff5fd510549e1e28ea3dd101e850'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell advertisers to have signed bids accepted before their account takes real code; withdraw needs no signature.
evidence_level: source
checks:
- id: sigreq
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  line: 279
  has: require(didSign(_advertiser, bidId, v, r, s, sigMode));
  says: acceptBid requires the signature of the advertiser named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  line: 282
  has: require(_advertiser != msg.sender);
  says: acceptBid refuses the advertiser as sender, so someone else has to send it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: publisher
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  line: 296
  has: bid.publisher = msg.sender;
  says: the sender of acceptBid becomes the bid's publisher
  for:
  - evidence-1
  - justification
  - what
- id: accept
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  lines:
  - 265
  - 309
  has: bidStates[bidId] = BidState.Accepted;
  says: 'acceptBid in full: it places the bid, and none of its conditions is a pause, a deadline or an owner gate'
  for:
  - what
- id: recover
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  lines:
  - 414
  - 430
  has: return ecrecover(message, v, r, s) == addr;
  says: 'didSign in full: the recovered address must equal the named account; there is no ERC-1271 branch'
  for:
  - evidence-2
  - what
- id: deposit
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  lines:
  - 397
  - 402
  has: require(token.transferFrom(msg.sender, address(this), _amount));
  says: deposit takes the caller's tokens and credits the caller's balance
  for:
  - what
  - whose
- id: withdraw
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  lines:
  - 404
  - 412
  has: require(token.transfer(msg.sender, _amount));
  says: withdraw pays the caller its balance not reserved by bids, and checks no signature
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: held
  call: '0x4470bb87d77b963a013db939be332f927f2b992e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  is: 200
  says: the contract holds 200 base units of its ADX token
  for:
  - what
- id: decimals
  call: '0x4470bb87d77b963a013db939be332f927f2b992e'
  fn: decimals()(uint8)
  args: []
  is: 4
  says: the token has 4 decimals, so 200 base units are 0.02 ADX
  for:
  - what
- id: token
  call: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  fn: token()(address)
  args: []
  is: '0x4470bb87d77b963a013db939be332f927f2b992e'
  says: the token the contract takes as deposits
  for:
  - what
- id: name
  call: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  fn: name()(string)
  args: []
  is: AdEx Exchange
  says: the contract names itself AdEx Exchange
  for:
  - project
- id: pay-publisher
  source: '0x67c9232f2f449f7acd4dd784cc1f20395af5baae'
  file: ADXExchange.sol
  line: 390
  has: balances[bid.publisher] = SafeMath.add(balances[bid.publisher], bid.amount);
  says: a completed bid credits its amount to the publisher who sent acceptBid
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
- who: r-67c9232f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''It can still withdraw free deposits'' has no limit, but the contract can pay only 0.02
    ADX to all users together. Say instead that withdraw needs no signature, so migrating does not affect it, and
    that it pays only from the 0.02 ADX the contract holds.; justification: ''its deposit stays withdrawable'' is
    not shown by the cited lines and cannot hold for deposits above 0.02 ADX in total. Say instead: ''withdraw needs
    no signature''. (the card was edited after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ADXExchange: acceptBid recovers the advertiser''s signature and refuses the advertiser as sender.
    PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). Correction by the reader on the
    refuter''s objections: the card no longer says deposits stay withdrawable; it says withdraw needs no signature
    and the contract holds only 0.02 ADX.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ADXExchange: acceptBid recovers the advertiser's signature and refuses the advertiser as sender. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead'"
  claims: "54557a48b23e1659354d87b737ef75f2458195c7160ea263563afeab2b7e2f55"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the publisher sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the publisher earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "1450c26bb6ac6fbad52de9671f84df7ae688a303a6b739bbb795974a74ff62d8"

related: []
---

## What happens

Advertisers deposit ADX and sign bids; a publisher sends acceptBid with the advertiser's ECDSA signature. The publisher sends it and earns the bid when the bid completes, so it can call the advertiser's wallet first. The contract holds only 0.02 ADX; bidding has no pause.

## Evidence

- [acceptBid](https://etherscan.io/address/0x67c9232f2f449f7acd4dd784cc1f20395af5baae#code) requires the advertiser's signature, refuses the advertiser as sender and records the sender as publisher.
- [didSign](https://etherscan.io/address/0x67c9232f2f449f7acd4dd784cc1f20395af5baae#code) compares the address that ecrecover returns with the advertiser and has no other way to approve.
- [withdraw](https://etherscan.io/address/0x67c9232f2f449f7acd4dd784cc1f20395af5baae#code) pays the caller its deposit not reserved by bids, with no signature.

## Reviewer notes

### Mechanism

acceptBid (lines 265-309) takes the advertiser's address and signature, requires a positive amount within the advertiser's free deposit and an unused bid id, and calls didSign, which requires ecrecover to return the advertiser. It refuses the advertiser as sender, stores the sender as publisher and adds the amount to onBids. It is the only function that sets a bid to Accepted. The signature is used in the call that checks it, and the publisher who sends it can call the advertiser's wallet first. The path is open at the block: these lines have no pause, deadline or owner gate. The publisher sends the call and its side earns the bid amount (a completed bid credits its amount to the publisher who sent acceptBid (checks publisher, pay-publisher)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Deposits and accepted bids do not depend on a signature: withdraw, refundBid, giveupBid and verifyBid check the caller. The owner can also take the contract's tokens with withdrawToken. The contract holds 0.02 ADX for all users at the block, so withdraw can pay only from that; balances is private, so what users are owed was not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an advertiser with code: didSign has only ecrecover (lines 414-430).
- Ruled out: a direct call that places a bid: Accepted is set only in acceptBid (line 301), which refuses the advertiser as sender (line 282).
- Ruled out: a locked deposit: withdraw pays the caller without a signature (lines 404-412), and refundBid frees an expired bid by a call from the advertiser (lines 345-360).
- Ruled out: a signature checked again later: verifyBid and refundBid check the caller, not a signature.
- Ruled out: a fixed gas amount: didSign calls ecrecover with no gas amount set in the source.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
