---
id: mchgumgatewayv8-eb086042-rotate-signer-before-migrating
format: 2
title: 'MCHGUMGatewayV8: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The gateway is paused at the block. If the pauser reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  name: MCHGUMGatewayV8
  code: verified
  code_url: https://etherscan.io/address/0xeb0860422043a0b8541356a7b6f671cba9e8f85a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7af11370c3bab51230d8307454350bdf6d68f4a'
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
  source: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  file: MCHGUMGatewayV8.sol
  line: 1629
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);
  says: validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  file: MCHGUMGatewayV8.sol
  line: 1630
  has: return (signer == validater);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  file: MCHGUMGatewayV8.sol
  line: 1524
  has: function setValidater
  says: setValidater changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  fn: validater()(address)
  is: '0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06'
  says: The signer it keeps in storage is 0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  file: 'MCHGUMGatewayV8.sol'
  line: 1557
  has: ') external payable whenNotPaused() {'
  says: 'buyGUM reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: buyGUM is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  file: 'MCHGUMGatewayV8.sol'
  lines: [457, 458]
  has: 'function unpause() public onlyPauser whenPaused { _paused = false;'
  says: 'the pauser can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-pauser
  call: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  fn: 'isPauser(address)(bool)'
  args: ['0xe7af11370c3bab51230d8307454350bdf6d68f4a']
  is: true
  says: 'the owner''s account is a pauser'
  for: [what, notes]
- id: shut-pauser-unpause
  call: '0xeb0860422043a0b8541356a7b6f671cba9e8f85a'
  data: '0x3f4ba83a'
  from: '0xe7af11370c3bab51230d8307454350bdf6d68f4a'
  is: '0x'
  says: 'unpause succeeds from that pauser'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 1629-1630 compare the ECDSA-recovered address with the stored validater (0x984e\u2026, no code), and setValidater (line 1524) replaces it. Neither isValidSignature selector is in the bytecode."
  claims: "087fbdce7a8a60d2380170764d237875484ac85eabf420249beb4063bbc0168b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyGUM is shut at the block (paused() read; MCHGUMGatewayV8.sol:1557); the pauser can reopen it with unpause (line 457); recovery against the signer, no 1271 selector."
  claims: "50662af73e03d9a6a9fdfb9971ccb5b1ee8670f89cf0d7e4f3c07c541ee07546"
related: []
---

## What happens

MCHGUMGatewayV8's buyGUM checks the stored signer's ECDSA signature, and at the block buyGUM is shut: the gateway is paused. The pauser can unpause it; then a signer that takes real code breaks buyGUM. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSig](https://etherscan.io/address/0xeb0860422043a0b8541356a7b6f671cba9e8f85a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater and unpause](https://etherscan.io/address/0xeb0860422043a0b8541356a7b6f671cba9e8f85a#code) change the signer and reopen buyGUM, which is shut at the block.
- The signer at the block is [0x984e…7c06](https://etherscan.io/address/0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06), an account without code.

## Reviewer notes

### Mechanism

validateSig (MCHGUMGatewayV8.sol, line 1627) recovers a signer on line 1629 and tests it on line 1630 against the signer it keeps in storage (validater() returns 0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06). Neither isValidSignature selector is in the code, so that account is never asked. setValidater (MCHGUMGatewayV8.sol, line 1524) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so buyGUM, which is whenNotPaused (line 1557), reverts. The pauser, the owner's account with an EIP-7702 delegation, can unpause it (line 457); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
