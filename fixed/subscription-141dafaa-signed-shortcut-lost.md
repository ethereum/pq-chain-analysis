---
id: subscription-141dafaa-signed-shortcut-lost
format: 2
title: Subscribers whose accounts take real code lose signed subscription payments
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a subscriber moves to real code; paying and revoking on the token directly still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0x141dafaac4408b8024ff7eab801876329dcf102e#code
  copies: 17
  family: 4e67c305c8dab194052cea848220f8d0
  upgradeable: 'no'
  admin: '0x34aa3f359a9d614239015126635ce7732c18fdf3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell subscribers to cancel and pay by direct token transfer before their accounts take real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 75
  has: return ecrecover(hash, v, r, s);
  says: the local ECDSA library recovers the signer with the ecrecover precompile
  for:
  - what
- id: exec-rec
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 658
  has: address signer = getSubscriptionSigner(subscriptionHash, signature);
  says: executeSubscription recovers the signer of the subscription hash
  for:
  - what
- id: exec-cmp
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 661
  has: require(signer == from, "Invalid Signature");
  says: the recovered signer must be the subscriber named in the call
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 681
  has: ERC20(tokenAddress).transferFrom(from,to,tokenAmount),
  says: payment is pulled from the subscriber to the payee through the subscriber's allowance
  for:
  - evidence-1
  - justification
  - what
- id: cancel-rec
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 627
  has: address signer = subscriptionHash.toEthSignedMessageHash().recover(signature);
  says: cancelSubscription recovers the signer of the subscription hash
  for:
  - what
- id: cancel-cmp
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 630
  has: require(signer == from, "Invalid Signature for subscription cancellation");
  says: cancelling needs the subscriber's own signature
  for:
  - action
  - what
- id: cancel-set
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 634
  has: nextValidTimestamp[subscriptionHash]=uint256(-1);
  says: a cancelled subscription can never execute again
  for:
  - action
- id: ctor
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  lines:
  - 497
  - 509
  has: requiredToAddress=_toAddress;
  says: the constructor sets the required payee, token, amount, period and fee
  for:
  - what
- id: gate-token
  source: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  file: Subscription.sol
  line: 671
  has: require( requiredTokenAddress == address(0) || tokenAddress == requiredTokenAddress );
  says: a set required token must match
  for:
  - what
- id: req-token
  call: '0x141dafaac4408b8024ff7eab801876329dcf102e'
  fn: requiredTokenAddress()(address)
  args: []
  is: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  says: the token is fixed to one token
  for:
  - what
- id: tok-live
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: stopped()(bool)
  args: []
  is: false
  says: the required token is not stopped, so its transferFrom can run
  for:
  - what
- id: tok-transfer
  selector: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: transfer(address,uint256)
  says: the subscriber can pay the payee by a direct transfer on the token
  for:
  - action
  - justification
- id: tok-approve
  selector: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: approve(address,uint256)
  says: the subscriber can revoke this contract's allowance directly on the token
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-141dafaa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Subscription: payments and cancels run on the subscriber''s ECDSA signature; the subscriber can
    pay and revoke on the token directly; token not stopped, live. PQ-19 migration notice, INFORMATIONAL (was LOW).
    Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute/cancelSubscription require ecrecover == subscriber; token fixed in constructor and not stopped; direct transfer and approve on token"
  claims: "a95822fa57bb10c53792c4d1e7506f0bcee56ac5f5181c1ce9e604fadf460904"
related: []
---

## What happens

A relayer collects or cancels a subscriber's recurring token payment with the subscriber's ECDSA signature. The token is fixed at deployment and is not stopped, so the signed path is open. A subscriber whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- [executeSubscription](https://etherscan.io/address/0x141dafaac4408b8024ff7eab801876329dcf102e#code) pays only if the recovered signer is the subscriber, and pulls tokens through its allowance.

## Reviewer notes

### Mechanism

executeSubscription (lines 641-713) hashes the terms with this address (544-568), recovers the signer with a local ECDSA library that calls ecrecover (75) and requires it to equal from (661). It checks the per-subscription timestamp (664) and the payee, token, amount, period and fee fixed by the constructor (497-509, 670-674), then pulls tokens with transferFrom from the subscriber to the payee (681) and the fee to the caller (707). cancelSubscription (612-637) requires the same signer (630) and sets the timestamp to the maximum (634). The subscriber controls payment through its token allowance (601, 605, 681) and can transfer to the payee directly on the token.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: PQ-15: the publisher relies on the signed terms, but the subscriber can already stop payment without migrating by revoking its allowance on the token (approve, 0x095ea7b3), so migrating adds nothing.
- Ruled out: PQ-16: the contract never holds the subscriber's tokens; transferFrom moves them from the subscriber straight to the payee (line 681).
- Ruled out: An ERC-1271 path: recovery is the local ECDSA library only (lines 41-77, 579, 627); no isValidSignature call appears in the source.
- Ruled out: PQ-14: ecrecover is called by Solidity with all gas, no fixed amount (line 75).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
