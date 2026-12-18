---
id: erc721rexample-8402d73f-rotate-signer-before-migrating
format: 2
title: 'ERC721RExample: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PreSaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  name: ERC721RExample
  code: verified
  code_url: https://etherscan.io/address/0x8402d73faa0854f00d10866bbdda2d431fc2a298#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2e10736ef2137b53074e9d7439b3bf31d402dbd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWlSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  file: ArtropodsN.sol
  line: 38
  has: return keccak256(abi.encodePacked(msg.sender)).toEthSignedMessageHash().recover(signature) == wlSigner;
  says: verifyWlSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  file: ArtropodsN.sol
  line: 41
  has: function setWlSigner
  says: setWlSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  fn: wlSigner()(address)
  is: '0xd9cc9eae139be46d3309e33577076a9344afa324'
  says: The signer it keeps in storage is 0xd9cc9eae139be46d3309e33577076a9344afa324 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd9cc9eae139be46d3309e33577076a9344afa324'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  file: 'ArtropodsN.sol'
  line: 50
  has: 'require(presaleActive, "Presale is not active");'
  says: 'preSaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: preSaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  file: 'ArtropodsN.sol'
  lines: [160, 161]
  has: 'function togglePresaleStatus() external onlyOwner { presaleActive = !presaleActive;'
  says: 'the owner can turn it on with togglePresaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x8402d73faa0854f00d10866bbdda2d431fc2a298'
  fn: 'owner()(address)'
  is: '0xe2e10736ef2137b53074e9d7439b3bf31d402dbd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 38 accepts only the stored wlSigner (0xd9cc\u2026a324, no code) and has no ERC-1271 path; setWlSigner (line 41) is owner-only, and the owner is a live account with no code."
  claims: "5e07e45a858aa0baafefc03baa41b05ae8da4b4da1ea5ae867fa4f2698508dbf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint is shut at the block (presaleActive() read; ArtropodsN.sol:50); the owner can reopen it with togglePresaleStatus (line 160); recovery against the signer, no 1271 selector."
  claims: "285d71d6e2f05a980ada9b53c4a9ff1b533a4192c776e50d14c8857844165a38"
related: []
---

## What happens

ERC721RExample's preSaleMint checks the stored signer's ECDSA signature, and at the block preSaleMint is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks preSaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyWlSignature](https://etherscan.io/address/0x8402d73faa0854f00d10866bbdda2d431fc2a298#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWlSigner and togglePresaleStatus](https://etherscan.io/address/0x8402d73faa0854f00d10866bbdda2d431fc2a298#code) change the signer and reopen preSaleMint, which is shut at the block.
- The signer at the block is [0xd9cc…a324](https://etherscan.io/address/0xd9cc9eae139be46d3309e33577076a9344afa324), an account without code.

## Reviewer notes

### Mechanism

verifyWlSignature (ArtropodsN.sol, line 37) recovers a signer on line 38 and tests it on line 38 against the signer it keeps in storage (wlSigner() returns 0xd9cc9eae139be46d3309e33577076a9344afa324). Neither isValidSignature selector is in the code, so that account is never asked. setWlSigner (ArtropodsN.sol, line 41) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so preSaleMint reverts (line 50). The owner, an account without code that has sent transactions, can turn it on with togglePresaleStatus (line 160); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
