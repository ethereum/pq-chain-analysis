---
id: cubsgacha-c731d05d-rotate-signer-before-migrating
format: 2
title: 'CubsGacha: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PlayAttempt is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  name: CubsGacha
  code: verified
  code_url: https://etherscan.io/address/0xc731d05df3ee2fbf261502d15fd642d2e35bae7b#code
  copies: 2
  family: 66d499adbce18fa2fd8d07ab07297d33
  upgradeable: 'no'
  admin: '0x1e071930e10b6471f414b838cccce2ddef581ddf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  file: contracts/CubsGacha.sol
  line: 154
  has: if (_hashTypedDataV4(structHash).recover(signature) != mintSigner) revert InvalidProof();
  says: playAttempt recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  file: contracts/CubsGacha.sol
  line: 317
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  fn: mintSigner()(address)
  is: '0xe2a40ded814e5c3ec005afd13fb75ac34a3db6af'
  says: The signer it keeps in storage is 0xe2a40ded814e5c3ec005afd13fb75ac34a3db6af at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe2a40ded814e5c3ec005afd13fb75ac34a3db6af'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  file: 'CubsGacha.sol'
  line: 144
  has: 'if (!mintOpen) revert MintClosed();'
  says: 'playAttempt reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  fn: 'mintOpen()(bool)'
  is: false
  says: 'mintOpen at the block: playAttempt is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  file: 'CubsGacha.sol'
  lines: [298, 299]
  has: 'function setMintOpen(bool open) external onlyOwner { mintOpen = open;'
  says: 'the owner can turn it on with setMintOpen'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc731d05df3ee2fbf261502d15fd642d2e35bae7b'
  fn: 'owner()(address)'
  is: '0x1e071930e10b6471f414b838cccce2ddef581ddf'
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
  note: "tools/verify_card.py, another model, from --prepare: playAttempt is shut at the block (mintOpen() read; CubsGacha.sol:144); the owner can reopen it with setMintOpen (line 298); recovery against the signer, no 1271 selector."
  claims: "b48f9a3b122e4d18d365bdd90679da871994ead1fac02e6a8b80e9f7cfcf6fa1"
related: []
---

## What happens

CubsGacha's playAttempt checks the stored signer's ECDSA signature, and at the block playAttempt is shut: mintOpen is off. The owner can turn it on; then a signer that takes real code breaks playAttempt. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [playAttempt](https://etherscan.io/address/0xc731d05df3ee2fbf261502d15fd642d2e35bae7b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and setMintOpen](https://etherscan.io/address/0xc731d05df3ee2fbf261502d15fd642d2e35bae7b#code) change the signer and reopen playAttempt, which is shut at the block.
- The signer at the block is [0xe2a4…b6af](https://etherscan.io/address/0xe2a40ded814e5c3ec005afd13fb75ac34a3db6af), an account without code.

## Reviewer notes

### Mechanism

playAttempt (contracts/CubsGacha.sol, line 138) recovers a signer on line 154 and tests it on line 154 against the signer it keeps in storage (mintSigner() returns 0xe2a40ded814e5c3ec005afd13fb75ac34a3db6af). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/CubsGacha.sol, line 317) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintOpen() is false at the block, so playAttempt reverts (line 144). The owner, an account without code that has sent transactions, can turn it on with setMintOpen (line 298); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
