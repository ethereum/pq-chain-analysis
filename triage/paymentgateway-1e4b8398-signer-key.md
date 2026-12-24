---
id: paymentgateway-1e4b8398-signer-key
format: 2
title: "Payment gateway accepts orders one ECDSA key signs"
status: candidate
severity: LOW
justification: "A forged signature only sets the terms of the payer's own payment; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f"
  name: "PaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on orders in the next version."
evidence_level: source
checks:
- id: "recover"
  source: "0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f"
  file: ".deps/mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 250
  has: "address recovered = ECDSA.recover(digest, signature);"
  says: "_verifyPayment recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f"
  file: ".deps/mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 251
  has: "if (recovered == address(0)) revert InvalidSignature();"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f"
  file: ".deps/mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 167
  has: "function updateSigner"
  says: "updateSigner changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f"
  fn: "getSigner()(address)"
  is: "0x375de46e940089333639a2f6f8cd8d0ae0e082df"
  says: "The signer it keeps in storage is 0x375de46e940089333639a2f6f8cd8d0ae0e082df at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f"
  fn: "owner()(address)"
  is: "0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- paymentgateway-1e4b8398-rotate-signer-before-migrating
---

## What happens

This gateway passes a customer's payment to a receiver when one stored key has signed the order with ECDSA. A quantum attacker who derives that key can make its own orders look genuine. A customer still has to send each payment.

## Evidence

- [_verifyPayment](https://etherscan.io/address/0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [updateSigner](https://etherscan.io/address/0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verifyPayment (.deps/mvp-solidity-contracts/src/PaymentGateway.sol, line 223) recovers a signer on line 250 and tests it on line 251 against the signer it keeps in storage (getSigner() returns 0x375de46e940089333639a2f6f8cd8d0ae0e082df). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (.deps/mvp-solidity-contracts/src/PaymentGateway.sol, line 167) writes it. Rated LOW (exposure rubric): the signature only sets the terms of a payment that its sender makes with its own money.

### Checks

- eth_getCode at block 26,700,000: 9,875 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab
- Sourcify for 0x1e4b8398ca9963b157e5cef72f0ac3a114f2453f: verified, name PaymentGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
