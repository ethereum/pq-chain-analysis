---
id: subscription-82778145-entry-by-own-signature-only
format: 2
title: Subscribers whose accounts take real code can no longer pay subscriptions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a subscriber moves its account to real code; each payment leaves the subscriber's
  own balance.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0x82778145802146916d28cb267eb13c7ee041b5e1#code
  copies: 2
  family: ff45606b323a766361bf2d5451ebea23
  upgradeable: 'no'
  admin: '0xa544f214d900969a850e57f85fc37c91a160db91'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: ecrecover
  source: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  file: Subscription.sol
  line: 75
  has: return ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the plain ecrecover precompile
  for:
  - what
- id: signer
  source: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  file: Subscription.sol
  line: 660
  has: address signer = getSubscriptionSigner(subscriptionHash, signature);
  says: executeSubscription recovers the signer of the subscription hash
  for:
  - evidence-1
- id: match
  source: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  file: Subscription.sol
  line: 663
  has: require(signer == from, "Invalid Signature");
  says: the recovered address must equal the subscriber named in the call
  for:
  - evidence-1
  - justification
  - what
- id: period
  source: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  file: Subscription.sol
  line: 678
  has: nextValidTimestamp[subscriptionHash] = block.timestamp.add(periodSeconds);
  says: each execution opens the next period, so payments recur
  for:
  - what
- id: pull
  source: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  file: Subscription.sol
  lines:
  - 682
  - 685
  has: ERC20(tokenAddress).transferFrom(from,to,tokenAmount),
  says: the payment is pulled from the subscriber to the publisher by transferFrom and must succeed
  for:
  - evidence-2
  - justification
  - what
- id: req-check
  source: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  file: Subscription.sol
  line: 672
  has: require( requiredToAddress == address(0) || to == requiredToAddress );
  says: a publisher requirement of zero lets any publisher through
  for:
  - what
- id: live
  code: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: no1271
  bytecode: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: req-to
  call: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  fn: requiredToAddress()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no publisher is required
  for:
  - what
- id: req-token
  call: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  fn: requiredTokenAddress()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no token is required
  for:
  - what
- id: req-amount
  call: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  fn: requiredTokenAmount()(uint256)
  args: []
  is: '0'
  says: no amount is required
  for:
  - what
- id: req-period
  call: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  fn: requiredPeriodSeconds()(uint256)
  args: []
  is: '0'
  says: no period is required
  for:
  - what
- id: req-gas
  call: '0x82778145802146916d28cb267eb13c7ee041b5e1'
  fn: requiredGasPrice()(uint256)
  args: []
  is: '0'
  says: no relayer fee is required
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-82778145, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    Subscription pays a subscription only on the subscriber''s own ECDSA signature, with no ERC-1271 path and no
    direct-call twin. Live: every publisher requirement reads zero. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSubscription requires the recovered signer to equal from (Subscription.sol:663), has no ERC-1271 path or direct twin, and all publisher requirements read zero at the block"
  claims: "7f0814e2f93ed7f56b6bce4ab319eb93c72fe4fe65761f9d7a9c7cdba9d69106"
related: []
---

## What happens

Anyone can submit a subscriber's ECDSA signature here to pull a recurring token payment to the publisher it names; no setting limits the publisher or token at the block. A subscriber whose account takes real code stops matching and can no longer pay here; an EIP-7702 delegation keeps working.

## Evidence

- [executeSubscription](https://etherscan.io/address/0x82778145802146916d28cb267eb13c7ee041b5e1#code) requires the recovered address to equal the subscriber named in the call, with no ERC-1271 check.
- [Each payment](https://etherscan.io/address/0x82778145802146916d28cb267eb13c7ee041b5e1#code) is a transferFrom from the subscriber to the publisher, so the subscriber's allowance limits it.

## Reviewer notes

### Mechanism

executeSubscription hashes the terms (getSubscriptionHash, lines 544-568), recovers the signer through getSubscriptionSigner (line 579, plain ecrecover at line 75) and requires it to equal the subscriber `from` (line 663). It then requires the period to have passed (lines 665-668) and the terms to match the publisher requirements set in the constructor (lines 672-676, zero means any), advances nextValidTimestamp (line 678), which isSubscriptionActive reports to other contracts (lines 537-538), and pulls tokenAmount from the subscriber to the publisher (line 683) and gasPrice to the caller (line 709). No function lets the subscriber advance its subscription by a direct call. Ownable's owner functions are renounceOwnership and transferOwnership (lines 217, 226); none touches the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for subscribers with code: the source has none and the runtime code lacks the selector 0x1626ba7e.
- Ruled out: a signature others rely on (voided-by-migration): the publisher relies on it, but the subscriber can already stop payments without migrating by lowering its allowance (line 683).
- Ruled out: a direct twin: no function lets the subscriber pay or advance its subscription by a direct call; a plain token transfer does not update nextValidTimestamp (line 678).
- Ruled out: a gas amount fixed in code: ecrecover at line 75 is a plain call with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
