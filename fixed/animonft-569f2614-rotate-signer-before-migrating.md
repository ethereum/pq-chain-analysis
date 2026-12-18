---
id: animonft-569f2614-rotate-signer-before-migrating
format: 2
title: 'AnimoNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the owner unpauses it, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  name: AnimoNFT
  code: verified
  code_url: https://etherscan.io/address/0x569f26145f0c2fcc3da68395be3639009c53b6d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 207
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  file: contracts/AnimoNFT.sol
  line: 89
  has: address signerAddress = _verifySign(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  file: contracts/AnimoNFT.sol
  line: 96
  has: require(signerAddress == owner(), "not authorized");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  fn: owner()(address)
  is: '0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9'
  says: Its owner is 0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  file: '/contracts/AnimoNFT.sol'
  line: 81
  has: 'require(!paused, "paused");'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  file: '/contracts/AnimoNFT.sol'
  lines:
  - 175
  - 176
  has: 'function setPause(bool _isPause) external onlyOwner {'
  says: The owner can unpause it with setPause
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x569f26145f0c2fcc3da68395be3639009c53b6d8'
  fn: 'owner()(address)'
  is: '0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!paused, \"paused\");') that fails at the block ( fn: 'paused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setPause(bool _isPause) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "377c6d05429d4b08aa17e24c0a6c4c84a7561b95b778fd11069253c101bb6954"
related: []
---

## What happens

AnimoNFT checks the signer's ECDSA signature for signed mints, but the contract is paused. The owner can unpause it; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x569f26145f0c2fcc3da68395be3639009c53b6d8#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setPause](https://etherscan.io/address/0x569f26145f0c2fcc3da68395be3639009c53b6d8#code) change the signer and unpause the contract, which is paused; only the owner can call them.
- The signer at the block is [0xbeb4…b4d9](https://etherscan.io/address/0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/AnimoNFT.sol, line 74) recovers a signer on line 89 and tests it on line 96 against its owner (owner() returns 0xbeb423ffe37c9b63314f5a3043b28d2d8631b4d9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mint, the signed entry, reverts at line 81. The owner, an account without code that has sent transactions, can unpause it with setPause (line 175); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
