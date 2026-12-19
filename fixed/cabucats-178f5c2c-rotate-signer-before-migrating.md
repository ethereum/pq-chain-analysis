---
id: cabucats-178f5c2c-rotate-signer-before-migrating
format: 2
title: 'CabuCats: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is closed by the public sale. If the owner reopens it, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  name: CabuCats
  code: verified
  code_url: https://etherscan.io/address/0x178f5c2cb89f051622ca38d4d305687251e3dede#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa2c06202861105168e99da7f3ff5bc655ce16707'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  file: contracts/CabuCats.sol
  line: 89
  has: return _signer == hash.recover(signature);
  says: isValidSign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  file: contracts/CabuCats.sol
  line: 114
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd5c4853eb42a7fbc4e3604088ab6acc3c396d7b3'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  file: './contracts/CabuCats.sol'
  line: 43
  has: 'require(presaleIsOpen && !saleIsOpen, "Presale is not active");'
  says: preSale, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  fn: 'saleIsOpen()(bool)'
  is: true
  says: At the block saleIsOpen() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  file: './contracts/CabuCats.sol'
  lines:
  - 106
  - 107
  has: 'function flipSaleState() external onlyOwner {'
  says: The owner can close the public sale with flipSaleState
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  fn: 'owner()(address)'
  is: '0xa2c06202861105168e99da7f3ff5bc655ce16707'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: presale-flag
  call: '0x178f5c2cb89f051622ca38d4d305687251e3dede'
  fn: 'presaleIsOpen()(bool)'
  is: true
  says: The presale flag itself is on, so closing the public sale reopens the presale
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(presaleIsOpen && !saleIsOpen, \"Presale is not active\");') that fails at the block ( fn: 'saleIsOpen()(bool)'  is: true ); the owner, an account without code, can reopen it ('function flipSaleState() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "93bd35d90c8e72e04914599b9a8c800129feedcabfd32262d03cba1b59f07951"
related: []
---

## What happens

CabuCats checks the signer's ECDSA signature for presale mints, but the public sale has replaced it. The owner can close the public sale; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidSign](https://etherscan.io/address/0x178f5c2cb89f051622ca38d4d305687251e3dede#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and flipSaleState](https://etherscan.io/address/0x178f5c2cb89f051622ca38d4d305687251e3dede#code) change the signer and close the public sale, which shuts the presale; only the owner can call them.
- The address recovered in its latest signature check on record is [0xd5c4…d7b3](https://etherscan.io/address/0xd5c4853eb42a7fbc4e3604088ab6acc3c396d7b3), an account without code.

## Reviewer notes

### Mechanism

isValidSign (contracts/CabuCats.sol, line 88) recovers a signer on line 89 and tests it on line 89 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/CabuCats.sol, line 114) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsOpen() is true, so preSale, the signed entry, reverts at line 43. The owner, an account without code that has sent transactions, can close the public sale with flipSaleState (line 106); the path is not closed for good. presaleIsOpen() is true, so the public sale alone keeps the presale shut.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
