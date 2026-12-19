---
id: enigmatic-b8033230-rotate-signer-before-migrating
format: 2
title: 'Enigmatic: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PrivateMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  name: Enigmatic
  code: verified
  code_url: https://etherscan.io/address/0xb8033230cfcfb8819346d311b9201edad2b87fd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3f5444ebffc3c44ae01c022db484265248713de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  file: contracts/Enigmatic.sol
  line: 86
  has: ECDSA.recover(ethSignedMessageHash, signature) == signerWallet,
  says: privateMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  file: contracts/Enigmatic.sol
  line: 228
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  fn: signerWallet()(address)
  is: '0x53b327a86650051fcf5da5934c5681e887cd9cf4'
  says: The signer it keeps in storage is 0x53b327a86650051fcf5da5934c5681e887cd9cf4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x53b327a86650051fcf5da5934c5681e887cd9cf4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  file: 'Enigmatic.sol'
  line: 63
  has: 'require(privateMintActive, "Private mint is closed");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  fn: 'privateMintActive()(bool)'
  is: false
  says: 'privateMintActive at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  file: 'Enigmatic.sol'
  lines: [207, 208]
  has: 'function setPrivateMintActive(bool active) external onlyOwner { privateMintActive = active;'
  says: 'the owner can turn it on with setPrivateMintActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb8033230cfcfb8819346d311b9201edad2b87fd6'
  fn: 'owner()(address)'
  is: '0xb3f5444ebffc3c44ae01c022db484265248713de'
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
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (privateMintActive() read; Enigmatic.sol:63); the owner can reopen it with setPrivateMintActive (line 207); recovery against the signer, no 1271 selector."
  claims: "d9ff088a1f2ce8750cc488748e037a47c888e05387df56c864981c85fb986e04"
related: []
---

## What happens

Enigmatic's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: privateMintActive is off. The owner can turn it on; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [privateMint](https://etherscan.io/address/0xb8033230cfcfb8819346d311b9201edad2b87fd6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet and setPrivateMintActive](https://etherscan.io/address/0xb8033230cfcfb8819346d311b9201edad2b87fd6#code) change the signer and reopen privateMint, which is shut at the block.
- The signer at the block is [0x53b3…9cf4](https://etherscan.io/address/0x53b327a86650051fcf5da5934c5681e887cd9cf4), an account without code.

## Reviewer notes

### Mechanism

privateMint (contracts/Enigmatic.sol, line 57) recovers a signer on line 86 and tests it on line 86 against the signer it keeps in storage (signerWallet() returns 0x53b327a86650051fcf5da5934c5681e887cd9cf4). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/Enigmatic.sol, line 228) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateMintActive() is false at the block, so privateMint reverts (line 63). The owner, an account without code that has sent transactions, can turn it on with setPrivateMintActive (line 207); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
