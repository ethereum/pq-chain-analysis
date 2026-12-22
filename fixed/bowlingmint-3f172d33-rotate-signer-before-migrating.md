---
id: bowlingmint-3f172d33-rotate-signer-before-migrating
format: 2
title: 'BowlingMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is closed. If the owner reopens it, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  name: BowlingMint
  code: verified
  code_url: https://etherscan.io/address/0x3f172d3341a83005b01c6b46bb4681406b454890#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3eceb7aaf1146df4183707b83b90fed0c90f037'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCatchSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  file: contracts/BowlingMint.sol
  line: 188
  has: if (digest.recover(signature) != catchSigner) revert InvalidProof();
  says: mintStrike recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  file: contracts/BowlingMint.sol
  line: 375
  has: function setCatchSigner
  says: setCatchSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  fn: catchSigner()(address)
  is: '0xb3eceb7aaf1146df4183707b83b90fed0c90f037'
  says: The signer it keeps in storage is 0xb3eceb7aaf1146df4183707b83b90fed0c90f037 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb3eceb7aaf1146df4183707b83b90fed0c90f037'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  file: 'contracts/BowlingMint.sol'
  line: 170
  has: 'if (!mintOpen) revert MintClosed();'
  says: mintStrike, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  fn: 'mintOpen()(bool)'
  is: false
  says: At the block mintOpen() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  file: 'contracts/BowlingMint.sol'
  lines:
  - 344
  - 345
  has: 'function setMintOpen(bool open) external onlyOwner {'
  says: The owner can reopen it with setMintOpen
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3f172d3341a83005b01c6b46bb4681406b454890'
  fn: 'owner()(address)'
  is: '0xb3eceb7aaf1146df4183707b83b90fed0c90f037'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintStrike checks digest.recover against the stored catchSigner (BowlingMint.sol:188); setCatchSigner (line 375) is onlyOwner. The signer 0xb3ec\u2026f037 has no code, and neither 1271 selector is present."
  claims: "9a05dd28d605e0de30a1f2ab54966eb813e4942c161d12d551780fa00437e640"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (!mintOpen) revert MintClosed();') that fails at the block ( fn: 'mintOpen()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setMintOpen(bool open) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "e182e5b42c92cf7182bfd5dfa6e114dceb318f9f111388bc638a8a64e684f040"
related: []
---

## What happens

BowlingMint checks the signer's ECDSA signature for signed mints, but minting is closed. The owner can reopen it; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintStrike](https://etherscan.io/address/0x3f172d3341a83005b01c6b46bb4681406b454890#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCatchSigner and setMintOpen](https://etherscan.io/address/0x3f172d3341a83005b01c6b46bb4681406b454890#code) change the signer and reopen minting, which is closed; only the owner can call them.
- The signer at the block is [0xb3ec…f037](https://etherscan.io/address/0xb3eceb7aaf1146df4183707b83b90fed0c90f037), an account without code.

## Reviewer notes

### Mechanism

mintStrike (contracts/BowlingMint.sol, line 157) recovers a signer on line 188 and tests it on line 188 against the signer it keeps in storage (catchSigner() returns 0xb3eceb7aaf1146df4183707b83b90fed0c90f037). Neither isValidSignature selector is in the code, so that account is never asked. setCatchSigner (contracts/BowlingMint.sol, line 375) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintOpen() is false, so mintStrike, the signed entry, reverts at line 170. The owner, an account without code that has sent transactions, can reopen it with setMintOpen (line 344); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
