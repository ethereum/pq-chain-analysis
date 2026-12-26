---
id: bfhzelgatewayv3-e345adc9-signer-key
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
  address: "0xe345adc968e16406462eee8427f72f5d74a88888"
  name: "BFHZELGatewayV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe345adc968e16406462eee8427f72f5d74a88888#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
  source: "0xe345adc968e16406462eee8427f72f5d74a88888"
  file: "BFHZELGatewayV3.sol"
  line: 527
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xe345adc968e16406462eee8427f72f5d74a88888"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "match"
  source: "0xe345adc968e16406462eee8427f72f5d74a88888"
  file: "BFHZELGatewayV3.sol"
  line: 528
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0xe345adc968e16406462eee8427f72f5d74a88888"
  file: "BFHZELGatewayV3.sol"
  line: 379
  has: "function setValidater"
  says: "setValidater changes the signer"
  for: [evidence-2, what, notes]
- id: "set-signer"
  call: "0xe345adc968e16406462eee8427f72f5d74a88888"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x335944b36b02401fb35ca3aa64cc9468e5eb3742"
  is: "0x"
  says: "the operator can store another signer"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0xe345adc968e16406462eee8427f72f5d74a88888"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "paused"
  call: "0xe345adc968e16406462eee8427f72f5d74a88888"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for: [what, notes]
- id: "validater"
  call: "0xe345adc968e16406462eee8427f72f5d74a88888"
  fn: "validater()(address)"
  is: "0xa3833d8bf7f7b7166c07f3309f70459477a1a746"
  says: "the stored validater is set"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: token sale sets its terms on one stored key's forgeable signature."
  claims: "46df00c22b8fb2e4aae67a49c2a345b986d4d486f648c07bcb950dd211ede454"
related:
- bfhzelgatewayv3-e345adc9-rotate-signer-before-migrating
---

## What happens

This gateway sells game tokens for ETH on terms that one stored key signs with ECDSA. A quantum attacker who derives that key can sign itself the best terms on its own purchase. The ETH held here isn't exposed.

## Evidence

- [validateSig](https://etherscan.io/address/0xe345adc968e16406462eee8427f72f5d74a88888#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater](https://etherscan.io/address/0xe345adc968e16406462eee8427f72f5d74a88888#code) changes the signer.

## Reviewer notes

### Mechanism

validateSig (BFHZELGatewayV3.sol 525) recovers the signer of the terms with ECDSA and requires validater(). The buyer pays its own ETH. setValidater (379) is the operator's. The signed path is live: the validater is set and the contract is not paused; buyZEL has no pause guard. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 10,615 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x335944b36b02401fb35ca3aa64cc9468e5eb3742
- Sourcify for 0xe345adc968e16406462eee8427f72f5d74a88888: verified, name BFHZELGatewayV3
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's ETH: the buyer sends its own.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause and validater read.
