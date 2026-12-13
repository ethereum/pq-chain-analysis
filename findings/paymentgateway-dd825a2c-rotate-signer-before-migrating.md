---
id: paymentgateway-dd825a2c-rotate-signer-before-migrating
format: 2
title: Payments stop if the payment authorizer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer's account takes real code; an admin can replace the authorizer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd825a2cd91968dcd2352250fa144304e005160a'
  name: PaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0x4dc0ec57a63510ce42ad6bf92461754224169ed2#code
  proxy_of: '0x4dc0ec57a63510ce42ad6bf92461754224169ed2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the payment authorizer with setPaymentAuthorizer before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4dc0ec57a63510ce42ad6bf92461754224169ed2'
  file: src/PaymentGateway.sol
  lines:
  - 362
  - 365
  has: address recoveredSigner = ECDSA.recover(digest, authorizationSignature);
  says: the authorization is recovered with ECDSA and must equal the stored authorizer, else the payment reverts
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x4dc0ec57a63510ce42ad6bf92461754224169ed2'
  file: src/PaymentGateway.sol
  line: 259
  has: IERC20(paymentToken).safeTransferFrom(msg.sender, treasury, totalAmount);
  says: a payment moves the payer's tokens to the operator's treasury; the gateway holds none
  for:
  - what
  - whose
- id: setter
  source: '0x4dc0ec57a63510ce42ad6bf92461754224169ed2'
  file: src/PaymentGateway.sol
  lines:
  - 139
  - 145
  has: function setPaymentAuthorizer(address newPaymentAuthorizer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin can replace the payment authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  call: '0xdd825a2cd91968dcd2352250fa144304e005160a'
  fn: paymentAuthorizer()(address)
  is: '0xcB033613c4539a4E869DB6830260ee9435001f06'
  says: the stored payment authorizer at the block
  for:
  - what
- id: authcode
  code: '0xcb033613c4539a4e869db6830260ee9435001f06'
  is: empty
  says: the authorizer has no code at the block
  for:
  - what
- id: paused
  call: '0xdd825a2cd91968dcd2352250fa144304e005160a'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - what
- id: admin1
  call: '0xdd825a2cd91968dcd2352250fa144304e005160a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd76e8cbca85207f79f9f02e03b40d1a088a1625f'
  is: true
  says: 0xd76e...625f holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin2
  call: '0xdd825a2cd91968dcd2352250fa144304e005160a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x23163b5c6ebb4f934544258bc2281bbc1aa3954e'
  is: true
  says: 0x2316...954e holds the admin role at the block
  for:
  - evidence-2
  - what
- id: adminnonce
  nonce: '0xd76e8cbca85207f79f9f02e03b40d1a088a1625f'
  is: 3
  says: the first admin has sent transactions; it is a live key
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dd825a2c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaymentGateway proxy (verified): payBatch accepts only authorizations that ECDSA-recover to the
    stored authorizer 0xcB03…1f06 (no code), no ERC-1271; admins (two accounts without code) can replace it with
    setPaymentAuthorizer; not paused; payments go from payer to treasury, so liveness. PQ-17, INFORMATIONAL (re-rated
    from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payBatch requires ECDSA.recover to equal paymentAuthorizer (PaymentGateway.sol:362-365, no ERC-1271); admins with live keys can replace it via setPaymentAuthorizer (139-148); node confirms state"
  claims: "baff97267109cdd32c13292a186cfb241d019b277c9c582c86b299e54b150eda"
related: []
---

## What happens

This gateway takes token payments for products only with an ECDSA signature from its stored payment authorizer. If that account takes real code, every payment reverts; an EIP-7702 delegation keeps working. It is not paused and its admins can replace the authorizer.

## Evidence

- [payBatch](https://etherscan.io/address/0x4dc0ec57a63510ce42ad6bf92461754224169ed2#code) recovers the authorization with ECDSA and reverts unless it is the stored authorizer.
- [setPaymentAuthorizer](https://etherscan.io/address/0x4dc0ec57a63510ce42ad6bf92461754224169ed2#code) lets an admin set a new authorizer; two admin keys hold that role.

## Reviewer notes

### Mechanism

The proxy runs PaymentGateway (UUPS). payBatch (lines 211-262) requires msg.sender to be the expected payer, then _validatePaymentAuthorization (lines 334-366) recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and reverts with InvalidAuthorizationSignature unless the result equals the stored paymentAuthorizer (0xcB03...1f06, an account with no code and nonce 0 at the block). Only then are the product totals checked and the payment token pulled from the payer to the treasury. setPaymentAuthorizer (lines 139-148, DEFAULT_ADMIN_ROLE) replaces the authorizer; two accounts hold that role at the block (0xd76e...625f, nonce 3, and 0x2316...954e, nonce 0, both without code). The same role can upgrade the implementation (_authorizeUpgrade, lines 276-280).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: _validatePaymentAuthorization compares only the ECDSA result (lines 362-365), and the implementation's source has no isValidSignature call.
- Ruled out: a paused or unconfigured gateway: paused() is false and paymentAuthorizer is set at the block; products 1 to 3 exist and are active.
- Ruled out: a payer's own migration: the payer is checked as msg.sender (line 226), not by signature, so a payer with real code still pays.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA's ecrecover call, which forwards the available gas.
- Ruled out: an unused implementation: this address is the live EIP-1967 proxy, initialized with its own admins, authorizer and products.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
