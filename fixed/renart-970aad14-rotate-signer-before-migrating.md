---
id: renart-970aad14-rotate-signer-before-migrating
format: 2
title: 'RenArt: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale stage has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  name: RenArt
  code: verified
  code_url: https://etherscan.io/address/0x970aad14d99ab8ff4dc699458a2183f44c1a6507#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7f0b17171c8cdf71445846066c5dfb58774dce9'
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
  source: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  file: contracts/RenArt.sol
  line: 155
  has: owner() == ECDSA.recover(digest, signature),
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  fn: owner()(address)
  is: '0xd7f0b17171c8cdf71445846066c5dfb58774dce9'
  says: Its owner is 0xd7f0b17171c8cdf71445846066c5dfb58774dce9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd7f0b17171c8cdf71445846066c5dfb58774dce9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  file: 'RenArt.sol'
  line: 104
  has: 'require(block.timestamp <= stageInfo.endTime, "Sale already ended");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  fn: 'stageInfo()(bool,uint8,uint16,uint32,uint32,uint160)'
  is: [true, 3, 9500, 1656604800, 1767110400, 350000000000000000]
  says: 'stageInfo at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  file: 'RenArt.sol'
  lines: [168, 175]
  has: 'function nextStage(StageInfo memory _stageInfo) external onlyOwner {'
  says: 'the owner can set a new stage with nextStage'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x970aad14d99ab8ff4dc699458a2183f44c1a6507'
  fn: 'owner()(address)'
  is: '0xd7f0b17171c8cdf71445846066c5dfb58774dce9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (RenArt.sol:155) accepts only owner() == ECDSA.recover with no ERC-1271 path; owner 0xd7f0\u2026dce9 has no code; Ownable transferOwnership replaces the signer."
  claims: "ad6a278d5a0d6d440340e4ee05eb216b48d0e924633cd8d8c50cc9e4f93b257f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (stageInfo() read; RenArt.sol:104); the owner can reopen it with nextStage (line 168); recovery against the signer, no 1271 selector."
  claims: "df49e15189c4813ee717e1e1d4a493ae3814d9878e9b9fdda1198cf5e2c52a97"
related: []
---

## What happens

RenArt's whitelistMint checks its owner's ECDSA signature, and at the block whitelistMint is shut: stage 3 ended in December 2025. The owner can set a new stage; then a signer that takes real code breaks whitelistMint. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [_verify](https://etherscan.io/address/0x970aad14d99ab8ff4dc699458a2183f44c1a6507#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and nextStage](https://etherscan.io/address/0x970aad14d99ab8ff4dc699458a2183f44c1a6507#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0xd7f0…dce9](https://etherscan.io/address/0xd7f0b17171c8cdf71445846066c5dfb58774dce9), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/RenArt.sol, line 136) recovers a signer on line 155 and tests it on line 155 against its owner (owner() returns 0xd7f0b17171c8cdf71445846066c5dfb58774dce9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stageInfo() has endTime 1767110400 (December 2025), so whitelistMint reverts at line 104. The owner, an account without code that has sent transactions, can set a new stage with nextStage (line 168); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
