---
id: nasacademyxcuriousaddys-2695e965-rotate-signer-before-migrating
format: 2
title: 'NasAcademyXCuriousAddys: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Both sales are off. If the owner turns one on, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  name: NasAcademyXCuriousAddys
  code: verified
  code_url: https://etherscan.io/address/0x2695e965e7cbc2089f2a36e120957dad85cb94ff#code
  copies: 3
  family: a612116ed9d8014b1b412b9f0c7d784f
  upgradeable: 'no'
  admin: '0x16ad4e68c2e1d312c01098d3e1cfc633b90dff46'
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
  source: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  file: contracts/NasAcademy.sol
  line: 96
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  file: contracts/NasAcademy.sol
  line: 83
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  file: 'contracts/NasAcademy.sol'
  line: 111
  has: 'require(isFirstSaleActive || isSecondSaleActive, "SALE_IS_NOT_ACTIVE");'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  fn: 'isFirstSaleActive()(bool)'
  is: false
  says: 'At the block isFirstSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  file: 'contracts/NasAcademy.sol'
  lines:
  - 69
  - 71
  has: 'function setFirstSaleState(bool _firstSaleActiveState) public onlyOwner {'
  says: 'The owner can turn one on with setFirstSaleState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  fn: 'owner()(address)'
  is: '0x16ad4e68c2e1d312c01098d3e1cfc633b90dff46'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: second-state
  call: '0x2695e965e7cbc2089f2a36e120957dad85cb94ff'
  fn: 'isSecondSaleActive()(bool)'
  is: false
  says: 'The second sale is off too'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isFirstSaleActive || isSecondSaleActive, \"SALE_IS_NOT_ACTIVE\");') that fails at the block ( fn: 'isFirstSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setFirstSaleState(bool _firstSaleActiveState) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "187b0bb2988108af756c0c56589358ce380f66d7d7b001b89aba8e62df313b22"
related: []
---

## What happens

NasAcademyXCuriousAddys checks the signer's ECDSA signature for signed mints, but both sales are off. The owner can turn one on; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x2695e965e7cbc2089f2a36e120957dad85cb94ff#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setFirstSaleState](https://etherscan.io/address/0x2695e965e7cbc2089f2a36e120957dad85cb94ff#code) change the signer and turn a sale on, which are off; only the owner can call them.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/NasAcademy.sol, line 95) recovers a signer on line 96 and tests it on line 96 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/NasAcademy.sol, line 83) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isFirstSaleActive() is false, so mint, the signed entry, reverts at line 111. The owner, an account without code that has sent transactions, can turn one on with setFirstSaleState (line 69); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
