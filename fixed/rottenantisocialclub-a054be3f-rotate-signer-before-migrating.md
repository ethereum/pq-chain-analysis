---
id: rottenantisocialclub-a054be3f-rotate-signer-before-migrating
format: 2
title: 'RottenAntiSocialClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner or the developer reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  name: RottenAntiSocialClub
  code: verified
  code_url: https://etherscan.io/address/0xa054be3f3a5e6880dc349ec32d715b8d07b2133f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x531a0dd30906366fa738acc2d48e790de54bd33e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  file: src/SignedMinting.sol
  line: 41
  has: address _signer = messageHash.recover(signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  file: src/SignedMinting.sol
  line: 42
  has: return mintingSigner == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  file: src/RASC.sol
  line: 109
  has: function setMintingSigner
  says: setMintingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  fn: mintingSigner()(address)
  is: '0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b'
  says: The signer it keeps in storage is 0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  file: 'RASC.sol'
  line: 60
  has: 'require(isPresaleActive, "Presale inactive");'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: mintPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  file: 'RASC.sol'
  lines: [101, 102]
  has: 'function setIsPresaleActive(bool _isPresaleActive) public onlyAuthorized { isPresaleActive = _isPresaleActive;'
  says: 'the owner or the developer can turn it on with setIsPresaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa054be3f3a5e6880dc349ec32d715b8d07b2133f'
  fn: 'owner()(address)'
  is: '0x531a0dd30906366fa738acc2d48e790de54bd33e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (SignedMinting.sol:41-42) compares the ECDSA-recovered address with stored mintingSigner 0xea7f\u2026eb0b (no code), no 1271 selector, setMintingSigner (RASC.sol:109) rotates it"
  claims: "2e86d09fa6984e8e3339faa8d26e78fdaf4ce3d93f5d08ee2a2e3a19fe5e0409"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (isPresaleActive() read; RASC.sol:60); the owner or the developer can reopen it with setIsPresaleActive (line 101); recovery against the signer, no 1271 selector."
  claims: "bf29d3d1acc7cb60662e2193d143fc2dc8a0b2c8ba5d0307145e17f8f37447f8"
related: []
---

## What happens

RottenAntiSocialClub's mintPresale checks the stored signer's ECDSA signature and is shut at the block: the presale is off. If the owner or the developer reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [validateSignature](https://etherscan.io/address/0xa054be3f3a5e6880dc349ec32d715b8d07b2133f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintingSigner and setIsPresaleActive](https://etherscan.io/address/0xa054be3f3a5e6880dc349ec32d715b8d07b2133f#code) change the signer and reopen mintPresale, which is shut at the block.
- The signer at the block is [0xea7f…eb0b](https://etherscan.io/address/0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b), an account without code.

## Reviewer notes

### Mechanism

validateSignature (src/SignedMinting.sol, line 33) recovers a signer on line 41 and tests it on line 42 against the signer it keeps in storage (mintingSigner() returns 0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b). Neither isValidSignature selector is in the code, so that account is never asked. _setMintingSigner (src/SignedMinting.sol, line 21) writes it, called by setMintingSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, so mintPresale reverts at line 60. The owner, an account without code that has sent transactions, or the developer can turn it on with setIsPresaleActive (line 101); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
