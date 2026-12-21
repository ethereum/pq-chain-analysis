---
id: abblegacy-cbf67cfc-rotate-signer-before-migrating
format: 2
title: 'ABBLegacy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowlistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  name: ABBLegacy
  code: verified
  code_url: https://etherscan.io/address/0xcbf67cfc038bb24ade318e2eada949759e4e0503#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2489d114b98ddb3694e6697854876e16ec5b5b96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  file: contracts/MintpassValidator.sol
  line: 34
  has: address signer = ECDSA.recover(digest, signature);
  says: validateMintpass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  file: contracts/MintpassValidator.sol
  line: 37
  has: signer == SIGNER_WALLET,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  file: contracts/ABBLegacy.sol
  line: 391
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  fn: SIGNER_WALLET()(address)
  is: '0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17'
  says: The signer it keeps in storage is 0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  file: 'ABBLegacy.sol'
  lines: [250, 253]
  has: 'require( allowlistMintEnabled == true, "ABB Legacy: Allowlist Minting is not Enabled" );'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  fn: 'allowlistMintEnabled()(bool)'
  is: false
  says: 'allowlistMintEnabled at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  file: 'ABBLegacy.sol'
  lines: [351, 355]
  has: 'function setMintingEnabled( bool _allowlistMintEnabled, bool _publicMintEnabled ) public virtual onlyOwner { allowlistMintEnabled = _allowlistMintEnabled;'
  says: 'the owner can turn it on with setMintingEnabled'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xcbf67cfc038bb24ade318e2eada949759e4e0503'
  fn: 'owner()(address)'
  is: '0x2489d114b98ddb3694e6697854876e16ec5b5b96'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateMintpass (MintpassValidator.sol:34-37) compares the ECDSA-recovered address with SIGNER_WALLET 0xdf8d\u20267f17, a code-less account; the owner can replace it via setSignerWallet (ABBLegacy.sol:391)."
  claims: "7518c26cf19d86a997e3d5a17e3875ce32f6f1ce864ce62761a7ae072c68a697"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (allowlistMintEnabled() read; ABBLegacy.sol:250); the owner can reopen it with setMintingEnabled (line 351); recovery against the signer, no 1271 selector."
  claims: "9579ddba7d8296b92a79da46364c023925f2b4f07b87fc1d90d7da4b90f15df3"
related: []
---

## What happens

ABBLegacy's allowlistMint checks the stored signer's ECDSA signature, and at the block allowlistMint is shut: allowlistMintEnabled is off. The owner can turn it on; then a signer that takes real code breaks allowlistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateMintpass](https://etherscan.io/address/0xcbf67cfc038bb24ade318e2eada949759e4e0503#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet and setMintingEnabled](https://etherscan.io/address/0xcbf67cfc038bb24ade318e2eada949759e4e0503#code) change the signer and reopen allowlistMint, which is shut at the block.
- The signer at the block is [0xdf8d…7f17](https://etherscan.io/address/0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17), an account without code.

## Reviewer notes

### Mechanism

validateMintpass (contracts/MintpassValidator.sol, line 28) recovers a signer on line 34 and tests it on line 37 against the signer it keeps in storage (SIGNER_WALLET() returns 0xdf8d2b9c6ed300edc38f24133a2e1ac150ff7f17). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/ABBLegacy.sol, line 391) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistMintEnabled() is false at the block, so allowlistMint reverts (line 250). The owner, an account without code that has sent transactions, can turn it on with setMintingEnabled (line 351); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
