---
id: cjokoigatewayv1-faaeff4d-signer-key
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
  address: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  name: "CJOKOIGatewayV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3cfe42b3a0df2fb97b18be7b884d9a4480def387"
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
  source: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  file: "CJOKOIGatewayV1.sol"
  line: 544
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "match"
  source: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  file: "CJOKOIGatewayV1.sol"
  line: 545
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  file: "CJOKOIGatewayV1.sol"
  line: 395
  has: "function setValidater"
  says: "setValidater changes the signer"
  for: [evidence-2, what, notes]
- id: "set-signer"
  call: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3cfe42b3a0df2fb97b18be7b884d9a4480def387"
  is: "0x"
  says: "the operator can store another signer"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "paused"
  call: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for: [what, notes]
- id: "validater"
  call: "0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b"
  fn: "validater()(address)"
  is: "0x911fcdbd74d950ec8e3128ea7187db770ef86bd6"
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
  claims: "1fdc82dc28d1cf715e7536e72e8dd0dd980ffb5cad8c60248b97e44407606703"
related:
- cjokoigatewayv1-faaeff4d-rotate-signer-before-migrating
---

## What happens

This gateway sells game tokens for ETH on terms that one stored key signs with ECDSA. A quantum attacker who derives that key can sign itself the best terms on its own purchase. The ETH held here isn't exposed.

## Evidence

- [validateSig](https://etherscan.io/address/0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater](https://etherscan.io/address/0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b#code) changes the signer.

## Reviewer notes

### Mechanism

validateSig (CJOKOIGatewayV1.sol 542) recovers the signer of the terms with ECDSA and requires validater(). The buyer pays its own ETH. setValidater (395) and the withdrawal of the proceeds are for the contract's operators. The signed path is live: the validater is set and the contract is not paused; buy has no pause guard. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 7,209 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x3cfe42b3a0df2fb97b18be7b884d9a4480def387
- Sourcify for 0xfaaeff4dc0bd6680ce9220c165a58129f500fb0b: verified, name CJOKOIGatewayV1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's ETH: the buyer sends its own.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause and validater read.
