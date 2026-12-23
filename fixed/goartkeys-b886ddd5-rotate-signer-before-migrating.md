---
id: goartkeys-b886ddd5-rotate-signer-before-migrating
format: 2
title: 'GoArtKeys: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  name: GoArtKeys
  code: verified
  code_url: https://etherscan.io/address/0xb886ddd5e27231952933b6d02e83f011932136dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff135a51abb0aceb94bb4b0f9456a8d9d2023847'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  file: contracts/GoArtKeys.sol
  line: 145
  has: require(recoverSigner(message, signature) == adminSigner, "Invalid signature");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  file: contracts/GoArtKeys.sol
  line: 79
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  fn: getAdminSigner()(address)
  is: '0xff135a51abb0aceb94bb4b0f9456a8d9d2023847'
  says: The signer it keeps in storage is 0xff135a51abb0aceb94bb4b0f9456a8d9d2023847 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xff135a51abb0aceb94bb4b0f9456a8d9d2023847'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  file: 'GoArtKeys.sol'
  lines: [135, 139]
  has: 'whenNotPaused'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  file: 'GoArtKeys.sol'
  lines: [255, 256]
  has: 'function unpause() public onlyOwner whenPaused { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb886ddd5e27231952933b6d02e83f011932136dc'
  fn: 'owner()(address)'
  is: '0xff135a51abb0aceb94bb4b0f9456a8d9d2023847'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 145 of mint checks the ecrecover result against the stored adminSigner, and setAdminSigner (line 79) replaces it. The signer 0xff13\u20263847 has no code, and neither ERC-1271 selector is in the bytecode."
  claims: "71ba19849aed4096e2e28d4d6ae0305a4b601a67b54c448355db668f6f39e628"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (paused() read; GoArtKeys.sol:135); the owner can reopen it with unpause (line 255); recovery against the signer, no 1271 selector."
  claims: "0292954ca33dd3cffbe2a4cf2919a109b3ed87052d5123709aa11d24dc7e667f"
related: []
---

## What happens

GoArtKeys's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xb886ddd5e27231952933b6d02e83f011932136dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminSigner and unpause](https://etherscan.io/address/0xb886ddd5e27231952933b6d02e83f011932136dc#code) change the signer and unpause mint, which is shut at the block; only the owner can call them.
- The signer at the block is [0xff13…3847](https://etherscan.io/address/0xff135a51abb0aceb94bb4b0f9456a8d9d2023847), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/GoArtKeys.sol, line 135) recovers a signer on line 145 and tests it on line 145 against the signer it keeps in storage (getAdminSigner() returns 0xff135a51abb0aceb94bb4b0f9456a8d9d2023847). Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/GoArtKeys.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so mint reverts (line 139). The owner, an account without code that has sent transactions, can unpause it with unpause (line 255); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
