---
id: limitorders-007105d2-entry-by-own-signature-only
format: 2
title: Limit-order users lose order execution if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the executor''s side is paid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x007105d27bce31ccffa76fc191886e944606e34a'
  name: LimitOrders
  code: verified
  code_url: https://etherscan.io/address/0x007105d27bce31ccffa76fc191886e944606e34a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to have their limit orders executed before their account takes real code; an authorized executor
  sends them.
evidence_level: source
checks:
- id: exec
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: src/periphery/services/LimitOrders.sol
  lines:
  - 91
  - 95
  has: external requiresAuth {
  says: executeOrder requires an authorized executor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: lib/solmate/src/auth/Auth.sol
  lines:
  - 24
  - 26
  has: require(isAuthorized(msg.sender, msg.sig), "UNAUTHORIZED");
  says: requiresAuth admits only authorized callers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: src/periphery/services/LimitOrders.sol
  line: 183
  has: address signer = ecrecover(digest, v, r, s);
  says: _validateOrder recovers the signer with ecrecover
  for:
  - evidence-1
  - evidence-2
  - what
- id: cmp
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: src/periphery/services/LimitOrders.sol
  line: 185
  has: if (signer != order_.user) revert LimitOrders_InvalidSignature(signature_);
  says: the recovered signer must equal order_.user
  for:
  - evidence-1
  - evidence-2
  - what
- id: pull
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: src/periphery/services/LimitOrders.sol
  line: 151
  has: quoteToken.safeTransferFrom(order_.user, address(this), amount + fee_);
  says: the purchase pulls payment from the user's wallet
  for:
  - evidence-3
- id: cancel
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: src/periphery/services/LimitOrders.sol
  line: 218
  has: if (msg.sender != order_.user) revert LimitOrders_NotAuthorized();
  says: cancelOrder is the user's own call and only cancels
  for:
  - evidence-3
  - what
- id: deadline
  source: '0x007105d27bce31ccffa76fc191886e944606e34a'
  file: src/periphery/services/LimitOrders.sol
  line: 108
  has: if (order_.deadline < block.timestamp) revert LimitOrders_OrderExpired(order_.deadline);
  says: an order is accepted only before its deadline
  for:
  - notes
- id: "pays"
  source: "0x007105d27bce31ccffa76fc191886e944606e34a"
  file: "src/periphery/services/LimitOrders.sol"
  line: 161
  has: "quoteToken.safeTransfer(msg.sender, fee_);"
  says: "the fee goes to the executor that sends the call"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-007105d2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: _validateOrder does not return ecrecover(...); it assigns address signer = ecrecover(digest,
    v, r, s) (line 183), reverts unless signer == order_.user (line 185), and returns the digest (line 187). The
    card should say it computes the signer with ecrecover and returns the digest. (the card was edited after this
    answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LimitOrders, verified source: users sign limit orders; executeOrder carries requiresAuth (owner is
    address(0), so only an authorized executor), recovers the user with ecrecover and requires it to equal order_.user,
    then pulls payment from the user with transferFrom. cancelOrder is the user''s own call and only changes status.
    PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only an authorized executor sends executeOrder, so a
    user whose account takes real code cannot vouch and loses execution. Refuter objected that evidence-2 said _validateOrder
    returns the recovered address; reader agreed and corrected it to say it computes signer with ecrecover, reverts
    unless it equals order_.user, and returns the digest (refuter''s answer kept as refute-before-edit.json).'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder is requiresAuth, recovers the user with ecrecover and requires it to equal order_.user; only an executor sends it; checks pass."
  claims: "bad500774d48defd7d3a5ec8657d9ee0250bcc47a4699f7a8b231d9a50630618"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the executor sends the call and is paid a fee in the quote token, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The executor sends the call and is paid a fee in the quote token, so by the sender ruling it can call the user's wallet first: covered."
  claims: "eef531037656ada0a50b7e9076c61153fb9683c91d7861978c90561634486365"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec and pays show an authorized executor sends executeOrder and the fee goes to it, so the sender is paid: covered"
  claims: "eef531037656ada0a50b7e9076c61153fb9683c91d7861978c90561634486365"
related: []
---

## What happens

Users sign limit orders that an authorized executor runs; ecrecover must return the order's user. cancelOrder needs no signature. The executor sends the call and is paid a fee in the quote token, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- [executeOrder](https://etherscan.io/address/0x007105d27bce31ccffa76fc191886e944606e34a#code) is requiresAuth, recovers the signer with ecrecover and requires it to equal order_.user.
- [_validateOrder](https://etherscan.io/address/0x007105d27bce31ccffa76fc191886e944606e34a#code) computes signer = ecrecover(digest, v, r, s), reverts unless it equals order_.user, and returns the digest.
- [_executeOrder](https://etherscan.io/address/0x007105d27bce31ccffa76fc191886e944606e34a#code) pulls the payment from order_.user with transferFrom; cancelOrder requires msg.sender to be the user.

## Reviewer notes

### Mechanism

executeOrder and executeOrders carry requiresAuth: Solmate Auth's isAuthorized(msg.sender, msg.sig) checks authority.canCall or msg.sender == owner, and this contract sets owner to address(0). _validateOrder rejects a zero user and a signature not 65 bytes, computes the order digest, recovers signer = ecrecover(digest, v, r, s) and reverts unless signer == order_.user. _executeOrder checks the deadline, a live market, order status and fee, marks the order Executed, pulls quoteToken from order_.user by transferFrom and pays the executor fee to msg.sender. cancelOrder and reinstateOrder are the user's own calls and only change the order status. The executor sends the call and is paid a fee in the quote token, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _validateOrder calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call to execute an order: none; executeOrder and executeOrders are requiresAuth.
- Ruled out: cancelOrder and reinstateOrder only change order status and do not execute the purchase.
- Ruled out: State at the block: a fresh unexpired order on a live market is open to an executor.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
