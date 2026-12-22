---
id: paymentcontract-8cf43047-entry-by-own-signature-only
format: 2
title: A subscription is created by a call that checks a signature against the sender
status: candidate
severity: INFORMATIONAL
justification: The signed entry compares the recovered address with the sender argument and with msg.sender.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  name: PaymentContract
  code: verified
  code_url: https://etherscan.io/address/0x8cf430475ae48587f361eb6057b9eb68b0eb91b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x044fe9546ce3b24cb8b564ad0c5b548425475685'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: hdr
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 237
  has: function createSubscriptionIfSignatureMatch(
  says: the signed entry function header
  for:
  - what
- id: whole
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  lines:
  - 237
  - 268
  has: address signer = ECDSA.recover(hash, signature);
  says: the whole signed function recovers the signer
  for:
  - evidence-1
- id: recover
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 260
  has: address signer = ECDSA.recover(hash, signature);
  says: the signer is recovered from the signature
  for:
  - what
- id: ec
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 66
  has: return ecrecover(hash, v, r, s);
  says: the library recovery uses ecrecover
  for:
  - what
- id: cmp
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 262
  has: require(signer == sender,
  says: the recovered address must equal the sender argument
  for:
  - evidence-1
  - justification
  - what
- id: snd
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 263
  has: require(sender == msg.sender,
  says: the sender argument must equal msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 267
  has: _createSubscription(subscriptionId, tokens);
  says: the signed function calls the internal act
  for:
  - what
- id: pull
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 272
  has: _token.transferFrom(msg.sender, address(this), tokens);
  says: the internal act pulls tokens from msg.sender
  for:
  - what
- id: no1271
  bytecode: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  has: 1626ba7e
  absent: true
  says: the runtime bytes lack the ERC-1271 selector
  for:
  - notes
- id: store
  source: '0x8cf430475ae48587f361eb6057b9eb68b0eb91b3'
  file: PaymentContract.sol
  line: 274
  has: _subscriptions[subscriptionId] = Subscription(
  says: the internal act stores the subscription
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x8cf43047, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: The signed entry compares the recovered address with the sender argument
    and with msg.sender. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: lines 260-274 (recover, signer==sender, sender==msg.sender, transferFrom msg.sender, store) are read; the card states what it did not read as open questions."
  claims: "c8bd0686bbe604fc6efbf97f532ad7699b68bb7f697816348817c9019ff3bfab"
related: []
---

## What happens

createSubscriptionIfSignatureMatch recovers the signer with ECDSA and requires it to equal the sender argument and msg.sender. It then pulls tokens with transferFrom from msg.sender and stores the subscription.

## Evidence

- [createSubscriptionIfSignatureMatch](https://etherscan.io/address/0x8cf430475ae48587f361eb6057b9eb68b0eb91b3#code) recovers the signer, then requires it to equal the sender and msg.sender.

## Reviewer notes

### Mechanism

whole shows the signed function; recover and ec show the ECDSA recovery; cmp and snd compare the recovered address with sender and with msg.sender; act calls the internal function that pull shows moving tokens from msg.sender. no1271 reads that the runtime bytes lack the ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 selector in the runtime bytes: no1271 reads it absent.

### Questions

- Does any function other than createSubscriptionIfSignatureMatch register a subscription? The whole contract was read, but no check shows the absence.
- The deadline is a caller input signed with the request, so whether the path can run for a given request is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
