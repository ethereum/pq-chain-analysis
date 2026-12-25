---
id: mchgumgatewayv8-eb086042-signer-key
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
  address: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  name: "MCHGUMGatewayV8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb0860422043a0b8541356a7b6f671cba9e8f85a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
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
  source: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  file: "MCHGUMGatewayV8.sol"
  line: 1629
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "match"
  source: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  file: "MCHGUMGatewayV8.sol"
  line: 1630
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  file: "MCHGUMGatewayV8.sol"
  line: 1524
  has: "function setValidater"
  says: "setValidater changes the signer"
  for: [evidence-2, what, notes]
- id: "shut-condition"
  source: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  file: "MCHGUMGatewayV8.sol"
  line: 1557
  has: ") external payable whenNotPaused() {"
  says: "buyGUM reverts unless this condition holds"
  for: [what, notes]
- id: "shut-flag"
  call: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  fn: "paused()(bool)"
  is: true
  says: "paused at the block: buyGUM is shut"
  for: [what, evidence-2, notes]
- id: "shut-setter"
  source: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  file: "MCHGUMGatewayV8.sol"
  lines: [457, 458]
  has: "function unpause() public onlyPauser whenPaused { _paused = false;"
  says: "the pauser can unpause it with unpause"
  for: [what, evidence-2, notes]
- id: "shut-pauser"
  call: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  fn: "isPauser(address)(bool)"
  args: ["0xe7af11370c3bab51230d8307454350bdf6d68f4a"]
  is: true
  says: "the owner's account is a pauser"
  for: [what, notes]
- id: "shut-pauser-unpause"
  call: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  data: "0x3f4ba83a"
  from: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
  is: "0x"
  says: "unpause succeeds from that pauser"
  for: [what, notes]
- id: "set-signer"
  call: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
  is: "0x"
  says: "the operator can store another signer"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  data: "0xc14e50ce0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "validater"
  call: "0xeb0860422043a0b8541356a7b6f671cba9e8f85a"
  fn: "validater()(address)"
  is: "0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06"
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
  claims: "c5950920229da94539f03725f60b13f3f87d102433c3fa8d8d6aad10d80fa3e3"
related:
- mchgumgatewayv8-eb086042-rotate-signer-before-migrating
---

## What happens

This gateway sells GUM for ETH on terms that one stored key signs with ECDSA. It is paused, and the operator can reopen it. A quantum attacker who derives that key can sign itself the best terms on its own purchase.

## Evidence

- [validateSig](https://etherscan.io/address/0xeb0860422043a0b8541356a7b6f671cba9e8f85a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater and unpause](https://etherscan.io/address/0xeb0860422043a0b8541356a7b6f671cba9e8f85a#code) change the signer and reopen buyGUM, which is shut at the block.

## Reviewer notes

### Mechanism

buyGUM runs validateSig (MCHGUMGatewayV8.sol 1627), which recovers the signer of the terms with ECDSA and requires validater(). The buyer pays its own ETH. setValidater (1524) and unpause are the operator's. The signed path is dormant: buyGUM reverts while paused, and the pauser can unpause. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 8,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe7af11370c3bab51230d8307454350bdf6d68f4a
- Sourcify for 0xeb0860422043a0b8541356a7b6f671cba9e8f85a: verified, name MCHGUMGatewayV8
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's ETH: the buyer sends its own.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause and validater read.
