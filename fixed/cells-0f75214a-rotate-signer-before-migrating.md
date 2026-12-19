---
id: cells-0f75214a-rotate-signer-before-migrating
format: 2
title: 'Cells: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Locking is off. If the owner turns it on, a signer with real code breaks signed cell locks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  name: Cells
  code: verified
  code_url: https://etherscan.io/address/0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9e1216baab7ba9b57dce55a3d67e391c0778566'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  file: Cells.sol
  line: 1539
  has: address signer = messageHash.recover(signature);
  says: lockCell recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  file: Cells.sol
  line: 1540
  has: require(signer == signerAddress, "Signers don't match");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  file: Cells.sol
  line: 1478
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8e7c6dbdae809c79c9f8aa0f9acf05614b4eb548'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  file: 'Cells.sol'
  line: 1533
  has: 'require(lockingEnabled, "locking disabled");'
  says: lockCell, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  fn: 'lockingEnabled()(bool)'
  is: false
  says: At the block lockingEnabled() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  file: 'Cells.sol'
  lines:
  - 1482
  - 1483
  has: 'function toggleLocking() public virtual onlyOwner {'
  says: The owner can turn it on with toggleLocking
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e'
  fn: 'owner()(address)'
  is: '0xa9e1216baab7ba9b57dce55a3d67e391c0778566'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(lockingEnabled, \"locking disabled\");') that fails at the block ( fn: 'lockingEnabled()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleLocking() public virtual onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "8e50950290dd1e44b8e518bd589d8109764703bdb3494677e2ab0622b69e16fb"
related: []
---

## What happens

Cells checks the signer's ECDSA signature for signed cell locks, but locking is off. The owner can turn it on; then a signer that takes real code breaks signed cell locks. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [lockCell](https://etherscan.io/address/0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleLocking](https://etherscan.io/address/0x0f75214ac5af0bb9ed5e3475bc7819a1a3980c3e#code) change the signer and turn locking on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x8e7c…b548](https://etherscan.io/address/0x8e7c6dbdae809c79c9f8aa0f9acf05614b4eb548), an account without code.

## Reviewer notes

### Mechanism

lockCell (Cells.sol, line 1526) recovers a signer on line 1539 and tests it on line 1540 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (Cells.sol, line 1478) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: lockingEnabled() is false, so lockCell, the signed entry, reverts at line 1533. The owner, an account without code that has sent transactions, can turn it on with toggleLocking (line 1482); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
