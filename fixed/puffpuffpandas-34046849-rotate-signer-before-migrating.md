---
id: puffpuffpandas-34046849-rotate-signer-before-migrating
format: 2
title: 'PuffPuffPandas: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3404684960fb687f2217b6e44a547130f4119c59'
  name: PuffPuffPandas
  code: verified
  code_url: https://etherscan.io/address/0x3404684960fb687f2217b6e44a547130f4119c59#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9dce9808e65f0821d22eda8d0b449cf7cc187b7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3404684960fb687f2217b6e44a547130f4119c59'
  file: contracts/PuffPuffPandas.sol
  line: 72
  has: if(hash.toEthSignedMessageHash().recover(signature)!=signer) revert NotWhitelisted();
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3404684960fb687f2217b6e44a547130f4119c59'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3404684960fb687f2217b6e44a547130f4119c59'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3404684960fb687f2217b6e44a547130f4119c59'
  file: contracts/PuffPuffPandas.sol
  line: 128
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6884efd53b2650679996d3ea206d116356da08a9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3404684960fb687f2217b6e44a547130f4119c59'
  file: 'PuffPuffPandas.sol'
  line: 69
  has: 'if(saleStatus != SaleStatus.PRESALE) revert SaleNotStarted();'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3404684960fb687f2217b6e44a547130f4119c59'
  fn: 'saleStatus()(uint8)'
  is: 2
  says: 'saleStatus at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3404684960fb687f2217b6e44a547130f4119c59'
  file: 'PuffPuffPandas.sol'
  lines: [105, 106]
  has: 'function setPresaleOn() external onlyOwner { saleStatus = SaleStatus.PRESALE;'
  says: 'the owner can set the state it needs with setPresaleOn'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x3404684960fb687f2217b6e44a547130f4119c59'
  fn: 'owner()(address)'
  is: '0xe9dce9808e65f0821d22eda8d0b449cf7cc187b7'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (saleStatus() read; PuffPuffPandas.sol:69); the owner can reopen it with setPresaleOn (line 105); recovery against the signer, no 1271 selector."
  claims: "6cfd3f4533e77c1e50638e5f85b5d4d99b2bc3f05f993800ea18dab83a1e857e"
related: []
---

## What happens

PuffPuffPandas's presaleMint checks the stored signer's ECDSA signature and is shut at the block: saleStatus is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0x3404684960fb687f2217b6e44a547130f4119c59#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresaleOn](https://etherscan.io/address/0x3404684960fb687f2217b6e44a547130f4119c59#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x6884…08a9](https://etherscan.io/address/0x6884efd53b2650679996d3ea206d116356da08a9), an account without code.

## Reviewer notes

### Mechanism

presaleMint (contracts/PuffPuffPandas.sol, line 68) recovers a signer on line 72 and tests it on line 72 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PuffPuffPandas.sol, line 128) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 2 at the block, so presaleMint reverts (line 69). The owner, an account without code that has sent transactions, can set the state it needs with setPresaleOn (line 105); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
