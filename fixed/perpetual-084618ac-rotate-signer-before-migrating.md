---
id: perpetual-084618ac-rotate-signer-before-migrating
format: 2
title: 'Perpetual: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "mint(bytes) needs editionSupply(editionFrom)>0 before _auth; both are 0. The admin can reopen it with configureEdition."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  name: Perpetual
  code: verified
  code_url: https://etherscan.io/address/0x084618ac15ded404c850f2e6625f98df3b5bc172#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuth before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  line: 251
  has: ECDSA.recover(
  says: _auth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  line: 259
  has: ) == auth,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  line: 240
  has: function setAuth
  says: setAuth changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inventory-gate
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  lines:
  - 49
  - 51
  has: 'require(address(0) == editionFrom, "Cannot mint this edition"); require(editionSupply[editionFrom] > 0, "No tokens left");'
  says: mint(bytes), the entry that reaches _auth, reverts when the edition has no tokens left, before the ECDSA check runs
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: edition-zero
  call: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  fn: editionFrom()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: editionFrom is the zero address at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-zero
  call: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  fn: editionSupply(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: editionSupply(editionFrom) is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: configure-setter
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  lines:
  - 155
  - 161
  has: function configureEdition(
  says: configureEdition (adminOnly) sets editionFrom and its supply
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin
  call: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  fn: owner()(address)
  is: '0xE1e01DC3E6527D2Fef00164F4e938a39e6628b39'
  says: The admin can reopen mint(bytes) and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-code
  code: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  is: empty
  says: The admin has no code
  for:
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  min: 1
  says: The admin's transaction count at the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _auth (Perpetual.sol:251-259) compares ECDSA.recover with stored auth (slot 0x14 = 0xfd1f\u2026623b, set); no 1271 selector; setAuth (line 240) lets the live EOA admin rotate it."
  claims: "69631259830ade89f998ada9ac09e0e1fe163b8027e2c3b5882f8d4945832a44"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all signed mints need a set edition with supply: mint(bytes) l.49-51; mint(uint,bytes)/onERC721Received via _mintTokenFrom l.101-107; editionFrom 0, supply 0; admin EOA reopens via configureEdition"
  claims: "d164c00b09cfa9899562a84451304f570f1d43c15a33bbb1a3814870944cc3e7"
related: []
---

## What happens

Perpetual's signed mints are closed: each function that checks a signature also needs an edition with tokens left, and none is set (editionFrom is 0, with no supply). The admin can set one with configureEdition; then mints need the stored signer's signature and fail if that signer takes real code.

## Evidence

- [mint(bytes)](https://etherscan.io/address/0x084618ac15ded404c850f2e6625f98df3b5bc172#code) needs editionSupply(editionFrom) > 0 before it reaches _auth's ECDSA check.
- [configureEdition](https://etherscan.io/address/0x084618ac15ded404c850f2e6625f98df3b5bc172#code) sets editionFrom and its supply; only an admin can call it.
- editionFrom() and editionSupply(editionFrom) are both 0; the admin is [0xE1e0…39B39](https://etherscan.io/address/0xe1e01dc3e6527d2fef00164f4e938a39e6628b39), an account without code.

## Reviewer notes

### Mechanism

_auth (contracts/Perpetual.sol, line 245) recovers a signer on line 251 and tests it on line 259 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAuth (contracts/Perpetual.sol, line 240) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint(bytes) (line 49) needs editionSupply(editionFrom) > 0 (line 51) before reaching _auth; editionFrom and its supply are both 0. The admin, an account without code that has sent transactions, can reopen it with configureEdition (line 155); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the zero edition/supply and the admin's configureEdition that reopens mint(bytes); migration notice and rating stand.
