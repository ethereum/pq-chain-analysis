---
id: bfhzelgatewayv1-97390a8f-signer-key
format: 2
title: "Token sale sets its terms on one stored key's forgeable signature"
status: confirmed
severity: LOW
justification: "Forging it only gives a buyer better terms; the owner can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  name: "BFHZELGatewayV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x335944b36b02401fb35ca3aa64cc9468e5eb3742"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a sale contract that checks its terms with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  file: "BFHZELGatewayV1.sol"
  line: 478
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what]
- id: "match"
  source: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  file: "BFHZELGatewayV1.sol"
  line: 479
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  file: "BFHZELGatewayV1.sol"
  line: 354
  has: "function setValidater"
  says: "setValidater changes the signer"
  for: [evidence-2, what, notes]
- id: "guard-condition"
  source: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  file: "BFHZELGatewayV1.sol"
  line: 245
  has: "require(!_paused, \"Pausable: paused\");"
  says: "buyZEL, the signed entry, reverts unless this guard holds"
  for: [what]
- id: "guard-state"
  call: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  fn: "paused()(bool)"
  is: true
  says: "At the block paused() is true, so the guard fails"
  for: [what, evidence-2]
- id: "guard-setter"
  source: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  file: "BFHZELGatewayV1.sol"
  lines: [281, 282]
  has: "function unpause() public onlyOperator() whenPaused() {"
  says: "The owner can unpause it with unpause"
  for: [what, evidence-2]
- id: "owner"
  call: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  fn: "owner()(address)"
  is: "0x335944b36b02401fb35ca3aa64cc9468e5eb3742"
  says: "The owner is an account without code that can reopen it"
  for: [what, evidence-2]
- id: "owner-operator"
  call: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  fn: "isOperator(address)(bool)"
  args: ["0x335944b36b02401fb35ca3aa64cc9468e5eb3742"]
  is: true
  says: "The owner is an operator, so it can unpause"
  for: [what, evidence-2]
- id: "set-signer"
  call: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x335944b36b02401fb35ca3aa64cc9468e5eb3742"
  is: "0x"
  says: "the operator can store another signer"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action]
- id: "own-eth"
  source: "0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8"
  file: "BFHZELGatewayV1.sol"
  lines: [393, 395]
  has: "require(_referralBasisPoint + ethBackBasisPoint <= BASE, \"Invalid basis points\");"
  says: "the signed referral share plus the ETH back cannot exceed the buyer's own payment, which must be one of the listed amounts"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyZEL is paused and checks validater's ECDSA signature over buyer and referral terms; referral plus ETH back stay within the buyer's own payment (393-395); the operator replaces the signer"
  claims: "1679aa99fd45503ed35ac7b882a4f1f906ecc2efc37be1630b4be1552c9965ee"
related:
- bfhzelgatewayv1-97390a8f-rotate-signer-before-migrating
---

## What happens

This gateway sells game tokens for ETH on terms that one stored key signs with ECDSA. It is paused, and the operator can reopen it. A quantum attacker who derives that key can sign itself the best terms on its own purchase.

## Evidence

- [validateSig](https://etherscan.io/address/0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater and unpause](https://etherscan.io/address/0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8#code) change the signer and unpause the gateway, which is paused; the owner, an operator, can call them.

## Reviewer notes

### Mechanism

validateSig (BFHZELGatewayV1.sol 476) recovers the signer of the terms with ECDSA and requires validater(). The buyer pays its own ETH, and the signed referral share and the ETH back come out of that payment, together at most all of it (393-394). setValidater (354) is the operator's. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 5,791 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x335944b36b02401fb35ca3aa64cc9468e5eb3742
- Sourcify for 0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8: verified, name BFHZELGatewayV1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's ETH: the buyer sends its own.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): forged terms only change how the buyer's own payment is split; LOW stands.
