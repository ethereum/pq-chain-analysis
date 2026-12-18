---
id: deadfellaznanox-20ecda43-rotate-signer-before-migrating
format: 2
title: 'DeadfellazNanoX: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The pre-sale phase is shut (0 = NONE). The owner can set it back; then a signer with real code breaks pre-sale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  name: DeadfellazNanoX
  code: verified
  code_url: https://etherscan.io/address/0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Set the phase back to PRE_SALE and replace the signer with transferSigner before moving any signing account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  file: contracts/DF/DeadfellazNanoX.sol
  line: 277
  has: return signer == ECDSA.recover(hash, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  file: contracts/DF/Signable.sol
  line: 23
  has: function transferSigner
  says: transferSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  fn: signer()(address)
  is: '0x3264ffcadfba2926947e0f08972b0a8d358cd938'
  says: The signer it keeps in storage is 0x3264ffcadfba2926947e0f08972b0a8d358cd938 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3264ffcadfba2926947e0f08972b0a8d358cd938'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  file: contracts/DF/DeadfellazNanoX.sol
  lines:
  - 126
  - 130
  has: phaseRequired(Phase.PRE_SALE)
  says: the one signed entry preSaleMint runs only while the phase is PRE_SALE (its modifier, line 57, reverts otherwise)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: enum-order
  source: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  file: contracts/DF/DeadfellazNanoX.sol
  lines:
  - 17
  - 21
  has: NONE,
  says: the enum's first member is NONE, so phase() 0 means no minting
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-shut
  call: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  fn: phase()(uint8)
  is: 0
  says: 'the phase is 0 (NONE) at the block, so every preSaleMint call reverts MintNotAvailable'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-now
  call: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  fn: totalSupply()(uint256)
  is: 1993
  says: 1993 of the 100000 cap is minted at the block, so a reopened pre-sale has plain headroom
  for:
  - what
  - notes
- id: supply-cap
  call: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  fn: maxSupply()(uint256)
  is: 100000
  says: the cap is 100000 at the block
  for:
  - what
  - notes
- id: phase-setter
  source: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  file: contracts/DF/DeadfellazNanoX.sol
  line: 219
  has: function setPhase(Phase phase_) external onlyOwner
  says: the owner can set any phase and reopen the pre-sale window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc'
  fn: owner()(address)
  is: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  says: the owner is this live account at the block
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-live
  nonce: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  min: 1
  says: the owner's account has sent transactions (699), so it can set the phase and replace the signer
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: phase() is 0 (NONE) at the block and preSaleMint requires Phase.PRE_SALE, so the signed entry reverts before the check; the owner can setPhase to reopen"
  claims: "99fc1497b7ece8854fa53c19eb86aa7762df13d3ca11de46a6d69feda681af8d"
related: []
---

## What happens

DeadfellazNanoX checks an ECDSA signature in _verify against the signer it keeps in storage, but the pre-sale window is shut: the phase is NONE, so every pre-sale mint reverts before the check. The owner can set the phase; then a real-code signer breaks pre-sale mints. EIP-7702 still works.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc#code) requires the PRE_SALE phase, then [recovers](https://etherscan.io/address/0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc#code) the signature with ECDSA against the signer it keeps in storage.
- [setPhase and transferSigner](https://etherscan.io/address/0x20ecda43fdd84290c50dec35fe03b35f9bf2c6dc#code) set the phase and replace the signer; only the owner can call them.
- The phase is 0 (NONE) at the block. The signer at the block is [0x3264…d938](https://etherscan.io/address/0x3264ffcadfba2926947e0f08972b0a8d358cd938), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/DF/DeadfellazNanoX.sol, line 272) recovers a signer on line 277 and tests it on line 277 against the signer it keeps in storage (signer() returns 0x3264ffcadfba2926947e0f08972b0a8d358cd938); preSaleMint (line 126) is the one entry that calls it, behind the phaseRequired(Phase.PRE_SALE) modifier (lines 56-57). Neither isValidSignature selector is in the code, so that account is never asked. setPhase (line 219) sets the phase and transferSigner (contracts/DF/Signable.sol, line 23) writes the signer. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the one signed entry preSaleMint runs only in the PRE_SALE phase (line 130, modifier line 57) and phase() is 0 (NONE) at the block, so every call reverts MintNotAvailable before the signature check; 1993 of the 100000 cap is minted, so a reopened window has plain headroom. The owner, an account without code that has sent transactions (699), can set any phase (setPhase, line 219) and replace the signer (transferSigner, contracts/DF/Signable.sol, line 23); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the shut pre-sale phase and the owner's way to reopen it; migration notice and rating stand.
