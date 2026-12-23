---
id: contract-a977c8e3-signed-shortcut-lost
format: 2
title: Token subscriptions stop for subscribers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a subscriber moves to real code; it can already stop pulls by revoking its allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  code: bytecode
  code_url: https://etherscan.io/address/0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d#code
  copies: 7
  family: 9e80fa8c17d698d8d16ec33b7cb76872
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask subscribers to cancel and pay directly before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: exec
  selector: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)
  says: the code has executeSubscription
  for:
  - evidence-1
  - justification
  - what
- id: allowance
  selector: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  fn: allowance(address,address)
  says: the code reads the subscriber's token allowance
  for:
  - justification
- id: pull
  bytecode: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  has: 6e205472616e7366657246726f6d206661696c6564
  says: executeSubscription pulls with transferFrom ('TransferFrom failed')
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the code hashes an Ethereum signed message for recovery
  for:
  - evidence-1
  - what
- id: notready
  bytecode: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  has: 537562736372697074696f6e206973206e6f74207265616479206f7220636f6e
  says: executeSubscription reverts when the subscription is not ready
  for:
  - what
- id: cancel
  bytecode: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  has: 496e76616c6964205369676e617475726520666f722073756273637269707469
  says: cancelSubscription requires a valid signature
  for:
  - action
  - what
- id: sender
  bytecode: '0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d'
  has: 6d73672e73656e646572206973206e6f74207468652073756273637269626572
  says: cancelSubscription also requires the subscriber as caller
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-a977c8e3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified EIP-1337 token-subscription contract: executeSubscription recovers the subscriber''s
    one-time signature (all gas forwarded) and pulls tokens with transferFrom; cancelSubscription also needs the
    signature. Moved signature-rechecked MEDIUM -> signed-shortcut-lost INFORMATIONAL PQ-19: not PQ-15, since the
    subscriber can stop the pulls at any time without migrating by lowering its allowance (patterns.md step 2: then
    a notice); a subscriber that moves its account to code loses the signed pull and the signed cancel and keeps
    paying directly. Candidate on bytecode evidence. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec, pull, prefix, cancel and sender checks hold on the node; bytecode has no fixed address key and no isValidSignature (1626ba7e), so only the subscriber's ECDSA signature counts"
  claims: "8a024abeed54126bb724d19e88442e2f289acde70b3d33ad2f47d9f01d604c06"
related: []
---

## What happens

This contract pulls recurring token payments from a subscriber who signed the subscription once with ECDSA. Once the subscriber's account has real code, the signature no longer recovers and the pulls and signed cancel stop; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa977c8e3b7127e4c1b71d4ad43b5d25c133a400d#code) has executeSubscription, a signed-message recovery and a transferFrom pull.

## Reviewer notes

### Mechanism

Unverified bytecode with the EIP-1337 token-subscription interface: executeSubscription, isSubscriptionReady, getSubscriptionHash, getSubscriptionSigner, cancelSubscription, author and the required* settings. getSubscriptionSigner recovers an Ethereum-signed-message hash through the precompile with all remaining gas (CALL with GAS, no fixed amount). executeSubscription reverts with 'Subscription is not ready or conditions of transction are not met' and pulls the tokens with transferFrom from the subscriber ('TransferFrom failed'). cancelSubscription requires a valid signature ('Invalid Signature for subscription cancellation') and that the caller is the subscriber. At the block, requiredToAddress is the author 0x664f...c4d2 (an account without code), and requiredTokenAddress, amount, period and gas price are zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: signature-rechecked (rated): the subscriber can stop the pulls at any time without migrating by lowering its allowance on the token, since the pull is a transferFrom, so the recipient never held a payment the subscriber could not take back.
- Ruled out: fixed-gas-recovery: the recovery call passes GAS, not a constant.

### Questions

- Has any subscription been executed through this address (its event logs), and does any subscriber still hold an allowance to it? Without logs the card cannot say it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
