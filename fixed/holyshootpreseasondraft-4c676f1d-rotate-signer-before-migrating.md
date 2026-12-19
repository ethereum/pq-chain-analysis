---
id: holyshootpreseasondraft-4c676f1d-rotate-signer-before-migrating
format: 2
title: 'HolyShootPreSeasonDraft: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The VIP window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  name: HolyShootPreSeasonDraft
  code: verified
  code_url: https://etherscan.io/address/0x4c676f1d9e91025e8d0b879450fe1f84acb2920f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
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
  source: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  file: contracts/HolyShxxtPreSeasonDraft.sol
  line: 143
  has: address signer = ecrecover(digest, _vSig, _rSig, _sSig);
  says: mintByVIPWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  file: contracts/HolyShxxtPreSeasonDraft.sol
  line: 144
  has: require(signer == owner(), "The signature is not from us, please check again");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  fn: owner()(address)
  is: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
  says: Its owner is 0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  file: 'HolyShxxtPreSeasonDraft.sol'
  lines: [86, 87]
  has: 'require( block.timestamp < openingHours,'
  says: 'mintByVIPWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  fn: 'openingHours()(uint256)'
  is: 1654866000
  says: 'openingHours at the block: mintByVIPWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  file: 'HolyShxxtPreSeasonDraft.sol'
  lines: [115, 116]
  has: 'function setOpeningHours(uint256 _openingHours) external onlyOwner { openingHours = _openingHours;'
  says: 'the owner can move the opening with setOpeningHours'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4c676f1d9e91025e8d0b879450fe1f84acb2920f'
  fn: 'owner()(address)'
  is: '0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4'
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintByVIPWhitelist is shut at the block (openingHours() read; HolyShxxtPreSeasonDraft.sol:86); the owner can reopen it with setOpeningHours (line 115); recovery against the signer, no 1271 selector."
  claims: "78412f18aa4e9595384e347241aa06eaf5dfa682a5f7b360e06b39652799fe8d"
related: []
---

## What happens

HolyShootPreSeasonDraft's mintByVIPWhitelist checks its owner's ECDSA signature and is shut at the block: the VIP window closed when the store opened in June 2022. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintByVIPWhitelist](https://etherscan.io/address/0x4c676f1d9e91025e8d0b879450fe1f84acb2920f#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setOpeningHours](https://etherscan.io/address/0x4c676f1d9e91025e8d0b879450fe1f84acb2920f#code) change the signer and reopen mintByVIPWhitelist, which is shut at the block.
- The signer at the block is [0xcc2e…9ff4](https://etherscan.io/address/0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4), an account without code.

## Reviewer notes

### Mechanism

mintByVIPWhitelist (contracts/HolyShxxtPreSeasonDraft.sol, line 125) recovers a signer on line 143 and tests it on line 144 against its owner (owner() returns 0xcc2e70f7f7e8a81276a6194ea50daa30fd359ff4). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: openingHours() is 1654866000 (June 2022), so the whenVIPWhitelistOpened modifier reverts at line 86. The owner, an account without code that has sent transactions, can move it with setOpeningHours (line 115); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
