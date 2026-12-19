---
id: savantbridgevault-b9638440-rotate-signer-before-migrating
format: 2
title: 'SavantBridgeVault: no signer is set at the block'
status: confirmed
severity: INFORMATIONAL
justification: Releases are off. If the owner sets a signer, a signer with real code breaks releases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  name: SavantBridgeVault
  code: verified
  code_url: https://etherscan.io/address/0xb96384401cf0493f5280a8b1f1d76935b0111000#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0c4d5b52d118796b53cdd4f80d8697a788e96b07'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: If a signer is set again, replace it with setReleaseSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  file: src/SavantBridgeVault.sol
  line: 119
  has: if (ECDSA.recover(digest, signature) != signer) revert InvalidVoucher();
  says: release recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  file: src/SavantBridgeVault.sol
  line: 186
  has: function setReleaseSigner
  says: setReleaseSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  fn: releaseSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  file: 'src/SavantBridgeVault.sol'
  line: 105
  has: 'if (signer == address(0)) revert ReleasesDisabled();'
  says: 'release, the signed entry, reverts while no release signer is set'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  fn: 'releaseSigner()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'At the block releaseSigner() is the zero address, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  file: 'src/SavantBridgeVault.sol'
  line: 186
  has: 'function setReleaseSigner(address signer) external onlyOwner {'
  says: 'The owner can turn releases on by setting a signer with setReleaseSigner'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb96384401cf0493f5280a8b1f1d76935b0111000'
  fn: 'owner()(address)'
  is: '0x0c4d5b52d118796b53cdd4f80d8697a788e96b07'
  says: 'The owner, who can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x0c4d5b52d118796b53cdd4f80d8697a788e96b07'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0x0c4d5b52d118796b53cdd4f80d8697a788e96b07'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release reverts ReleasesDisabled (SavantBridgeVault.sol:105) before the ECDSA check (119) while releaseSigner is zero; onlyOwner setReleaseSigner (186) reopens it, owner is a live EOA"
  claims: "3f0a977a50167cb9daa6b404adcdd97ff2faac3b4a55ded21f218386cff0551d"
related: []
---

## What happens

SavantBridgeVault checks the release signer's ECDSA signature in release, but releases are off: no signer is set. The owner can set one; then a signer that takes real code breaks releases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [release](https://etherscan.io/address/0xb96384401cf0493f5280a8b1f1d76935b0111000#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setReleaseSigner](https://etherscan.io/address/0xb96384401cf0493f5280a8b1f1d76935b0111000#code) sets the signer and so turns releases on, which are off; only the owner can call it.
- No signer is set at the block: [releaseSigner()](https://etherscan.io/address/0xb96384401cf0493f5280a8b1f1d76935b0111000#readContract) returns the zero address.

## Reviewer notes

### Mechanism

release (src/SavantBridgeVault.sol, line 98) recovers a signer on line 119 and tests it on line 119 against the signer it keeps in storage (releaseSigner() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setReleaseSigner (src/SavantBridgeVault.sol, line 186) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: releaseSigner() is the zero address, so release, the signed entry, reverts with ReleasesDisabled on line 105. The owner, an account without code that has sent transactions, can set a signer with setReleaseSigner (line 186, onlyOwner); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
