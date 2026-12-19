---
id: fakefaces-95e1d091-rotate-signer-before-migrating
format: 2
title: 'FakeFaces: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  name: FakeFaces
  code: verified
  code_url: https://etherscan.io/address/0x95e1d0917a7ce96675c76bdaa775ab188794c265#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd38699989c13a5ed4395b73db2ef339b957e256f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  file: contracts/FakeFaces.sol
  line: 104
  has: _recoverSigner(signature) == owner(),
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  fn: owner()(address)
  is: '0xd38699989c13a5ed4395b73db2ef339b957e256f'
  says: Its owner is 0xd38699989c13a5ed4395b73db2ef339b957e256f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd38699989c13a5ed4395b73db2ef339b957e256f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  file: 'FakeFaces.sol'
  line: 87
  has: 'whenNotPaused'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  file: 'FakeFaces.sol'
  lines: [74, 75]
  has: 'function unpause() public onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x95e1d0917a7ce96675c76bdaa775ab188794c265'
  fn: 'owner()(address)'
  is: '0xd38699989c13a5ed4395b73db2ef339b957e256f'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint requires _recoverSigner(signature) == owner() (FakeFaces.sol:104), no 1271 selector, transferOwnership present, and owner 0xd386\u2026256f has no code at the block."
  claims: "8b0b2b5917992aa15010dca921f696c92202a156b90d2bd3dce92af242aa685d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (paused() read; FakeFaces.sol:87); the owner can reopen it with unpause (line 74); recovery against the signer, no 1271 selector."
  claims: "d63191e752c86f10fbdea8ca7d2bb9982aea088922713ddcf190157bfadbab88"
related: []
---

## What happens

FakeFaces's mint checks its owner's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [mint](https://etherscan.io/address/0x95e1d0917a7ce96675c76bdaa775ab188794c265#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and unpause](https://etherscan.io/address/0x95e1d0917a7ce96675c76bdaa775ab188794c265#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0xd386…256f](https://etherscan.io/address/0xd38699989c13a5ed4395b73db2ef339b957e256f), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/FakeFaces.sol, line 87) recovers a signer on line 104 and tests it on line 104 against its owner (owner() returns 0xd38699989c13a5ed4395b73db2ef339b957e256f). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so mint reverts (line 87). The owner, an account without code that has sent transactions, can unpause it with unpause (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
