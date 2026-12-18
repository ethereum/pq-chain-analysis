---
id: metasaurs-513720f9-rotate-signer-before-migrating
format: 2
title: 'Metasaurs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed sales are off. If the owner turns one on, a signer with real code breaks public and presale buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  name: Metasaurs
  code: verified
  code_url: https://etherscan.io/address/0x513720f90bba92fc90108a829072cbb64ed7d5ad#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcdb5e2f36ffed93c85f55a8b681b2ecd69abd81a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  file: contracts/Metasaurs.sol
  line: 140
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  file: contracts/Metasaurs.sol
  line: 121
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  file: 'contracts/Metasaurs.sol'
  line: 55
  has: 'require(saleLive, "not live");'
  says: 'publicBuy, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  fn: 'saleLive()(bool)'
  is: false
  says: 'At the block saleLive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  file: 'contracts/Metasaurs.sol'
  lines:
  - 204
  - 205
  has: 'function toggleSaleStatus() external onlyOwner {'
  says: 'The owner can turn one on with toggleSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  fn: 'owner()(address)'
  is: '0xcdb5e2f36ffed93c85f55a8b681b2ecd69abd81a'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: presale-state
  call: '0x513720f90bba92fc90108a829072cbb64ed7d5ad'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleBuy, the other signed entry, needs presaleLive, which is false too'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (Metasaurs.sol:140) compares the ECDSA-recovered address with the stored _signerAddress; no 1271 selector; the owner (a live EOA) can replace it via setSignerAddress (line 121)."
  claims: "3baa88b3b990d91475515b0bdc262ebca31d1bced95b56710528eaaa6a26e0c4"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleLive, \"not live\");') that fails at the block ( fn: 'saleLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleSaleStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "57e3285f1f52eaa25ca21e963ec0eaff5d315d2a9ec1e357e20a13470dbfec32"
related: []
---

## What happens

Metasaurs checks the signer's ECDSA signature for public and presale buys, but both signed sales are off. The owner can turn one on; then a signer that takes real code breaks public and presale buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x513720f90bba92fc90108a829072cbb64ed7d5ad#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleSaleStatus](https://etherscan.io/address/0x513720f90bba92fc90108a829072cbb64ed7d5ad#code) change the signer and turn a signed sale on, which are off; only the owner can call them.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/Metasaurs.sol, line 139) recovers a signer on line 140 and tests it on line 140 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Metasaurs.sol, line 121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleLive() is false, so publicBuy, the signed entry, reverts at line 55. The owner, an account without code that has sent transactions, can turn one on with toggleSaleStatus (line 204); the path is not closed for good. presaleBuy, the other signed entry, needs presaleLive (line 83), which is false; togglePresaleStatus (line 200) turns it on.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
