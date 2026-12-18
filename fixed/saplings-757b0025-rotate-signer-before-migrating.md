---
id: saplings-757b0025-rotate-signer-before-migrating
format: 2
title: 'Saplings: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is sold out. If an admin raises the cap, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  name: Saplings
  code: verified
  code_url: https://etherscan.io/address/0x757b0025d6f4a6e6020492b96f40f9a186e7ee34#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcf4396511d02805d74d09f2cdd7de8c75b4df1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  file: contracts/Saplings.sol
  line: 108
  has: address signer = ECDSA.recover(hash, signature);
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  file: contracts/Saplings.sol
  line: 109
  has: return hasRole(ROLE_SIGNER, signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  file: 'contracts/Saplings.sol'
  lines:
  - 53
  - 54
  has: 'if (quantity + totalSupply() > _supplyCap) { revert SoldOut();'
  says: 'mint, the signed entry, reverts when the supply cap is reached'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  fn: 'totalSupply()(uint256)'
  is: 3000
  says: 'At the block 3,000 tokens exist'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-cap
  storage: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  slot: 10
  is: 3000
  says: 'At the block _supplyCap, slot 10 after the ERC721A and AccessControlLight state, is 3,000, so the guard fails for any quantity'
  for:
  - what
  - evidence-2
  - notes
- id: guard-cap-declared
  source: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  file: 'contracts/Saplings.sol'
  line: 17
  has: 'uint256 private _supplyCap = 10000;'
  says: '_supplyCap is the first state variable Saplings itself declares'
  for:
  - notes
- id: guard-setter
  source: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  file: 'contracts/Saplings.sol'
  line: 64
  has: 'function setSupply(uint256 supplyCap) external onlyRole(ROLE_ADMIN) {'
  says: 'An admin can raise the supply cap with setSupply'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  fn: 'owner()(address)'
  is: '0xdcf4396511d02805d74d09f2cdd7de8c75b4df1d'
  says: 'The owner, who holds the admin role'
  for:
  - what
  - evidence-2
  - notes
- id: owner-admin
  call: '0x757b0025d6f4a6e6020492b96f40f9a186e7ee34'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdcf4396511d02805d74d09f2cdd7de8c75b4df1d'
  is: true
  says: 'The owner holds the admin role, so it can call setSupply'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xdcf4396511d02805d74d09f2cdd7de8c75b4df1d'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0xdcf4396511d02805d74d09f2cdd7de8c75b4df1d'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks ECDSA vs ROLE_SIGNER (Saplings.sol:108-109), SoldOut at 53-54 with totalSupply 3000 = slot 10 cap 3000; setSupply/grantRole need ROLE_ADMIN, which the live owner holds"
  claims: "6434fca20847d2138bf54aed261c27fb8a33dc668c5cd0a27e8e897db31665dd"
related: []
---

## What happens

Saplings checks a signing-role holder's ECDSA signature for mints, but minting is sold out. An admin can raise the supply cap; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x757b0025d6f4a6e6020492b96f40f9a186e7ee34#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole and setSupply](https://etherscan.io/address/0x757b0025d6f4a6e6020492b96f40f9a186e7ee34#code) change who may sign and the supply cap, which is reached, so mint is off; only an admin can call them.

## Reviewer notes

### Mechanism

_checkSignature (contracts/Saplings.sol, line 93) recovers a signer on line 108 and tests it on line 109 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 3,000 and _supplyCap (storage slot 10) is 3,000, so mint, the signed entry, reverts with SoldOut on lines 53-54. An admin can raise the cap with setSupply (line 64, onlyRole(ROLE_ADMIN)); the owner, an account without code that has sent transactions, holds that role. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
