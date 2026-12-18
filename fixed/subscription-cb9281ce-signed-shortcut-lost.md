---
id: subscription-cb9281ce-signed-shortcut-lost
format: 2
title: Token subscriptions stop for subscribers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Each payment re-checks the subscriber's signature; it stops only if the subscriber moves to real
  code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39#code
  copies: 3
  family: 21cad798f9825935629771f7b7540d4b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell subscribers their subscriptions stop paying once their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: exec-sig
  source: '0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39'
  file: Subscription.sol
  line: 595
  has: address signer = getSubscriptionSigner(subscriptionHash, signature);
  says: executeSubscription recovers the signer of the subscription hash
  for:
  - action
  - justification
  - what
- id: exec-match
  source: '0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39'
  file: Subscription.sol
  line: 600
  has: require(signer == from, "Invalid Signature");
  says: the recovered signer must be the subscriber
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel-match
  source: '0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39'
  file: Subscription.sol
  line: 566
  has: require(signer == from
  says: a cancellation must also be signed by the subscriber
  for:
  - what
- id: pull
  source: '0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39'
  file: Subscription.sol
  line: 624
  has: ERC20(tokenAddress).transferFrom(from,to,tokenAmount);
  says: the payment is pulled from the subscriber's own wallet to the publisher
  for:
  - evidence-1
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb9281ce, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Subscription contract (tokensubscription.com), not a payment channel: each period it re-checks the
    subscriber''s one ECDSA signature before pulling the next payment. Moved from signature-rechecked (MEDIUM PQ-15)
    to signed-shortcut-lost, INFORMATIONAL PQ-19: the subscriber can already stop the payments without migrating
    (a signed cancel, or its token allowance), so a migration only stops payments and locks nothing. The refuter
    agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSubscription and cancelSubscription require ECDSA signer == from (Subscription.sol:600, 566) and pull via transferFrom(from,to) (line 624); no ERC-1271 path"
  claims: "a6504520d9d308f35e2cbe1f957b4419b41bf7e6a818a178e7359da07ad35959"
related: []
---

## What happens

This subscription contract pulls a token payment from the subscriber to the publisher each period, on the subscriber's one signed ECDSA authorisation. Each payment and each signed cancellation re-checks that signature, so both stop for a subscriber whose account takes real code.

## Evidence

- [executeSubscription](https://etherscan.io/address/0xcb9281ce2a2ce7a979effb8cf45697c78b1f8b39#code) requires the recovered signer to equal the subscriber, then pulls the tokens from the subscriber's wallet.

## Reviewer notes

### Mechanism

executeSubscription (lines 582-650) hashes the subscription terms, recovers the signer with ECDSA (line 595, via getSubscriptionSigner, line 510, and ECDSA.recover, line 75) and requires it to equal from (line 600); it then calls transferFrom(from, to, tokenAmount) on the token (line 624). cancelSubscription (lines 548-573) does the same check (line 566). The contract holds no funds: payments go straight from the subscriber's wallet to the publisher. At the block the deployer's terms are open (requiredTokenAddress zero, requiredToAddress = author 0x34aa3f35, an EIP-7702 delegated account).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a rated finding (signature rechecked later): the subscriber can already stop the payments without migrating (signed cancel, or the token allowance it alone sets), so migrating adds nothing for the publisher.
- Ruled out: an ERC-1271 path for subscribers with code: none in executeSubscription or cancelSubscription.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called directly with all gas (line 75).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
