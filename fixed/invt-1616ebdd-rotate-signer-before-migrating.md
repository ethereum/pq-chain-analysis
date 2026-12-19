---
id: invt-1616ebdd-rotate-signer-before-migrating
format: 2
title: 'INVT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  name: INVT
  code: verified
  code_url: https://etherscan.io/address/0x1616ebdd7d3a0eacfd34492099c144220ba75223#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24e6fe25af87ca24a67c62284e353f30f9d9de8f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  file: INVT.sol
  line: 1484
  has: require(signatureContract == ecrecover(getSignedHash(encodedMessageHash), v, r, s), "Signer should sign transa
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  file: INVT.sol
  line: 1458
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  file: INVT.sol
  line: 1479
  has: require(saleIsActive, "Sale must be active to mint nft");
  says: mint runs only while the sale is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-off
  call: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  fn: saleIsActive()(bool)
  is: false
  says: The sale is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: sale-setter
  source: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  file: INVT.sol
  lines:
  - 1497
  - 1498
  has: function flipSaleState() public onlyOwner { saleIsActive = !saleIsActive;
  says: The owner can turn the sale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  fn: owner()(address)
  is: '0x24e6fe25af87ca24a67c62284e353f30f9d9de8f'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  file: 'INVT.sol'
  line: 1479
  has: 'require(saleIsActive, "Sale must be active to mint nft");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  fn: 'saleIsActive()(bool)'
  is: false
  says: 'saleIsActive at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  file: 'INVT.sol'
  lines: [1497, 1498]
  has: 'function flipSaleState() public onlyOwner { saleIsActive = !saleIsActive;'
  says: 'the owner can turn it on with flipSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1616ebdd7d3a0eacfd34492099c144220ba75223'
  fn: 'owner()(address)'
  is: '0x24e6fe25af87ca24a67c62284e353f30f9d9de8f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (INVT.sol:1484) accepts only a signature that recovers to the stored signer, with no 1271 path; the live owner can replace the signer with onlyOwner changeSigner (line 1458)."
  claims: "07f12161799bd95dc3c8a795bb6627706e6a00ba5cea897da96cd21d39b58c73"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs saleIsActive (INVT.sol:1479), which is false at the block; the owner can turn it on with flipSaleState (line 1497)."
  claims: "bb26216901619fd4a789eb58af26b24d65a41e4dffd1e20e2b9dbc1b742b2403"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (saleIsActive() read; INVT.sol:1479); the owner can reopen it with flipSaleState (line 1497); recovery against the signer, no 1271 selector."
  claims: "c9333e1a2440bd559bcc40c72db01dcb4da035e565a948bd9d54fc117bb2df24"
related: []
---

## What happens

INVT's mint checks the stored signer's ECDSA signature, and at the block mint is shut: saleIsActive is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x1616ebdd7d3a0eacfd34492099c144220ba75223#code) runs only while the sale is on, then recovers the signature with ECDSA against the stored signer.
- At the block saleIsActive is off; the owner can turn it on with [flipSaleState](https://etherscan.io/address/0x1616ebdd7d3a0eacfd34492099c144220ba75223#code).
- The sale is off; the owner is [0x24e6…de8f](https://etherscan.io/address/0x24e6fe25af87ca24a67c62284e353f30f9d9de8f), an account without code.

## Reviewer notes

### Mechanism

mint (INVT.sol, line 1477) recovers a signer on line 1484 and tests it on line 1484 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (INVT.sol, line 1458) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsActive() is false (line 1479). The owner, an account without code that has sent transactions, can turn it on with flipSaleState (line 1497); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: saleIsActive() is false at the block, so mint reverts (line 1479). The owner, an account without code that has sent transactions, can turn it on with flipSaleState (line 1497); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale that is off and the owner's way to turn it on; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
