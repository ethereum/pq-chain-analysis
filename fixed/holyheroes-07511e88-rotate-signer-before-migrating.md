---
id: holyheroes-07511e88-rotate-signer-before-migrating
format: 2
title: 'HolyHeroes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is not active at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07511e88628f990d0ada3c446da3859833a0798f'
  name: HolyHeroes
  code: verified
  code_url: https://etherscan.io/address/0x07511e88628f990d0ada3c446da3859833a0798f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8c349e3c568f2f69a736c76b6a239280ea1cc4c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x07511e88628f990d0ada3c446da3859833a0798f'
  file: HolyHeroes.sol
  line: 1045
  has: return signerAddress == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),
    v, r,
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x07511e88628f990d0ada3c446da3859833a0798f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07511e88628f990d0ada3c446da3859833a0798f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x07511e88628f990d0ada3c446da3859833a0798f'
  file: HolyHeroes.sol
  line: 1023
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbc4f847004fa914f6fe82bea27a9dfbdbe295401'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x07511e88628f990d0ada3c446da3859833a0798f'
  file: 'HolyHeroes.sol'
  line: 1067
  has: 'require(preSaleIsActive(), "Pre-sale is not active.");'
  says: 'preSaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x07511e88628f990d0ada3c446da3859833a0798f'
  fn: 'preSaleIsActive()(bool)'
  is: false
  says: 'preSaleIsActive at the block: preSaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x07511e88628f990d0ada3c446da3859833a0798f'
  file: 'HolyHeroes.sol'
  lines: [1027, 1028]
  has: 'function setPreSaleStart(uint32 timestamp) public onlyOwner { preSaleStart = timestamp;'
  says: 'the owner can set a new start with setPreSaleStart'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x07511e88628f990d0ada3c446da3859833a0798f'
  fn: 'owner()(address)'
  is: '0x8c349e3c568f2f69a736c76b6a239280ea1cc4c8'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint is shut at the block (preSaleIsActive() read; HolyHeroes.sol:1067); the owner can reopen it with setPreSaleStart (line 1027); recovery against the signer, no 1271 selector."
  claims: "f5d07d9a8b408f88b1bfeb43131eb7f8689bffa3d788b0d2f30c83d4b9948d56"
related: []
---

## What happens

HolyHeroes's preSaleMint checks the stored signer's ECDSA signature, and at the block preSaleMint is shut: the presale is not active. The owner can set a new start; then a signer that takes real code breaks preSaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x07511e88628f990d0ada3c446da3859833a0798f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPreSaleStart](https://etherscan.io/address/0x07511e88628f990d0ada3c446da3859833a0798f#code) change the signer and reopen preSaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xbc4f…5401](https://etherscan.io/address/0xbc4f847004fa914f6fe82bea27a9dfbdbe295401), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (HolyHeroes.sol, line 1043) recovers a signer on line 1045 and tests it on line 1045 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (HolyHeroes.sol, line 1023) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleIsActive() is false at the block, so preSaleMint reverts (line 1067). The owner, an account without code that has sent transactions, can set a new start with setPreSaleStart (line 1027); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
