---
id: pillasstones-c2fee7b6-rotate-signer-before-migrating
format: 2
title: 'PillasStones: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'BurnToMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  name: PillasStones
  code: verified
  code_url: https://etherscan.io/address/0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc555b97413b53dacf142a93399268f2a62d793f0'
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
  source: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  file: src/PillasStones.sol
  line: 132
  has: if (ECDSA.recover(digest, sig) != signer) revert BadSignature();
  says: burnToMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  file: src/PillasStones.sol
  line: 229
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  fn: signer()(address)
  is: '0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9'
  says: The signer it keeps in storage is 0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  file: 'PillasStones.sol'
  line: 124
  has: 'if (!mintActive) revert MintInactive();'
  says: 'burnToMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  fn: 'mintActive()(bool)'
  is: false
  says: 'mintActive at the block: burnToMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  file: 'PillasStones.sol'
  lines: [224, 225]
  has: 'function setMintActive(bool active) external onlyOwner { mintActive = active;'
  says: 'the owner can turn it on with setMintActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4'
  fn: 'owner()(address)'
  is: '0xc555b97413b53dacf142a93399268f2a62d793f0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burnToMint (src/PillasStones.sol:132) accepts only the stored signer, an account without code, via ECDSA with no 1271 path; owner-only setSigner (229) is open since paramsSealed is false"
  claims: "59d154d5ee69a8dc3f10a8aaa181cda2fc132569cc0298466f89cdf659f4c469"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burnToMint is shut at the block (mintActive() read; PillasStones.sol:124); the owner can reopen it with setMintActive (line 224); recovery against the signer, no 1271 selector."
  claims: "d068ac845219fb508bd1597bc8fab3583bb986d11a3e3bbb54f4cb3d15e2b85e"
related: []
---

## What happens

PillasStones's burnToMint checks the stored signer's ECDSA signature, and at the block burnToMint is shut: mintActive is off. The owner can turn it on; then a signer that takes real code breaks burnToMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [burnToMint](https://etherscan.io/address/0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMintActive](https://etherscan.io/address/0xc2fee7b662eaefa719e31662fd5bf2bd4629c6a4#code) change the signer and reopen burnToMint, which is shut at the block.
- The signer at the block is [0xe779…cdf9](https://etherscan.io/address/0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9), an account without code.

## Reviewer notes

### Mechanism

burnToMint (src/PillasStones.sol, line 117) recovers a signer on line 132 and tests it on line 132 against the signer it keeps in storage (signer() returns 0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/PillasStones.sol, line 229) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive() is false at the block, so burnToMint reverts (line 124). The owner, an account without code that has sent transactions, can turn it on with setMintActive (line 224); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
