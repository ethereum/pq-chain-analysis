---
id: contract-183ab69c-signed-shortcut-lost
format: 2
title: Subscribers with real code lose signed token subscriptions here
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a subscriber with real code can revoke the allowance and pay directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x183ab69cee81bf518d5c56d114a7749db412be3f'
  code: bytecode
  code_url: https://etherscan.io/address/0x183ab69cee81bf518d5c56d114a7749db412be3f#code
  copies: 93
  family: c37661add9d3167a34822ea13d8884aa
  upgradeable: 'no'
  admin: '0x587fb98e404a18503a24cf19abb1887704beb407'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell subscribers to cancel or revoke the allowance, and to pay by direct transfer, before moving their accounts
  to real code.
evidence_level: bytecode
checks:
- id: exec
  selector: '0x183ab69cee81bf518d5c56d114a7749db412be3f'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)
  says: the signed subscription is executed by executeSubscription
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: cancel
  selector: '0x183ab69cee81bf518d5c56d114a7749db412be3f'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)
  says: a subscription can be cancelled with cancelSubscription
  for:
  - action
  - evidence-1
- id: pull
  bytecode: '0x183ab69cee81bf518d5c56d114a7749db412be3f'
  has: 23b872dd
  says: the code pulls tokens with ERC-20 transferFrom, which needs the subscriber's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: to
  call: '0x183ab69cee81bf518d5c56d114a7749db412be3f'
  fn: requiredToAddress()(address)
  is: '0x587fb98e404a18503a24cf19abb1887704beb407'
  says: payments go to the owner's address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-183ab69c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified Groundhog-style subscription contract: executeSubscription and cancelSubscription recover
    the subscriber''s signature (from named in the call; all gas, no ERC-1271) and pull tokens with transferFrom
    to the payee (owner). Moved signature-rechecked MEDIUM -> signed-shortcut-lost INFORMATIONAL PQ-19: not PQ-15,
    since the subscriber can revoke its allowance at any time without migrating (patterns.md step 2: then a notice);
    a subscriber whose account takes code loses the signed subscription and pays directly instead. The first author
    proposed a removal and its refuter agreed; the reader did not accept it and sent the row back with feedback.md;
    the second author wrote this card and its refuter agreed. Candidate on bytecode evidence.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec, cancel and pull checks hold on the node; bytecode has no fixed key or isValidSignature (no 1626ba7e), only ecrecover over the subscriber's eth_sign hash"
  claims: "01f6f673dd6fdd6b3170372c9657ae35e5c0c5a2156e13012676383fd3274e33"
related: []
---

## What happens

This subscription contract pulls a subscriber's tokens each period with transferFrom when a signed subscription is executed. A subscriber whose account takes real code can no longer start or run a signed subscription; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x183ab69cee81bf518d5c56d114a7749db412be3f#code) has executeSubscription and cancelSubscription taking a signature, and calls transferFrom.

## Reviewer notes

### Mechanism

Unverified code of the Groundhog-style Subscription kind. executeSubscription(from, to, token, tokenAmount, periodSeconds, gasPrice, nonce, signature) checks the subscriber's signature and pulls tokenAmount with ERC-20 transferFrom from the subscriber, using the subscriber's allowance. cancelSubscription takes the same arguments and a signature. Payments go to requiredToAddress, which is the owner's address at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 93 addresses run this code.
- Ruled out: signature-rechecked (PQ-15): the subscriber can stop every future pull without migrating, by revoking the token allowance, so no party holds a signature it cannot lose.
- Ruled out: funds locked: the contract pulls from the subscriber's wallet per period; it holds no subscriber balance in the path read.

### Questions

- Without verified source, whether cancelSubscription also needs the subscriber's ECDSA signature (as in Groundhog's source) is read from the selector only; if it does, a subscriber with real code cancels only by revoking the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
