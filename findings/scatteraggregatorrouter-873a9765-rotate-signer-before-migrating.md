---
id: scatteraggregatorrouter-873a9765-rotate-signer-before-migrating
format: 2
title: Affiliate-fee fills stop if the fee authorizer takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the fee authorizer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x873a9765328963a6ab2e062235cfb3a4b0ebf82b"
  name: "ScatterAggregatorRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x873a9765328963a6ab2e062235cfb3a4b0ebf82b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8952caf7e5bf1fe63ebe94148ca802f3ef127c98"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh fee authorizer with setFeeAuthorizer before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x873a9765328963a6ab2e062235cfb3a4b0ebf82b"
  file: "src/ScatterAggregatorRouter.sol"
  line: 867
  has: "if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();"
  says: "a fee authorization must recover to the stored fee authorizer"
  for: [what, evidence-1]
- id: setter
  source: "0x873a9765328963a6ab2e062235cfb3a4b0ebf82b"
  file: "src/ScatterAggregatorRouter.sol"
  line: 818
  has: "function setFeeAuthorizer(address newFeeAuthorizer) external onlyOwner {"
  says: "the owner replaces the fee authorizer"
  for: [justification, action]
- id: authorizer
  call: "0x873a9765328963a6ab2e062235cfb3a4b0ebf82b"
  fn: "feeAuthorizer()(address)"
  is: "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383"
  says: "the fee authorizer is 0x1f28...9383"
  for: [evidence-2]
- id: authorizer-code
  code: "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383"
  is: "empty"
  says: "the fee authorizer is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source line 867 requires ECDSA.recover == feeAuthorizer, setFeeAuthorizer (818) is onlyOwner, authorizer is a plain key; no other fee-auth path, so PQ-17 fits."
  claims: "01098966fd0dceb49841128af1b0b2acf5ff96331fee0f7af74d6a7006ce4825"
related: []
---

## What happens

This order router accepts a fee-authorization signature from its fee authorizer, recovered with ECDSA. If that signer's account takes real code, fills that carry an affiliate fee stop until the owner sets another authorizer; fills without one still work.

## Evidence

- [_validateFeeAuthorization](https://etherscan.io/address/0x873a9765328963a6ab2e062235cfb3a4b0ebf82b#code) recovers the fee authorization and requires the stored fee authorizer.
- [setFeeAuthorizer](https://etherscan.io/address/0x873a9765328963a6ab2e062235cfb3a4b0ebf82b#code) is the owner's.

## Reviewer notes

### Mechanism

_validateFeeAuthorization (851-868) recovers the EIP-712 fee-authorization digest and requires it to equal feeAuthorizer (867); it runs only when a fill names an affiliate. setFeeAuthorizer (818-822) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 42 of the post-snapshot rows (#465, task #1436).
- The fee authorizer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
