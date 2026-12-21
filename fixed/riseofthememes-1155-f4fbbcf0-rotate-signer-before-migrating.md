---
id: riseofthememes-1155-f4fbbcf0-rotate-signer-before-migrating
format: 2
title: 'RiseOfTheMemes_1155: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Deposit is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  name: RiseOfTheMemes_1155
  code: verified
  code_url: https://etherscan.io/address/0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b3324b415464b861c004d51872869a4483474e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  file: contracts/RiseOfTheMemes_1155.sol
  line: 235
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  file: contracts/RiseOfTheMemes_1155.sol
  line: 236
  has: return (receivedAddress != address(0) &&
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  file: contracts/RiseOfTheMemes_1155.sol
  line: 288
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  fn: signerAddress()(address)
  is: '0xf1eaddf8453cc8953448b0a21e64c77b4203d230'
  says: The signer it keeps in storage is 0xf1eaddf8453cc8953448b0a21e64c77b4203d230 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf1eaddf8453cc8953448b0a21e64c77b4203d230'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  file: 'RiseOfTheMemes_1155.sol'
  line: 95
  has: 'require(stakingLaunched, "Staking is not launched yet");'
  says: 'deposit reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  fn: 'stakingLaunched()(bool)'
  is: false
  says: 'stakingLaunched at the block: deposit is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  file: 'RiseOfTheMemes_1155.sol'
  lines: [296, 298]
  has: 'function launchStaking() public onlyOwner { require(!stakingLaunched, "Staking has been launched already"); stakingLaunched = true;'
  says: 'the owner can turn it on with launchStaking'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa'
  fn: 'owner()(address)'
  is: '0x1b3324b415464b861c004d51872869a4483474e6'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 235-237 compare an ECDSA recovery with the stored signerAddress (0xf1ea\u2026d230, no code), the code has no 1271 selector, and onlyOwner updateSignerAddress (line 288) replaces the signer."
  claims: "486cf8fd856db7c93c33c7e947d02d334ca5c7cb5631a97d2f3d9cfb85e4b05f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit is shut at the block (stakingLaunched() read; RiseOfTheMemes_1155.sol:95); the owner can reopen it with launchStaking (line 296); recovery against the signer, no 1271 selector."
  claims: "c5d46c0236b29bb7587e0fb3c57d03e8c63523e52642f95033958d3a792304d1"
related: []
---

## What happens

RiseOfTheMemes_1155's deposit checks the stored signer's ECDSA signature, and at the block deposit is shut: stakingLaunched is off. The owner can turn it on; then a signer that takes real code breaks deposit. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and launchStaking](https://etherscan.io/address/0xf4fbbcf0a98a88bfc3890a2565e858c62ce4b8aa#code) change the signer and reopen deposit, which is shut at the block.
- The signer at the block is [0xf1ea…d230](https://etherscan.io/address/0xf1eaddf8453cc8953448b0a21e64c77b4203d230), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/RiseOfTheMemes_1155.sol, line 219) recovers a signer on line 235 and tests it on line 236 against the signer it keeps in storage (signerAddress() returns 0xf1eaddf8453cc8953448b0a21e64c77b4203d230). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/RiseOfTheMemes_1155.sol, line 288) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stakingLaunched() is false, so deposit reverts at line 95. The owner, an account without code that has sent transactions, can launch staking with launchStaking (line 296), which opens a 120-day window; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
