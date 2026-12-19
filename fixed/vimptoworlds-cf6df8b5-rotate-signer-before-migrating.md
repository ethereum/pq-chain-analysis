---
id: vimptoworlds-cf6df8b5-rotate-signer-before-migrating
format: 2
title: 'VimptoWorlds: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both signed mints are off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  name: VimptoWorlds
  code: verified
  code_url: https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d5ce51d0446b223459159fb8bda7d8b28cbc866'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerificationAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: contracts/VimptoWorldsWithoutAuction.sol
  line: 136
  has: return recoverSigner(ethSignedHash, _signature) == verificationAdmin;
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: contracts/VimptoWorldsWithoutAuction.sol
  line: 116
  has: function setVerificationAdmin
  says: setVerificationAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: 'VimptoWorldsWithoutAuction.sol'
  line: 54
  has: 'require(whitelistMintStarted, "Whitelist mint not started yet");'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  fn: 'whitelistMintStarted()(bool)'
  is: false
  says: 'whitelistMintStarted at the block: mintWhitelist is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: 'VimptoWorldsWithoutAuction.sol'
  lines: [99, 100]
  has: 'function startWhitelist(bool _start) external onlyOwner { whitelistMintStarted = _start;'
  says: 'the owner can start one with startWhitelist'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  fn: 'owner()(address)'
  is: '0x4d5ce51d0446b223459159fb8bda7d8b28cbc866'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: 'VimptoWorldsWithoutAuction.sol'
  line: 69
  has: 'require(freeMintStarted, "Free mint not started yet");'
  says: 'mintFree, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  fn: 'freeMintStarted()(bool)'
  is: false
  says: 'the switch mintFree needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: 'VimptoWorldsWithoutAuction.sol'
  lines: [103, 104]
  has: 'function startFreeMint(bool _start) external onlyOwner { freeMintStarted = _start;'
  says: 'the owner can reopen mintFree'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 136 compares the ecrecover result with the stored verificationAdmin. Neither ERC-1271 selector is in the code, and the onlyOwner setVerificationAdmin (line 116) can replace the signer; the owner is a live EOA."
  claims: "ae7526ef54eb152e310c809f7704598c8c1e64575a28507621e40bdc9c2b9213"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (VimptoWorldsWithoutAuction.sol:54); the owner can reopen it with startWhitelist (line 99)."
  claims: "df4a4bb8d31b0ac43e1d03dca1bb02f6119b55311a722f240f3326f0c6fc73b6"
related: []
---

## What happens

VimptoWorlds's mintWhitelist checks the stored signer's ECDSA signature, and at the block mintWhitelist is shut: the whitelist and free mints are off. The owner can start one; then a signer that takes real code breaks mintWhitelist. The signer can be replaced first.

## Evidence

- [verifyOwnerSignature](https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerificationAdmin](https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code) changes the signer; only the owner can call it.
- At the block the whitelist and free mints are off; the owner can start one with [startWhitelist](https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code).

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/VimptoWorldsWithoutAuction.sol, line 134) recovers a signer on line 136 and tests it on line 136 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerificationAdmin (contracts/VimptoWorldsWithoutAuction.sol, line 116) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMintStarted() and freeMintStarted() are false, so mintWhitelist reverts at line 54 and mintFree at line 69. The owner, an account without code that has sent transactions, can start them with startWhitelist (line 99) or startFreeMint (line 103); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
