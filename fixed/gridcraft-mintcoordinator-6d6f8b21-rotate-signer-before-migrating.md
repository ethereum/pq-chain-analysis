---
id: gridcraft-mintcoordinator-6d6f8b21-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allow-list sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  name: Gridcraft_MintCoordinator
  code: verified
  code_url: https://etherscan.io/address/0x6d6f8b21803f6a265e435f410519b33fe39ed4c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xddd29670c4b424df5b79c879e37c8939ecc835e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: contracts/Gridcraft_MintCoordinator.sol
  line: 286
  has: return signer == _payload.recover(_signature);
  says: matchSignerAdmin recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: contracts/Gridcraft_MintCoordinator.sol
  line: 259
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  fn: signer()(address)
  is: '0x48e1db3054c67974ab06c33293708c0491ae6ea3'
  says: The signer it keeps in storage is 0x48e1db3054c67974ab06c33293708c0491ae6ea3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x48e1db3054c67974ab06c33293708c0491ae6ea3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: 'Gridcraft_MintCoordinator.sol'
  line: 64
  has: 'require (allowSaleIsActive, "Not active");'
  says: 'allowListSale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  fn: 'allowSaleIsActive()(bool)'
  is: false
  says: 'allowSaleIsActive at the block: allowListSale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: 'Gridcraft_MintCoordinator.sol'
  lines: [237, 238]
  has: 'function toggleAllowSale() external onlyOwner { allowSaleIsActive = !allowSaleIsActive;'
  says: 'the owner can turn it on with toggleAllowSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  fn: 'owner()(address)'
  is: '0xddd29670c4b424df5b79c879e37c8939ecc835e7'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: 'Gridcraft_MintCoordinator.sol'
  line: 125
  has: 'require (allowSaleIsActive || publicSaleIsActive, "Not active");'
  says: 'llamaverseSaleUnstaked, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  fn: 'publicSaleIsActive()(bool)'
  is: false
  says: 'the switch llamaverseSaleUnstaked needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: 'Gridcraft_MintCoordinator.sol'
  lines: [241, 242]
  has: 'function togglePublicSale() external onlyOwner { publicSaleIsActive = !publicSaleIsActive;'
  says: 'the owner can reopen llamaverseSaleUnstaked'
  for: [what, notes]
- id: shut-also-2
  source: '0x6d6f8b21803f6a265e435f410519b33fe39ed4c7'
  file: 'Gridcraft_MintCoordinator.sol'
  line: 158
  has: 'require (allowSaleIsActive || publicSaleIsActive, "Not active");'
  says: 'llamaverseSaleStaked, another signed entry, reverts unless this holds'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchSignerAdmin (line 286) checks against the stored signer only, with no isValidSignature in the code; the live owner can replace it with setSigner (line 259); signer 0x48e1\u20266ea3 has no code."
  claims: "2fd045e8221834d5e12034e3b6e3ce5c9c1db4c2bd669320fefb9835ae99c084"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowListSale is shut at the block (allowSaleIsActive() read; Gridcraft_MintCoordinator.sol:64); the owner can reopen it with toggleAllowSale (line 237); recovery against the signer, no 1271 selector."
  claims: "0db1fcf7de47f2136db30e0ca30565b66b30a7fb382ae07369c685e5f7fa2563"
related: []
---

## What happens

Gridcraft_MintCoordinator's allowListSale checks the stored signer's ECDSA signature, and at the block allowListSale is shut: the allow-list sale is off. The owner can turn it on; then a signer that takes real code breaks allowListSale. The signer can be replaced first.

## Evidence

- [matchSignerAdmin](https://etherscan.io/address/0x6d6f8b21803f6a265e435f410519b33fe39ed4c7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and toggleAllowSale](https://etherscan.io/address/0x6d6f8b21803f6a265e435f410519b33fe39ed4c7#code) change the signer and reopen allowListSale, which is shut at the block.
- The signer at the block is [0x48e1…6ea3](https://etherscan.io/address/0x48e1db3054c67974ab06c33293708c0491ae6ea3), an account without code.

## Reviewer notes

### Mechanism

matchSignerAdmin (contracts/Gridcraft_MintCoordinator.sol, line 285) recovers a signer on line 286 and tests it on line 286 against the signer it keeps in storage (signer() returns 0x48e1db3054c67974ab06c33293708c0491ae6ea3). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Gridcraft_MintCoordinator.sol, line 259) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowSaleIsActive() is false at the block, so allowListSale reverts (line 64). The owner, an account without code that has sent transactions, can turn it on with toggleAllowSale (line 237); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
