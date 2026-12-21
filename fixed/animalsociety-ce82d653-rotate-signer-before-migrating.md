---
id: animalsociety-ce82d653-rotate-signer-before-migrating
format: 2
title: 'AnimalSociety: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed. If the owner reopens it, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  name: AnimalSociety
  code: verified
  code_url: https://etherscan.io/address/0xce82d65314502ce39472a2442d4a2cbc4cb9f293#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47db087b5698be2f978c8299618b1f2adaceea6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 52
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  file: AnimalSociety.sol
  line: 1531
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  file: AnimalSociety.sol
  line: 1620
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x44b11dfc67685c44acb6a249c1f6d88209b97e20'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  file: 'AnimalSociety.sol'
  line: 1547
  has: 'require(saleLive, "SALE_CLOSED");'
  says: buy, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  fn: 'saleLive()(bool)'
  is: false
  says: At the block saleLive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  file: 'AnimalSociety.sol'
  lines:
  - 1616
  - 1617
  has: 'function toggleSaleStatus() external onlyOwner {'
  says: The owner can reopen it with toggleSaleStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xce82d65314502ce39472a2442d4a2cbc4cb9f293'
  fn: 'owner()(address)'
  is: '0x47db087b5698be2f978c8299618b1f2adaceea6d'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleLive, \"SALE_CLOSED\");') that fails at the block ( fn: 'saleLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleSaleStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "72d6ae73bd70d540ccac5737cbf8a37277520ffd40bd70d86890ab2d333ade0c"
related: []
---

## What happens

AnimalSociety checks the signer's ECDSA signature for signed purchases, but the sale is closed. The owner can reopen it; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xce82d65314502ce39472a2442d4a2cbc4cb9f293#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleSaleStatus](https://etherscan.io/address/0xce82d65314502ce39472a2442d4a2cbc4cb9f293#code) change the signer and reopen the sale, which is closed; only the owner can call them.
- The address recovered in its latest signature check on record is [0x44b1…7e20](https://etherscan.io/address/0x44b11dfc67685c44acb6a249c1f6d88209b97e20), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (AnimalSociety.sol, line 1530) recovers a signer on line 1531 and tests it on line 1531 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (AnimalSociety.sol, line 1620) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleLive() is false, so buy, the signed entry, reverts at line 1547. The owner, an account without code that has sent transactions, can reopen it with toggleSaleStatus (line 1616); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
