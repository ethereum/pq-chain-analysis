---
id: gem-7350b11e-rotate-signer-before-migrating
format: 2
title: 'Gem: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  name: Gem
  code: verified
  code_url: https://etherscan.io/address/0x7350b11e511695f51d8182aa899f6e6aa59061fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fde0ecc2c957652fe1ced1d5ec91ac2ad12d76e'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  file: contracts/Gem.sol
  line: 84
  has: if(!isTimeout && signer == _signatureWallet(msg.sender, signature)) {
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  file: contracts/Gem.sol
  line: 225
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  fn: signer()(address)
  is: '0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2'
  says: The signer it keeps in storage is 0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  file: 'Gem.sol'
  line: 78
  has: 'require(_started, "Gem: Sale is not started");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  fn: '_started()(bool)'
  is: false
  says: '_started at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  file: 'Gem.sol'
  lines: [192, 193]
  has: 'function setStarted(bool started) external onlyOwner { _started = started;'
  says: 'the owner can turn it on with setStarted'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x7350b11e511695f51d8182aa899f6e6aa59061fc'
  fn: 'owner()(address)'
  is: '0x6fde0ecc2c957652fe1ced1d5ec91ac2ad12d76e'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (_started() read; Gem.sol:78); the owner can reopen it with setStarted (line 192); recovery against the signer, no 1271 selector."
  claims: "95a444dfd0055b37d83659b31ae647e6b07913c43795a144002f4a37a3b0ba8f"
related: []
---

## What happens

Gem's mint checks the stored signer's ECDSA signature, and at the block mint is shut: _started is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x7350b11e511695f51d8182aa899f6e6aa59061fc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStarted](https://etherscan.io/address/0x7350b11e511695f51d8182aa899f6e6aa59061fc#code) change the signer and turn on mint, which is shut at the block; only the owner can call them.
- The signer at the block is [0xafec…2bf2](https://etherscan.io/address/0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Gem.sol, line 77) recovers a signer on line 84 and tests it on line 84 against the signer it keeps in storage (signer() returns 0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Gem.sol, line 225) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _started() is false at the block, so mint reverts (line 78). The owner, an account without code that has sent transactions, can turn it on with setStarted (line 192); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
