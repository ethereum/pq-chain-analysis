---
id: fortunedao-970d5e0b-rotate-signer-before-migrating
format: 2
title: 'FortuneDao: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  name: FortuneDao
  code: verified
  code_url: https://etherscan.io/address/0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  file: FortuneDao.sol
  line: 1733
  has: return (_recover(hash, signature) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  file: FortuneDao.sol
  line: 1843
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa6d9e1682dca1080463caea9470d775ec208b6dc'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  file: 'FortuneDao.sol'
  line: 1772
  has: 'require(status == Status.WhitelistSale, "WhitelistSale is not active.");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  fn: 'status()(uint8)'
  is: 3
  says: 'status at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  file: 'FortuneDao.sol'
  lines: [1838, 1839]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set the state it needs with setStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9'
  fn: 'owner()(address)'
  is: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (status() read; FortuneDao.sol:1772); the owner can reopen it with setStatus (line 1838); recovery against the signer, no 1271 selector."
  claims: "2deb4c55409bf0734cdc786f9fff576909376ca954a4e25bb0cf29f84ee232fe"
related: []
---

## What happens

FortuneDao's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: status is not in the state whitelistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0x970d5e0bd5c4f193fccf7fd579590c5f5c69b2d9#code) change the signer and reopen whitelistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xa6d9…b6dc](https://etherscan.io/address/0xa6d9e1682dca1080463caea9470d775ec208b6dc), an account without code.

## Reviewer notes

### Mechanism

_verify (FortuneDao.sol, line 1728) recovers a signer on line 1733 and tests it on line 1733 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (FortuneDao.sol, line 1843) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3 at the block, so whitelistMint reverts (line 1772). The owner, an account without code that has sent transactions, can set the state it needs with setStatus (line 1838); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
