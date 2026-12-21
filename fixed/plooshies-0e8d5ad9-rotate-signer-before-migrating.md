---
id: plooshies-0e8d5ad9-rotate-signer-before-migrating
format: 2
title: 'PLOOSHIES: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'InnercircleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  name: PLOOSHIES
  code: verified
  code_url: https://etherscan.io/address/0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 310
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  file: src/Plooshies.sol
  line: 146
  has: ).toEthSignedMessageHash().recover(_sig);
  says: innercircleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  file: src/Plooshies.sol
  line: 148
  has: if (sig_recover != signer) revert InvalidSignatureError();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  file: src/Plooshies.sol
  line: 207
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  fn: signer()(address)
  is: '0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6'
  says: The signer it keeps in storage is 0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  file: 'Plooshies.sol'
  line: 140
  has: 'if (!innercircleminting) revert InnerCircleMintClosedError();'
  says: 'innercircleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  fn: 'innercircleminting()(bool)'
  is: false
  says: 'innercircleminting at the block: innercircleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  file: 'Plooshies.sol'
  lines: [78, 79]
  has: 'function flipInnerCircleMint() external onlyOwner { innercircleminting = !innercircleminting;'
  says: 'the owner can turn it on with flipInnerCircleMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3'
  fn: 'owner()(address)'
  is: '0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6'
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
  note: "tools/verify_card.py, another model, from --prepare: innercircleMint is shut at the block (innercircleminting() read; Plooshies.sol:140); the owner can reopen it with flipInnerCircleMint (line 78); recovery against the signer, no 1271 selector."
  claims: "a0748f8cbb786534228606497c3c8874f73f52e45e0dcac88de451800446a020"
related: []
---

## What happens

PLOOSHIES's innercircleMint checks the stored signer's ECDSA signature, and at the block innercircleMint is shut: innercircleminting is off. The owner can turn it on; then a signer that takes real code breaks innercircleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [innercircleMint](https://etherscan.io/address/0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and flipInnerCircleMint](https://etherscan.io/address/0x0e8d5ad992b37f145ed1985d4bffcbc3d5bd6be3#code) change the signer and reopen innercircleMint, which is shut at the block.
- The signer at the block is [0x55e8…45c6](https://etherscan.io/address/0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6), an account without code.

## Reviewer notes

### Mechanism

innercircleMint (src/Plooshies.sol, line 135) recovers a signer on line 146 and tests it on line 148 against the signer it keeps in storage (signer() returns 0x55e8bbb07986b9f4d3adbb2b89d59f65c02745c6). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/Plooshies.sol, line 207) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: innercircleminting() is false at the block, so innercircleMint reverts (line 140). The owner, an account without code that has sent transactions, can turn it on with flipInnerCircleMint (line 78); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
