---
id: adxexchange-912b8f85-entry-by-own-signature-only
format: 2
title: AdEx advertisers with real code get bids accepted only through a vouching wallet
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the publisher sends and earns the bid, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  name: ADXExchange
  project: adex
  code: verified
  code_url: https://etherscan.io/address/0x912b8f85e28b9ec196b48228159e2f13546836e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f493c12c4f5ff5fd510549e1e28ea3dd101e850'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call an advertiser's wallet to vouch before accepting its signed bid; an advertiser can still withdraw its deposit.
evidence_level: source
checks:
- id: sig
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  line: 282
  has: require(didSign(_advertiser, bidId, v, r, s, sigMode));
  says: acceptBid requires a signature of the advertiser named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-self
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  line: 285
  has: require(_advertiser != msg.sender);
  says: acceptBid refuses the advertiser as its sender, so another account has to send it
  for:
  - evidence-1
  - justification
  - what
- id: publisher
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  line: 299
  has: bid.publisher = msg.sender;
  says: whoever sends acceptBid becomes the bid's publisher
  for:
  - justification
  - what
- id: accept
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  lines:
  - 268
  - 312
  has: bidStates[bidId] = BidState.Accepted;
  says: 'acceptBid in full: the function that puts a bid in progress; it has no pause, deadline or owner condition'
  for:
  - what
- id: pay-publisher
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  line: 393
  has: balances[bid.publisher] = SafeMath.add(balances[bid.publisher], bid.amount);
  says: a completed bid credits its amount to the publisher who sent acceptBid
  for:
  - justification
  - what
- id: recover
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  lines:
  - 421
  - 437
  has: return ecrecover(message, v, r, s) == addr;
  says: 'didSign in full: the address ecrecover returns must equal the named account, with no other way to approve'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  lines:
  - 400
  - 407
  has: require(token.transferFrom(msg.sender, address(this), _amount));
  says: deposit moves the caller's tokens in and credits the caller
  for:
  - what
  - whose
- id: withdraw
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  lines:
  - 409
  - 419
  has: require(token.transfer(msg.sender, _amount));
  says: withdraw pays the caller its balance not reserved by bids and checks no signature
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: drain
  source: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  file: ADXExchange.sol
  lines:
  - 109
  - 116
  has: token.transfer(msg.sender, bal);
  says: withdrawToken sends the contract's whole balance of a token to the owner
  for:
  - notes
- id: token
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  fn: token()(address)
  args: []
  is: '0x4470bb87d77b963a013db939be332f927f2b992e'
  says: the token the exchange takes as deposits
  for:
  - evidence-3
  - what
- id: held
  call: '0x4470bb87d77b963a013db939be332f927f2b992e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  is: 24755700
  says: the exchange holds 24,755,700 base units of that token
  for:
  - evidence-3
- id: decimals
  call: '0x4470bb87d77b963a013db939be332f927f2b992e'
  fn: decimals()(uint8)
  args: []
  is: 4
  says: the token has 4 decimals, so the exchange holds 2,475.57 of it
  for:
  - evidence-3
- id: symbol
  call: '0x4470bb87d77b963a013db939be332f927f2b992e'
  fn: symbol()(string)
  args: []
  is: ADX
  says: the token's symbol is ADX
  for:
  - evidence-3
  - what
- id: max-timeout
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  fn: maxTimeout()(uint256)
  args: []
  is: 31536000
  says: the longest bid timeout is 365 days, so a bid with no timeout of its own is allowed
  for:
  - notes
- id: sim-accept
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  data: '0x804fe7ac00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b83f930fa9f00b9d20ec42c84e380e9de31da923102a098d268f7e504b20c39f22a4b026aef739177d87e8278327ec471338b25312d9b8301dc67b8335d382a2d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x912b8f85e28b9ec196b48228159e2f13546836e6':
      stateDiff:
        '0x116157d32279e6a7a3876a023412405f0de4c70cbe6f157e58219230d0fdd5c7': '0x0000000000000000000000000000000000000000000000000000000000000064'
  is: 0x
  says: with a simulated deposit, another account's acceptBid carrying the advertiser's signature succeeds
  for:
  - evidence-1
  - what
- id: sim-wrong
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  data: '0x804fe7ac00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b83f930fa9f00b9d20ec42c84e380e9de31da923102a098d268f7e504b20c39f32a4b026aef739177d87e8278327ec471338b25312d9b8301dc67b8335d382a2d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x912b8f85e28b9ec196b48228159e2f13546836e6':
      stateDiff:
        '0x116157d32279e6a7a3876a023412405f0de4c70cbe6f157e58219230d0fdd5c7': '0x0000000000000000000000000000000000000000000000000000000000000064'
  reverts: true
  says: the same call reverts when the signature does not recover to the advertiser
  for:
  - evidence-2
  - what
- id: sim-self
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  data: '0x804fe7ac00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b83f930fa9f00b9d20ec42c84e380e9de31da923102a098d268f7e504b20c39f22a4b026aef739177d87e8278327ec471338b25312d9b8301dc67b8335d382a2d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x912b8f85e28b9ec196b48228159e2f13546836e6':
      stateDiff:
        '0x116157d32279e6a7a3876a023412405f0de4c70cbe6f157e58219230d0fdd5c7': '0x0000000000000000000000000000000000000000000000000000000000000064'
  reverts: true
  says: the same call reverts when the advertiser sends it itself
  for:
  - evidence-1
  - what
