---
id: tdnbutterflycheckpoint-22916f08-rotate-signer-before-migrating
format: 2
title: 'TDNButterflyCheckpoint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistedMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  name: TDNButterflyCheckpoint
  code: verified
  code_url: https://etherscan.io/address/0x22916f08c234188e31dba79884cb25ae2d01e483#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d4cfb7f59b46eee72ad922c79a4da9dbba318ad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  file: TDNButterflyCheckpoint.sol
  line: 147
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  file: TDNButterflyCheckpoint.sol
  line: 102
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-condition
  source: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  file: TDNButterflyCheckpoint.sol
  line: 84
  has: require(whitelistedMintActive, "mint not live");
  says: whitelistedMint runs only while the whitelist mint is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-off
  call: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  fn: whitelistedMintActive()(bool)
  is: false
  says: The whitelist mint is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: mint-setter
  source: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  file: TDNButterflyCheckpoint.sol
  lines:
  - 98
  - 99
  has: function setWhitelistedMintActive(bool active) external onlyOwner { whitelistedMintActive = active;
  says: The owner can turn the whitelist mint on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  fn: owner()(address)
  is: '0x4d4cfb7f59b46eee72ad922c79a4da9dbba318ad'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  file: 'TDNButterflyCheckpoint.sol'
  line: 84
  has: 'require(whitelistedMintActive, "mint not live");'
  says: 'whitelistedMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  fn: 'whitelistedMintActive()(bool)'
  is: false
  says: 'whitelistedMintActive at the block: whitelistedMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  file: 'TDNButterflyCheckpoint.sol'
  lines: [98, 99]
  has: 'function setWhitelistedMintActive(bool active) external onlyOwner { whitelistedMintActive = active;'
  says: 'the owner can turn it on with setWhitelistedMintActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x22916f08c234188e31dba79884cb25ae2d01e483'
  fn: 'owner()(address)'
  is: '0x4d4cfb7f59b46eee72ad922c79a4da9dbba318ad'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (line 147) checks the recovered address against stored signerAddress, with no 1271 selector; onlyOwner setSignerAddress (line 102) can rotate it, and the owner is a live EOA (nonce 131)."
  claims: "36528441de135271e0ced695ab76e69cd0a65b1b5ae1716980f6765c6eeba2e4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistedMint needs whitelistedMintActive (TDNButterflyCheckpoint.sol:84), which is false at the block; the owner can turn it on (line 98)."
  claims: "2969ee0b1476e7f8dadb9b09df422b0ba5207d03e9a6811d0b4b0347d164c12d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistedMint is shut at the block (TDNButterflyCheckpoint.sol:84); the owner can reopen it with setWhitelistedMintActive (line 98)."
  claims: "cff0a0d14e372512b5d518c15dbd24660ead479bf38cbcc9824e99a095553b05"
related: []
---

## What happens

TDNButterflyCheckpoint's whitelistedMint checks the stored signer's ECDSA signature and is shut at the block: whitelistedMintActive is off. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [whitelistedMint](https://etherscan.io/address/0x22916f08c234188e31dba79884cb25ae2d01e483#code) runs only while the whitelist mint is on, then recovers the signature with ECDSA against the stored signer.
- At the block whitelistedMintActive is off; the owner can turn it on with [setWhitelistedMintActive](https://etherscan.io/address/0x22916f08c234188e31dba79884cb25ae2d01e483#code).
- The whitelist mint is off; the owner is [0x4d4c…18ad](https://etherscan.io/address/0x4d4cfb7f59b46eee72ad922c79a4da9dbba318ad), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (TDNButterflyCheckpoint.sol, line 146) recovers a signer on line 147 and tests it on line 147 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (TDNButterflyCheckpoint.sol, line 102) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistedMintActive() is false (line 84). The owner, an account without code that has sent transactions, can turn it on with setWhitelistedMintActive (line 98); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: whitelistedMintActive() is false at the block, so whitelistedMint reverts (line 84). The owner, an account without code that has sent transactions, can turn it on with setWhitelistedMintActive (line 98); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the whitelist mint is off and the owner's way to turn it on; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
