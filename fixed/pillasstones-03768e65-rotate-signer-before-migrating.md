---
id: pillasstones-03768e65-rotate-signer-before-migrating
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
  address: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  name: PillasStones
  code: verified
  code_url: https://etherscan.io/address/0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38#code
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
  source: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  file: src/PillasStones.sol
  line: 139
  has: if (ECDSA.recover(digest, sig) != signer) revert BadSignature();
  says: burnToMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  file: src/PillasStones.sol
  line: 271
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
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
  source: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  file: 'PillasStones.sol'
  line: 131
  has: 'if (!mintActive) revert MintInactive();'
  says: 'burnToMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  fn: 'mintActive()(bool)'
  is: false
  says: 'mintActive at the block: burnToMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
  file: 'PillasStones.sol'
  lines: [266, 267]
  has: 'function setMintActive(bool active) external onlyOwner { mintActive = active;'
  says: 'the owner can turn it on with setMintActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burnToMint compares ECDSA.recover to stored signer (PillasStones.sol:139), no 1271 selector; setSigner (line 271) is live since paramsSealed is false; signer 0xe779\u2026cdf9 has no code."
  claims: "cff9b557b9eabe5fe6f64740b6a76c57fe98c647e4d09a080279800a7a6e6793"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burnToMint is shut at the block (mintActive() read; PillasStones.sol:131); the owner can reopen it with setMintActive (line 266); recovery against the signer, no 1271 selector."
  claims: "050f1f28a17c3197155ddcb2d7f99ec12dbe0983e5763c696e09525a88a2f14c"
related: []
---

## What happens

PillasStones's burnToMint checks the stored signer's ECDSA signature, and at the block burnToMint is shut: mintActive is off. The owner can turn it on; then a signer that takes real code breaks burnToMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [burnToMint](https://etherscan.io/address/0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMintActive](https://etherscan.io/address/0x03768e65b5d04b8d5eaf458c8b8a42b5fa4e3a38#code) change the signer and reopen burnToMint, which is shut at the block.
- The signer at the block is [0xe779…cdf9](https://etherscan.io/address/0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9), an account without code.

## Reviewer notes

### Mechanism

burnToMint (src/PillasStones.sol, line 124) recovers a signer on line 139 and tests it on line 139 against the signer it keeps in storage (signer() returns 0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/PillasStones.sol, line 271) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive() is false at the block, so burnToMint reverts (line 131). The owner, an account without code that has sent transactions, can turn it on with setMintActive (line 266); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