- id: sim-withdraw
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000064'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x912b8f85e28b9ec196b48228159e2f13546836e6':
      stateDiff:
        '0x116157d32279e6a7a3876a023412405f0de4c70cbe6f157e58219230d0fdd5c7': '0x0000000000000000000000000000000000000000000000000000000000000064'
  is: 0x
  says: 'simulated with a deposit of 100 units: withdraw succeeds for the depositor at the block, with no signature'
  for:
  - action
  - justification
- id: owner
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  fn: owner()(address)
  args: []
  is: '0x8f493c12c4f5ff5fd510549e1e28ea3dd101e850'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0x8f493c12c4f5ff5fd510549e1e28ea3dd101e850'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: name
  call: '0x912b8f85e28b9ec196b48228159e2f13546836e6'
  fn: name()(string)
  args: []
  is: AdEx Exchange
  says: the contract names itself AdEx Exchange
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-912b8f85, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AdEx exchange; PQ-21, INFORMATIONAL. acceptBid needs the advertiser''s own ECDSA signature and refuses
    the advertiser as sender; deposits are withdrawn by a direct call. unfixed: no-vouch under the ruling of 2026-12-21
    on #209: the signer is the one who loses, and someone else sends the checking call. The refuter agreed. Reader''s
    correction after the card check: the notes no longer say that a user''s balance can''t be read, because getBalance
    reads it.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptBid needs ecrecover to return the advertiser (282, 436) and refuses the advertiser as sender (285); only it sets a bid to Accepted (304); withdraw is direct; a simulated accept succeeds."
  claims: "dfed8fdf32528941aee83ce8feb3c2ba11e36429c300941be62ce48544a9e713"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the publisher sends acceptBid and earns the bid amount when the bid completes, so it can call the advertiser's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the publisher sends acceptBid and earns the bid when it completes, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "5d2974dc9148b320076b9631aa4b1049c55517f67f2be3a1c96423d828431070"
related: []
---

## What happens

Advertisers deposit ADX and sign ad bids; a publisher accepts one by sending acceptBid with that signature. The publisher sends the call and earns the bid when the bid completes, so it can call the advertiser's wallet first and the wallet vouches. An EIP-7702 delegation keeps working.

## Evidence

- [acceptBid](https://etherscan.io/address/0x912b8f85e28b9ec196b48228159e2f13546836e6#code) needs the named advertiser's signature and refuses the advertiser as sender.
- [didSign](https://etherscan.io/address/0x912b8f85e28b9ec196b48228159e2f13546836e6#code) approves when ecrecover returns the advertiser, and has no other branch that approves.
- [withdraw](https://etherscan.io/address/0x912b8f85e28b9ec196b48228159e2f13546836e6#code) takes no signature; the exchange holds 2,475.57 ADX.

## Reviewer notes

### Mechanism

acceptBid (lines 268-312) takes the advertiser's address and signature, requires a positive amount within the advertiser's free deposit, an unused bid id and didSign (lines 421-437), where ecrecover must return the advertiser. It then refuses the advertiser as sender, records the sender as publisher and reserves the amount in onBids. It is the only function that sets a bid to Accepted. The publisher who sends acceptBid becomes bid.publisher and earns the bid amount when the bid completes (balances[bid.publisher] += bid.amount; checks publisher, pay-publisher), so it loses the deal if the advertiser's signature fails and calls the advertiser's wallet first; covered by the amended EIP-8151. The path is open at the block: no pause, deadline or owner condition, and a simulated acceptBid with a funded test advertiser succeeds. cancelBid (315-328) also checks a signature, but its caller's own: that caller can vouch in its own transaction, and an unaccepted bid of a migrated account can no longer be accepted anyway. withdraw, giveupBid, refundBid and verifyBid check the caller, not a signature, so deposits and accepted bids do not depend on ecrecover. The exchange holds 2,475.57 of its ADX token, which the tool does not price; the owner can take it with withdrawToken. What each user is owed was not established: getBalance reads one address at a time, and the users were not listed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an advertiser with code: didSign has only ecrecover (lines 421-437).
- Ruled out: a direct call that places a bid: Accepted is set only in acceptBid (line 304), which refuses the advertiser as sender (line 285).
- Ruled out: a locked deposit: withdraw needs no signature (lines 409-419) and succeeds in simulation; refundBid frees an expired accepted bid by the advertiser's own call (lines 348-363).
- Ruled out: a signature relied on first and checked later: acceptBid uses the signature in the call that checks it, and until then the advertiser can cancel the bid.
- Covered by the amended text: the publisher sends and earns the bid when it completes (check pay-publisher).
- Ruled out: a fixed gas amount: the source calls the built-in ecrecover with no gas amount, and the compiled call to the precompile passes the gas left minus a fixed reserve of 25,710, not a fixed amount.
- Ruled out: another card's contract: 0x67c9232f2f449f7acd4dd784cc1f20395af5baae is a separate AdEx exchange deployment with its own card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the publisher sends and earns the bid, so it calls the advertiser's wallet first; covered by the amended text, moves to fixed/.
