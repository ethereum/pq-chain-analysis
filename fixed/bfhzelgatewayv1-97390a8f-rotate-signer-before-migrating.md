---
id: bfhzelgatewayv1-97390a8f-rotate-signer-before-migrating
format: 2
title: 'BFHZELGatewayV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The gateway is paused. If the owner unpauses it, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  name: BFHZELGatewayV1
  code: verified
  code_url: https://etherscan.io/address/0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x335944b36b02401fb35ca3aa64cc9468e5eb3742'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidater before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  file: BFHZELGatewayV1.sol
  line: 478
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);
  says: validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  file: BFHZELGatewayV1.sol
  line: 479
  has: return (signer == validater);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  file: BFHZELGatewayV1.sol
  line: 354
  has: function setValidater
  says: setValidater changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  fn: validater()(address)
  is: '0xa3833d8bf7f7b7166c07f3309f70459477a1a746'
  says: The signer it keeps in storage is 0xa3833d8bf7f7b7166c07f3309f70459477a1a746 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa3833d8bf7f7b7166c07f3309f70459477a1a746'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  file: 'BFHZELGatewayV1.sol'
  line: 245
  has: 'require(!_paused, "Pausable: paused");'
  says: buyZEL, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  file: 'BFHZELGatewayV1.sol'
  lines:
  - 281
  - 282
  has: 'function unpause() public onlyOperator() whenPaused() {'
  says: The owner can unpause it with unpause
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  fn: 'owner()(address)'
  is: '0x335944b36b02401fb35ca3aa64cc9468e5eb3742'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-operator
  call: '0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8'
  fn: 'isOperator(address)(bool)'
  args:
  - '0x335944b36b02401fb35ca3aa64cc9468e5eb3742'
  is: true
  says: The owner is an operator, so it can unpause
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSig (lines 476-479) compares ECDSA.recover only with the stored validater, which has no code; setValidater (line 354) can replace it, and live operator 0x3359\u20263742 can call it."
  claims: "71f52ccafec4684c9623a0fd6ea03babc7a7b3916e7ef4fa90a71e43a63be6d3"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!_paused, \"Pausable: paused\");') that fails at the block ( fn: 'paused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function unpause() public onlyOperator() whenPaused() {'). Every claim is backed by a check that passed on the node."
  claims: "33b80c33dd6ae9b13e102a07ee08fa09a34d229b8b670a2568ab84be3aeea223"
related: []
---

## What happens

BFHZELGatewayV1 checks the signer's ECDSA signature for signed purchases, but the gateway is paused. The owner can unpause it; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSig](https://etherscan.io/address/0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater and unpause](https://etherscan.io/address/0x97390a8fa25b2e69a34d50d289e7c0eb87b1c5c8#code) change the signer and unpause the gateway, which is paused; the owner, an operator, can call them.
- The signer at the block is [0xa383…a746](https://etherscan.io/address/0xa3833d8bf7f7b7166c07f3309f70459477a1a746), an account without code.

## Reviewer notes

### Mechanism

validateSig (BFHZELGatewayV1.sol, line 476) recovers a signer on line 478 and tests it on line 479 against the signer it keeps in storage (validater() returns 0xa3833d8bf7f7b7166c07f3309f70459477a1a746). Neither isValidSignature selector is in the code, so that account is never asked. setValidater (BFHZELGatewayV1.sol, line 354) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so buyZEL, the signed entry, reverts at line 245. The owner, an account without code that has sent transactions, can unpause it with unpause (line 281); the path is not closed for good. unpause needs an operator (line 239), and the owner is one.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
