---
id: onchainpixels-57ffcfca-rotate-signer-before-migrating
format: 2
title: 'OnChainPixels: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Whitelist minting is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  name: OnChainPixels
  code: verified
  code_url: https://etherscan.io/address/0x57ffcfca0b80089c266082b5499e45b30db7f7b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x114c0f4928c60e80050a6cc479d4d31233e599a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  file: contracts/OnChainPixels.sol
  line: 584
  has: return hash.toEthSignedMessageHash().recover(signature) == owner();
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  fn: owner()(address)
  is: '0x114c0f4928c60e80050a6cc479d4d31233e599a9'
  says: Its owner is 0x114c0f4928c60e80050a6cc479d4d31233e599a9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x114c0f4928c60e80050a6cc479d4d31233e599a9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  file: 'contracts/OnChainPixels.sol'
  line: 142
  has: 'require(whitelistMintActive, "Whitelist minting not active");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  fn: 'whitelistMintActive()(bool)'
  is: false
  says: 'At the block whitelistMintActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  file: 'contracts/OnChainPixels.sol'
  lines:
  - 128
  - 129
  has: 'function setWhitelistMintActive(bool _active) external onlyOwner {'
  says: 'The owner can turn it on with setWhitelistMintActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x57ffcfca0b80089c266082b5499e45b30db7f7b6'
  fn: 'owner()(address)'
  is: '0x114c0f4928c60e80050a6cc479d4d31233e599a9'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyOwnerSignature (OnChainPixels.sol:584) checks ECDSA only against owner(); no 1271 selector; transferOwnership present; owner 0x114c\u202699a9 has no code"
  claims: "eefe8d8e33ad8091194f67f9f7f7c77f80142f8b90e4d83a4492df831c772fab"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(whitelistMintActive, \"Whitelist minting not active\");') that fails at the block ( fn: 'whitelistMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWhitelistMintActive(bool _active) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "a3033032e88e74e6d6b1a3ce886bd916b68a94d1196871e9d57a3eab44a445dc"
related: []
---

## What happens

OnChainPixels checks the signer's ECDSA signature for whitelist mints, but whitelist minting is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyOwnerSignature](https://etherscan.io/address/0x57ffcfca0b80089c266082b5499e45b30db7f7b6#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setWhitelistMintActive](https://etherscan.io/address/0x57ffcfca0b80089c266082b5499e45b30db7f7b6#code) change the signer and turn whitelist minting on, which is off; only the owner can call them.
- The signer at the block is [0x114c…99a9](https://etherscan.io/address/0x114c0f4928c60e80050a6cc479d4d31233e599a9), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/OnChainPixels.sol, line 583) recovers a signer on line 584 and tests it on line 584 against its owner (owner() returns 0x114c0f4928c60e80050a6cc479d4d31233e599a9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMintActive() is false, so whitelistMint, the signed entry, reverts at line 142. The owner, an account without code that has sent transactions, can turn it on with setWhitelistMintActive (line 128); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
