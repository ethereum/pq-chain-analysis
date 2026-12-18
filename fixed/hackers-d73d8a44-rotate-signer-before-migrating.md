---
id: hackers-d73d8a44-rotate-signer-before-migrating
format: 2
title: 'Hackers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowlistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  name: Hackers
  code: verified
  code_url: https://etherscan.io/address/0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be#code
  copies: 2
  family: c7ea6ebbdc33e0a991529171fdfeae70
  admin: '0x4099f945611e63733513fd2e3d3ac46124492820'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setAllowlistSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  file: contracts/arena.sol
  line: 226
  has: if (recoverSigner(message, signature) != allowlistSignerAddress) revert InvalidAllowlistSignature();
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  file: contracts/arena.sol
  line: 155
  has: function setAllowlistSignerAddress
  says: setAllowlistSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  fn: allowlistSignerAddress()(address)
  is: '0x4a09823f4408aa32c30d8ba722cedc7b5d1acf32'
  says: The signer it keeps in storage is 0x4a09823f4408aa32c30d8ba722cedc7b5d1acf32 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4a09823f4408aa32c30d8ba722cedc7b5d1acf32'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  file: 'arena.sol'
  line: 219
  has: 'if (mintingIsPaused) revert MintingPaused();'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  fn: 'mintingIsPaused()(bool)'
  is: true
  says: 'mintingIsPaused at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  file: 'arena.sol'
  lines: [145, 146]
  has: 'function setMintingIsPaused(bool _paused) external onlyOwner { mintingIsPaused = _paused;'
  says: 'the owner can turn it off with setMintingIsPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be'
  fn: 'owner()(address)'
  is: '0x4099f945611e63733513fd2e3d3ac46124492820'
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
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (mintingIsPaused() read; arena.sol:219); the owner can reopen it with setMintingIsPaused (line 145); recovery against the signer, no 1271 selector."
  claims: "12034ac6f504727c555d94f47c2ff2858f90d375995bd8db8273ffbe196710a6"
related: []
---

## What happens

Hackers's allowlistMint checks the stored signer's ECDSA signature, and at the block allowlistMint is shut: mintingIsPaused is on. The owner can turn it off; then a signer that takes real code breaks allowlistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSignerAddress and setMintingIsPaused](https://etherscan.io/address/0xd73d8a44fd42b1a4b3a89c8a54f2bba3867a91be#code) change the signer and reopen allowlistMint, which is shut at the block.
- The signer at the block is [0x4a09…cf32](https://etherscan.io/address/0x4a09823f4408aa32c30d8ba722cedc7b5d1acf32), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (contracts/arena.sol, line 202) recovers a signer on line 226 and tests it on line 226 against the signer it keeps in storage (allowlistSignerAddress() returns 0x4a09823f4408aa32c30d8ba722cedc7b5d1acf32). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSignerAddress (contracts/arena.sol, line 155) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintingIsPaused() is true at the block, so allowlistMint reverts (line 219). The owner, an account without code that has sent transactions, can turn it off with setMintingIsPaused (line 145); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
