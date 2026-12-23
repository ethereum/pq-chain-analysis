---
id: paymentrouter-601fcc32-rotate-signer-before-migrating
format: 2
title: Payment signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x601fcc32852ec34344812931f7869794cca03372'
  name: PaymentRouter
  code: verified
  code_url: https://etherscan.io/address/0x601fcc32852ec34344812931f7869794cca03372#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x601fcc32852ec34344812931f7869794cca03372'
  file: src/PaymentRouter.sol
  line: 13
  has: contract PaymentRouter is IPaymentRouter
  says: the contract declaration
  for:
  - name
- id: recover
  source: '0x601fcc32852ec34344812931f7869794cca03372'
  file: src/PaymentRouter.sol
  line: 113
  has: return ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x601fcc32852ec34344812931f7869794cca03372'
  file: src/PaymentRouter.sol
  line: 169
  has: require(recovered == signer, InvalidSignature());
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: id-guard
  source: '0x601fcc32852ec34344812931f7869794cca03372'
  file: src/PaymentRouter.sol
  line: 143
  has: require(!isUsed[params.id], InvalidId());
  says: a payment id can be used once
  for:
  - notes
- id: expiry-guard
  source: '0x601fcc32852ec34344812931f7869794cca03372'
  file: src/PaymentRouter.sol
  line: 153
  has: require(params.expirationTimestamp >= block.timestamp, Expired());
  says: the payment must not be expired
  for:
  - notes
- id: setter
  source: '0x601fcc32852ec34344812931f7869794cca03372'
  file: src/PaymentRouter.sol
  line: 96
  has: function changeSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x601fcc32852ec34344812931f7869794cca03372'
  fn: signer()(address)
  is: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  is: empty
  says: the signer holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x601fcc32852ec34344812931f7869794cca03372'
  fn: owner()(address)
  is: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
  is: empty
  says: the owner holds no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x601fcc32, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer moves to real code; the owner can replace that key
    first.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (line 113) and require(recovered == signer) (line 169) in _pay, changeSigner onlyOwner (line 96), signer no code and nonce 0 are all read; no ERC-1271 or pause found in source."
  claims: "999322b22a8dd7363567cbf0376775723012e119c1a7eedb5fa3a9af74d2b297"
related: []
---

## What happens

The router recovers an ECDSA signature over each payment and requires it to match the stored signer. That signer is an account with no code that has sent no transaction. If it moves to real code, its signatures stop working until the owner changes the signer.

## Evidence

- [The signature check](https://etherscan.io/address/0x601fcc32852ec34344812931f7869794cca03372#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

recover (check recover) uses ECDSA over the typed-data hash; the payment function compares the result with the stored signer (check compare). The owner-only setter (check setter) replaces it; the owner read by check owner has no code (owner-code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No guard other than an unused id and an unexpired timestamp was read on the signed path (checks id-guard, expiry-guard); no global pause or flag is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
