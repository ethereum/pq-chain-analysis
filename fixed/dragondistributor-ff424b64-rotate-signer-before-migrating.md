---
id: dragondistributor-ff424b64-rotate-signer-before-migrating
format: 2
title: 'DragonDistributor: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "All signed mint windows have ended. The owner can extend a window with tokens left."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  name: DragonDistributor
  code: verified
  code_url: https://etherscan.io/address/0xff424b641053f55cfb15a9ee066bd593f9aecc9c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66'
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
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DistributorBase.sol
  line: 19
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DistributorBase.sol
  line: 20
  has: if(signer != owner) {
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: owner()(address)
  is: '0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66'
  says: Its owner is 0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DragonDistributor.sol
  line: 133
  has: block.timestamp > _endTimeA
  says: 'Verified guard or reopening control: block.timestamp > _endTimeA'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DragonDistributor.sol
  line: 158
  has: block.timestamp > _endTimeB
  says: 'Verified guard or reopening control: block.timestamp > _endTimeB'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DragonDistributor.sol
  line: 188
  has: block.timestamp > _endTimePublic
  says: 'Verified guard or reopening control: block.timestamp > _endTimePublic'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DragonDistributor.sol
  line: 74
  has: public onlyOwner
  says: 'Verified guard or reopening control: public onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DragonDistributor.sol
  line: 75
  has: _endTimeA = end
  says: 'Verified guard or reopening control: _endTimeA = end'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  source: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  file: src/DragonDistributor.sol
  line: 84
  has: public onlyOwner
  says: 'Verified guard or reopening control: public onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: timeWindows()(uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - 1711346400
  - 1711368000
  - 1711346400
  - 1711368000
  - 1711346400
  - 1711368000
  says: All three windows ended in 2024
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: remainingASupply()(uint256)
  is: 10
  says: remainingASupply at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: remainingBSupply()(uint256)
  is: 81
  says: remainingBSupply at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: remainingPublicSupply()(uint256)
  is: 0
  says: remainingPublicSupply at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-11
  call: '0xff424b641053f55cfb15a9ee066bd593f9aecc9c'
  fn: owner()(address)
  is: '0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _checkSignature recovers via ECDSA and requires owner() (DistributorBase.sol:19-20), no 1271 selector; owner 0xd274\u2026ec66 has no code; transferOwnership replaces it."
  claims: "e19d27f887e0fbc67db50aced25a3521a3ab5f8b1cceeed7a969ddb804b44514"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All signed mint windows have ended. The owner can extend a window with tokens left."
  claims: "3f9caabe6cde2abf54caa307727ac93863ca4583e193a0e908f836eec4fd983e"
related: []
---

## What happens

DragonDistributor refuses signed mints because all three windows have ended. The owner can extend a whitelist window that still has tokens. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- All three [mint paths](https://etherscan.io/address/0xff424b641053f55cfb15a9ee066bd593f9aecc9c#code) check their own end time. The owner can extend the whitelist windows.
- [transferOwnership](https://etherscan.io/address/0xff424b641053f55cfb15a9ee066bd593f9aecc9c#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd274…ec66](https://etherscan.io/address/0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66), an account without code.

## Reviewer notes

### Mechanism

_checkSignature (src/DistributorBase.sol, line 12) recovers a signer on line 19 and tests it on line 20 against its owner (owner() returns 0xd274b4aa6ca3e1d0bed3f407f32465f07da5ec66). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both whitelist allocations have room, while the public allocation is empty.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
