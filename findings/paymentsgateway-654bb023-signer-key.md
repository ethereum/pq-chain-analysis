---
id: paymentsgateway-654bb023-signer-key
format: 2
title: "Payments gateway accepts payment requests its owner's key signs"
status: confirmed
severity: LOW
justification: "A forged request only sets the terms of a payment its sender makes; the owner can move to another key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x654bb023bc21e69de646b4cf350df20d18f5093a"
  name: "PaymentsGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x654bb023bc21e69de646b4cf350df20d18f5093a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1629ce9df01b10e7cf8837f559037a49d983aa10"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on payment requests in the next version."
evidence_level: source
checks:
- id: "recover"
  source: "0x654bb023bc21e69de646b4cf350df20d18f5093a"
  file: "src/PaymentsGateway.sol"
  line: 314
  has: "address recovered = digest.recover(signature);"
  says: "_verifyTransferStart recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x654bb023bc21e69de646b4cf350df20d18f5093a"
  file: "src/PaymentsGateway.sol"
  line: 315
  has: "bool valid = recovered == owner() && !processed[req.transactionId];"
  says: "the recovered address must be its owner"
  for:
  - evidence-1
  - what
- id: "setter"
  selector: "0x654bb023bc21e69de646b4cf350df20d18f5093a"
  fn: "transferOwnership(address)"
  says: "the code has transferOwnership"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x654bb023bc21e69de646b4cf350df20d18f5093a"
  fn: "owner()(address)"
  is: "0x1629ce9df01b10e7cf8837f559037a49d983aa10"
  says: "Its owner is 0x1629ce9df01b10e7cf8837f559037a49d983aa10 at the block"
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyTransferStart recovers with ECDSA (314) and requires owner() (315); it gates only the terms of a payment its sender makes"
  claims: "8f701b52bfa329e533f2c76df65cde4d8522378e65f141ca2434ce7af72343eb"
related:
- paymentsgateway-654bb023-rotate-signer-before-migrating
---

## What happens

This gateway forwards a customer's payment when the request carries the owner's ECDSA signature. A quantum attacker who derives that key can make its own payment requests look genuine. A customer still has to send each payment.

## Evidence

- [_verifyTransferStart](https://etherscan.io/address/0x654bb023bc21e69de646b4cf350df20d18f5093a#code) recovers the signature with ECDSA and accepts only its owner.
- [transferOwnership](https://etherscan.io/address/0x654bb023bc21e69de646b4cf350df20d18f5093a#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verifyTransferStart (src/PaymentsGateway.sol, line 297) recovers a signer on line 314 and tests it on line 315 against its owner (owner() returns 0x1629ce9df01b10e7cf8837f559037a49d983aa10). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Rated LOW (exposure rubric): the signature only approves the terms of a payment that its sender makes with its own money.

### Checks

- eth_getCode at block 26,700,000: 5,086 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x1629ce9df01b10e7cf8837f559037a49d983aa10
- Sourcify for 0x654bb023bc21e69de646b4cf350df20d18f5093a: verified, name PaymentsGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
