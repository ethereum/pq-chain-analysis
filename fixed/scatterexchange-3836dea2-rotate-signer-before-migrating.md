---
id: scatterexchange-3836dea2-rotate-signer-before-migrating
format: 2
title: "Affiliate-fee fills stop if the exchange's authorizer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the fee authorizer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3836dea2087a7549d5c387aef18191c38215bcaa"
  name: "ScatterExchange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3836dea2087a7549d5c387aef18191c38215bcaa#code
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
  source: "0x3836dea2087a7549d5c387aef18191c38215bcaa"
  file: "src/ScatterExchange.sol"
  line: 457
  has: "if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();"
  says: "a fee authorization must recover to the stored fee authorizer"
  for: [what, evidence-1]
- id: setter
  source: "0x3836dea2087a7549d5c387aef18191c38215bcaa"
  file: "src/ScatterExchange.sol"
  line: 285
  has: "function setFeeAuthorizer(address newFeeAuthorizer) external onlyOwner {"
  says: "the owner replaces the fee authorizer"
  for: [justification, action]
- id: authorizer
  call: "0x3836dea2087a7549d5c387aef18191c38215bcaa"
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
  note: "tools/verify_card.py, another model, from --prepare: _validateFeeAuthorization (ScatterExchange.sol:457) recovers the fee authorizer by ECDSA for affiliate fills; setFeeAuthorizer (285) is onlyOwner; authorizer is a plain key."
  claims: "25c528b223bd042b9b7d376dd2cf1e03851999fdfb90a04759793ad1beef3e0c"
related: []
---

## What happens

This order book accepts a fee-authorization signature from its fee authorizer, recovered with ECDSA. If that signer's account takes real code, fills that carry an affiliate fee stop until the owner sets another authorizer.

## Evidence

- [_validateFeeAuthorization](https://etherscan.io/address/0x3836dea2087a7549d5c387aef18191c38215bcaa#code) recovers the fee authorization and requires the stored fee authorizer.
- [setFeeAuthorizer](https://etherscan.io/address/0x3836dea2087a7549d5c387aef18191c38215bcaa#code) is the owner's.

## Reviewer notes

### Mechanism

_validateFeeAuthorization (438-458) recovers the EIP-712 fee-authorization digest and requires it to equal feeAuthorizer (457); it runs only when a fill names an affiliate. setFeeAuthorizer (285-288) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 75 of the post-snapshot rows (#465, task #1436).
- The fee authorizer is a plain key with nonce 1; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
