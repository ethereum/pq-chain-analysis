---
id: metahelmet-bd888e50-rotate-signer-before-migrating
format: 2
title: 'Metahelmet: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: No whitelist signer is set. If the owner sets one, a signer with real code breaks pre-mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd888e50969748805cdf77bcf283febe493f190c'
  name: Metahelmet
  code: verified
  code_url: https://etherscan.io/address/0xbd888e50969748805cdf77bcf283febe493f190c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x468ccd8cda9d4f9414a41220f6b08e8d5e9f3d16'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: If a signer is set again, replace it with setWhiteListSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbd888e50969748805cdf77bcf283febe493f190c'
  file: Metahelmet.sol
  line: 1506
  has: require(recover(hash,signature) == WHITELIST_SIGNER, "Invalid Signature");
  says: preMintMetahelmet recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbd888e50969748805cdf77bcf283febe493f190c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbd888e50969748805cdf77bcf283febe493f190c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbd888e50969748805cdf77bcf283febe493f190c'
  file: Metahelmet.sol
  line: 1455
  has: function setWhiteListSigner
  says: setWhiteListSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbd888e50969748805cdf77bcf283febe493f190c'
  fn: WHITELIST_SIGNER()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbd888e50969748805cdf77bcf283febe493f190c'
  file: 'Metahelmet.sol'
  line: 1492
  has: 'require(WHITELIST_SIGNER != address(0), "Pre-Mint is not available yet");'
  says: 'preMintMetahelmet, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbd888e50969748805cdf77bcf283febe493f190c'
  fn: 'WHITELIST_SIGNER()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'At the block WHITELIST_SIGNER() is the zero address, so the guard fails'
  for:
  - what
  - evidence-3
  - notes
- id: guard-setter
  source: '0xbd888e50969748805cdf77bcf283febe493f190c'
  file: 'Metahelmet.sol'
  lines:
  - 1455
  - 1456
  has: 'function setWhiteListSigner(address signer) public onlyOwner {'
  says: 'The owner can set one with setWhiteListSigner'
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0xbd888e50969748805cdf77bcf283febe493f190c'
  fn: 'owner()(address)'
  is: '0x468ccd8cda9d4f9414a41220f6b08e8d5e9f3d16'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(WHITELIST_SIGNER != address(0), \"Pre-Mint is not available yet\");') that fails at the block ( fn: 'WHITELIST_SIGNER()(address)'  is: '0x0000000000000000000000000000000000000000' ); the owner, an account without code, can reopen it ('function setWhiteListSigner(address signer) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "37759d0d0ec3405b1a329d27f7237ac011f7ed8823eae21e1b09a330bb9a13c4"
related: []
---

## What happens

Metahelmet checks the whitelist signer's ECDSA signature for pre-mints, but no signer is set. The owner can set one; then a signer that takes real code breaks pre-mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [preMintMetahelmet](https://etherscan.io/address/0xbd888e50969748805cdf77bcf283febe493f190c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhiteListSigner](https://etherscan.io/address/0xbd888e50969748805cdf77bcf283febe493f190c#code) sets the signer; only the owner can call it.
- No signer is set at the block: [WHITELIST_SIGNER()](https://etherscan.io/address/0xbd888e50969748805cdf77bcf283febe493f190c#readContract) returns the zero address.

## Reviewer notes

### Mechanism

preMintMetahelmet (Metahelmet.sol, line 1490) recovers a signer on line 1506 and tests it on line 1506 against the signer it keeps in storage (WHITELIST_SIGNER() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListSigner (Metahelmet.sol, line 1455) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: WHITELIST_SIGNER() is the zero address, so preMintMetahelmet, the signed entry, reverts at line 1492. The owner, an account without code that has sent transactions, can set one with setWhiteListSigner (line 1455); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
