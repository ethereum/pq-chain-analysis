---
id: olivexonipetz-32b3c2f3-rotate-signer-before-migrating
format: 2
title: 'OliveXOniPetz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are closed. If the owner opens them, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  name: OliveXOniPetz
  code: verified
  code_url: https://etherscan.io/address/0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  file: contracts/utils/SignatureCheck.sol
  line: 26
  has: address signer = ecrecover(hash, v, r, s);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  file: contracts/utils/SignatureCheck.sol
  line: 27
  has: return (signer != address(0) && signer == owner);
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  fn: owner()(address)
  is: '0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f'
  says: Its owner is 0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  file: 'contracts/ERC721/OliveXOniPetz.sol'
  line: 94
  has: 'require(canClaim, "Not yet open for claim");'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  fn: 'canClaim()(bool)'
  is: false
  says: 'At the block canClaim() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  file: 'contracts/ERC721/OliveXOniPetz.sol'
  lines:
  - 318
  - 319
  has: 'function toggleClaimStatus() external onlyOwner {'
  says: 'The owner can open them with toggleClaimStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec'
  fn: 'owner()(address)'
  is: '0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(canClaim, \"Not yet open for claim\");') that fails at the block ( fn: 'canClaim()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleClaimStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "7db08ce8c0c4c9c855f1913fe5fc2fccba60e59919757a82cb036abd5cf02c4a"
related: []
---

## What happens

OliveXOniPetz checks the signer's ECDSA signature for signed claims, but claims are closed. The owner can open them; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and toggleClaimStatus](https://etherscan.io/address/0x32b3c2f3124665b4556ff69273a3d4b8cdc82dec#code) change the signer and open claims, which are closed; only the owner can call them.
- The signer at the block is [0x21ee…0d5f](https://etherscan.io/address/0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/utils/SignatureCheck.sol, line 20) recovers a signer on line 26 and tests it on line 27 against its owner (owner() returns 0x21ee0e71cfff0118f79c31d28bbbcc9d12260d5f). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: canClaim() is false, so claim, the signed entry, reverts at line 94. The owner, an account without code that has sent transactions, can open them with toggleClaimStatus (line 318); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
