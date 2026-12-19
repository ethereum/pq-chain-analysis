---
id: dailyaction-59f05e17-rotate-signer-before-migrating
format: 2
title: 'DailyAction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner, a pauser, reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  name: DailyAction
  code: verified
  code_url: https://etherscan.io/address/0x59f05e17f597a73f375f687a33906a2e8a9ba9c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  file: DailyAction.sol
  line: 396
  has: address signer = hash.recover(_signature);
  says: validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  file: DailyAction.sol
  line: 397
  has: return (signer == validator);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  file: DailyAction.sol
  line: 361
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  fn: validator()(address)
  is: '0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556'
  says: The signer it keeps in storage is 0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  file: 'DailyAction.sol'
  line: 299
  has: 'require(!_paused, "paused");'
  says: 'request reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: request is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  file: 'DailyAction.sol'
  lines: [313, 314]
  has: 'function unpause() public onlyPauser whenPaused { _paused = false;'
  says: 'the owner, a pauser, can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  fn: 'owner()(address)'
  is: '0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-pauser
  call: '0x59f05e17f597a73f375f687a33906a2e8a9ba9c4'
  fn: 'isPauser(address)(bool)'
  args: ['0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556']
  is: true
  says: 'the owner holds the pauser role'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSig (DailyAction.sol:396-397) recovers with ECDSA and compares to stored validator 0x0cf9\u2026c556, a codeless account; setValidator (line 361) is onlyOwner, and that same key is owner."
  claims: "f969573d568b3c1d5ae06ea6caab5ac5b8c66023ba5194a25e3d1469997b41b5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: request is shut at the block (paused() read; DailyAction.sol:299); the owner, a pauser, can reopen it with unpause (line 313); recovery against the signer, no 1271 selector."
  claims: "1e957ea331cd023385b6e5696e917bc79d949c04d305f9d3f537953aef803c77"
related: []
---

## What happens

DailyAction's request checks the stored signer's ECDSA signature, and at the block request is shut: the contract is paused. The owner, a pauser, can unpause it; then a signer that takes real code breaks request. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSig](https://etherscan.io/address/0x59f05e17f597a73f375f687a33906a2e8a9ba9c4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator and unpause](https://etherscan.io/address/0x59f05e17f597a73f375f687a33906a2e8a9ba9c4#code) change the signer and reopen request, which is shut at the block.
- The signer at the block is [0x0cf9…c556](https://etherscan.io/address/0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556), an account without code.

## Reviewer notes

### Mechanism

validateSig (DailyAction.sol, line 393) recovers a signer on line 396 and tests it on line 397 against the signer it keeps in storage (validator() returns 0x0cf9ac0da034a84312b8783fe1a0b1b9349ec556). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (DailyAction.sol, line 361) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so request reverts in whenNotPaused (line 299). The owner, an account without code that has sent transactions and holds the pauser role, can unpause it with unpause (line 313); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
