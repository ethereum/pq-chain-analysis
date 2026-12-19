---
id: dualpower-a1e4892f-rotate-signer-before-migrating
format: 2
title: 'DualPower: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  name: DualPower
  code: verified
  code_url: https://etherscan.io/address/0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce737fb7ba93e2ba0dbd485d0762641cf6a1b567'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  file: contracts/DualPower.sol
  line: 179
  has: address signer = digest.recover(signature);
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  file: contracts/DualPower.sol
  line: 181
  has: if (signer == address(0) || signer != mintSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  file: contracts/DualPower.sol
  line: 230
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  fn: mintSigner()(address)
  is: '0xcbf55baed699137d8b68134072fec94b7d1ad542'
  says: The signer it keeps in storage is 0xcbf55baed699137d8b68134072fec94b7d1ad542 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcbf55baed699137d8b68134072fec94b7d1ad542'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  file: 'DualPower.sol'
  line: 169
  has: 'if (block.timestamp < _mintConfig.allowlistMintTime || block.timestamp > _mintConfig.publicMintTime) revert MintNotActive();'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  fn: 'mintConfig()(uint32,uint32,uint32,uint32,uint96,uint8,uint8)'
  is: [1670504400, 1671541200, 1671541260, 1000, 0, 1, 0]
  says: 'mintConfig at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  file: 'DualPower.sol'
  lines: [242, 254]
  has: 'function configureMint('
  says: 'the owner can set new times with configureMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01'
  fn: 'owner()(address)'
  is: '0xce737fb7ba93e2ba0dbd485d0762641cf6a1b567'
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
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (mintConfig() read; DualPower.sol:169); the owner can reopen it with configureMint (line 242); recovery against the signer, no 1271 selector."
  claims: "e912eb4e0c2ee3d95c11182c6732610a4d6ed9779ac9d5575d0f5c874abe0fe6"
related: []
---

## What happens

DualPower's allowlistMint checks the stored signer's ECDSA signature and is shut at the block: the allowlist window ended in December 2022. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and configureMint](https://etherscan.io/address/0xa1e4892fc0f3004d5dd24160bfc4b963e213cd01#code) change the signer and reopen allowlistMint, which is shut at the block.
- The signer at the block is [0xcbf5…d542](https://etherscan.io/address/0xcbf55baed699137d8b68134072fec94b7d1ad542), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (contracts/DualPower.sol, line 162) recovers a signer on line 179 and tests it on line 181 against the signer it keeps in storage (mintSigner() returns 0xcbf55baed699137d8b68134072fec94b7d1ad542). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/DualPower.sol, line 230) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintConfig() ends the allowlist at its public mint time, 1671541200 (December 2022), so allowlistMint reverts at line 169. The owner, an account without code that has sent transactions, can set new times with configureMint (line 242); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
