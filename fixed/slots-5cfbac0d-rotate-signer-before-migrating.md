---
id: slots-5cfbac0d-rotate-signer-before-migrating
format: 2
title: 'Slots: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The private sale is closed. If the owner reopens it, an owner with real code breaks it; ownership can move first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  name: Slots
  code: verified
  code_url: https://etherscan.io/address/0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  file: contracts/ERC721Contract.sol
  line: 489
  has: return _recoverSigner(message, signature) == owner();
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  fn: owner()(address)
  is: '0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5'
  says: Its owner is 0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  file: 'contracts/ERC721Contract.sol'
  line: 369
  has: '_currentSaleStatus == SaleStatus.PRIVATE_STAGE_1 || _currentSaleStatus == SaleStatus.PRIVATE_STAGE_2'
  says: 'A signed mint runs only in a private sale stage'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-closed
  call: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  fn: 'getSaleStatus()(uint8)'
  is: 0
  says: 'The sale status is NOT_ACTIVE at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371'
  file: 'contracts/ERC721Contract.sol'
  lines:
  - 233
  - 234
  has: 'function setSaleStatus(SaleStatus status) external onlyOwner {'
  says: 'The owner can reopen the private sale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5'
  min: 1
  says: 'The owner''s transaction count at the block'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTokenPresale and mintSetPresale need private stages and _checkSignature recovered==owner() (ERC721Contract.sol:489); status NOT_ACTIVE; owner EOA can setSaleStatus/transferOwnership"
  claims: "bafb590ec74ff7dbbea3b213ce9a8368256d824208e970c33f85e1ed9329e836"
related: []
---

## What happens

Slots' private-sale mints are closed: the sale status is not active. The owner can reopen them; then private mints need the owner's ECDSA signature, and fail if that account takes real code. EIP-7702 delegations still work. Ownership can be moved first.

## Evidence

- [mintTokenPresale](https://etherscan.io/address/0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371#code) runs only in a private sale stage and checks an ECDSA signature against the owner.
- [setSaleStatus and transferOwnership](https://etherscan.io/address/0x5cfbac0d2958efca58a7dcea1968c9dfc7b58371#code) reopen the sale and move ownership; only the owner can call them.
- The sale status is not active; the owner is [0x2a26…9ce5](https://etherscan.io/address/0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5), an account without code.

## Reviewer notes

### Mechanism

_checkSignature (contracts/ERC721Contract.sol, line 488) recovers a signer on line 489 and tests it on line 489 against its owner (owner() returns 0x2a26d6e6db3040b7ec415c545fca6a5fcbb79ce5). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getSaleStatus() is 0 (NOT_ACTIVE) and mintTokenPresale (line 369) and mintSetPresale (line 410) need a private stage. The owner, an account without code that has sent transactions, can reopen it with setSaleStatus (line 233); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed private sale and the owner's setSaleStatus that reopens it; migration notice and rating stand.
