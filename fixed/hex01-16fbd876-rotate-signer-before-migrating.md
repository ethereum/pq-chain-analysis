---
id: hex01-16fbd876-rotate-signer-before-migrating
format: 2
title: 'HEX01: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The alpha mint is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  name: HEX01
  code: verified
  code_url: https://etherscan.io/address/0x16fbd87683002dd62063d4f98e2ec7ca3965f690#code
  copies: 1
  upgradeable: 'no'
  admin: '0x548d7ca341eb4bae804eff75b18c10588ce8e809'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: contracts/HEX01.sol
  line: 226
  has: return _signatureAddress == hash.recover(signature);
  says: matchAddresSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: contracts/HEX01.sol
  line: 228
  has: function setSignatureAddress
  says: setSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x527866865bf4a75fe9c293e342f46bf52f9d7c31'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: 'HEX01.sol'
  line: 89
  has: 'require( !_pausedAlpha, "1" );'
  says: 'Hex01AlphaMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  fn: '_pausedAlpha()(bool)'
  is: true
  says: '_pausedAlpha at the block: Hex01AlphaMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: 'HEX01.sol'
  lines: [191, 192]
  has: 'function pauseAlpha(bool val) public onlyOwner { _pausedAlpha = val;'
  says: 'the owner can unpause it with pauseAlpha'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  fn: 'owner()(address)'
  is: '0x548d7ca341eb4bae804eff75b18c10588ce8e809'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: 'HEX01.sol'
  line: 119
  has: 'require( !_pausedHex, "1" );'
  says: 'Hex01Mint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  fn: '_pausedHex()(bool)'
  is: true
  says: 'the switch Hex01Mint needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: 'HEX01.sol'
  lines: [194, 195]
  has: 'function pauseHex(bool val) public onlyOwner { _pausedHex = val;'
  says: 'the owner can reopen Hex01Mint'
  for: [what, notes]
- id: shut-also-2
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: 'HEX01.sol'
  line: 148
  has: 'require( !_pausedClaim, "Claim paused." );'
  says: 'Hex01PhysicalClaim, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2-flag
  call: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  fn: '_pausedClaim()(bool)'
  is: true
  says: 'the switch Hex01PhysicalClaim needs is off at the block'
  for: [what, notes]
- id: shut-also-2-setter
  source: '0x16fbd87683002dd62063d4f98e2ec7ca3965f690'
  file: 'HEX01.sol'
  lines: [197, 198]
  has: 'function pauseClaim(bool val) public onlyOwner { _pausedClaim = val;'
  says: 'the owner can reopen Hex01PhysicalClaim'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Hex01AlphaMint is shut at the block (_pausedAlpha() read; HEX01.sol:89); the owner can reopen it with pauseAlpha (line 191); recovery against the signer, no 1271 selector."
  claims: "16acb7c321c05e6ac3610c46ff1871552a238134a09a5a6cd342d154f2e380c9"
related: []
---

## What happens

HEX01's Hex01AlphaMint checks the stored signer's ECDSA signature, and at the block Hex01AlphaMint is shut: the alpha mint is paused. The owner can unpause it; then a signer that takes real code breaks Hex01AlphaMint. The signer can be replaced first.

## Evidence

- [matchAddresSignature](https://etherscan.io/address/0x16fbd87683002dd62063d4f98e2ec7ca3965f690#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureAddress and pauseAlpha](https://etherscan.io/address/0x16fbd87683002dd62063d4f98e2ec7ca3965f690#code) change the signer and reopen Hex01AlphaMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x5278…7c31](https://etherscan.io/address/0x527866865bf4a75fe9c293e342f46bf52f9d7c31), an account without code.

## Reviewer notes

### Mechanism

matchAddresSignature (contracts/HEX01.sol, line 225) recovers a signer on line 226 and tests it on line 226 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignatureAddress (contracts/HEX01.sol, line 228) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _pausedAlpha() is true at the block, so Hex01AlphaMint reverts (line 89). The owner, an account without code that has sent transactions, can unpause it with pauseAlpha (line 191); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
