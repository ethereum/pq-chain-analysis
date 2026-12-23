---
id: subscription-1e759be8-signed-shortcut-lost
format: 2
title: Token subscriptions stop for subscribers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a subscriber moving to real code loses the signed payments; it still controls its tokens directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0x1e759be854f7855ac7aba48b2c1c9b73b86ede70#code
  copies: 15
  family: 7d9cb58111f9c8b8e3a2a06f7c3bc6b5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell subscribers that signed subscriptions stop once their account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  file: Subscription.sol
  line: 75
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-match
  source: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  file: Subscription.sol
  line: 612
  has: require(signer == from, "Invalid Signature");
  says: executeSubscription requires the recovered address to be the subscriber
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  file: Subscription.sol
  line: 637
  has: ERC20(tokenAddress).transferFrom(from,to,tokenAmount);
  says: the payment is pulled from the subscriber's own token balance
  for:
  - evidence-1
  - what
- id: cancel-match
  source: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  file: Subscription.sol
  line: 575
  has: require(signer == from, "Invalid Signature for subscription cancellation");
  says: cancelling needs the subscriber's signature
  for:
  - evidence-2
  - what
- id: cancel-sender
  source: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  file: Subscription.sol
  line: 578
  has: require(from == msg.sender, 'msg.sender is not the subscriber');
  says: cancelling needs a call from the subscriber itself
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - what
- id: author
  call: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  fn: author()(address)
  is: '0x004bb281B1C607e64A25E9465B86F1B067C0cb7f'
  says: the author at the block
  for:
  - what
- id: to
  call: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  fn: requiredToAddress()(address)
  is: '0x004bb281B1C607e64A25E9465B86F1B067C0cb7f'
  says: every payment must go to the author
  for:
  - what
- id: period
  call: '0x1e759be854f7855ac7aba48b2c1c9b73b86ede70'
  fn: requiredPeriodSeconds()(uint256)
  is: 43200
  says: the period is 12 hours
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-1e759be8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Subscription (verified): payments and cancels are accepted only after a plain ecrecover of the subscriber;
    no ERC-1271. Moved signature-rechecked MEDIUM PQ-15 -> signed-shortcut-lost INFORMATIONAL PQ-19: the subscriber
    can already stop every payment without migrating (revoke the allowance, cancel), so the publisher loses nothing
    it could rely on (patterns.md step 2, taken back). Candidate: whether any subscription ever ran (logs only).
    Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSubscription requires ecrecover == from (Subscription.sol:612) before transferFrom (637); no ERC-1271; the subscriber can still pay or revoke its allowance directly on the token"
  claims: "5feddb981e6c9670a111f98f6ab0b229196bcdae235c8780cddb4f5c01234cfe"
related: []
---

## What happens

This contract pulls a token payment every 12 hours from a subscriber to its author, against the subscriber's ECDSA signature. A subscriber whose account takes real code can no longer be charged or cancel through it; an EIP-7702 delegation keeps working.

## Evidence

- [executeSubscription](https://etherscan.io/address/0x1e759be854f7855ac7aba48b2c1c9b73b86ede70#code) recovers the signer with ECDSA and requires it to equal the subscriber before each pull.
- [cancelSubscription](https://etherscan.io/address/0x1e759be854f7855ac7aba48b2c1c9b73b86ede70#code) needs both the subscriber's signature and a call from the subscriber.

## Reviewer notes

### Mechanism

getSubscriptionSigner (Subscription.sol, line 513) recovers the signer of the subscription hash with ECDSA (line 75). executeSubscription requires the recovered address to equal from (line 612), then calls transferFrom on the token from the subscriber to the publisher (line 637). The constructor's requirements are set at the block: the publisher is the author, the period 43,200 seconds. cancelSubscription requires the signature (line 575) and msg.sender == from (line 578). No ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its subscription can no longer be executed; the subscriber keeps its tokens and its token allowance, which it controls directly on the token.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a signature another party relied on and the contract checks later (the old rating): the publisher holds a signed subscription, but the subscriber can already stop every future payment without migrating, by revoking its token allowance or calling cancelSubscription; migrating adds nothing for the publisher.
- Ruled out: funds locked: the contract holds no ETH and no priced tokens, and its fallback reverts; payments go straight from the subscriber to the publisher.
- Ruled out: an ERC-1271 path for subscribers with code: neither isValidSignature selector is in the code.

### Questions

- Has any subscription ever been executed at this address (ExecuteSubscription logs), and is any still active? No transaction called it in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
