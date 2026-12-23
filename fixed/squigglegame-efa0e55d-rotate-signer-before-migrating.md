---
id: squigglegame-efa0e55d-rotate-signer-before-migrating
format: 2
title: 'SquiggleGame: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Score locking is closed. If the owner opens it, a signer with real code breaks signed score locks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  name: SquiggleGame
  code: verified
  code_url: https://etherscan.io/address/0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfa96217c8910a260f377ed9b0dd7044692e0b7f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setScoreValidatorAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  file: SquiggleGame.sol
  line: 225
  has: address resolvedAddr = ECDSA.recover(msgHash, _sig);
  says: lockScore recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  file: SquiggleGame.sol
  line: 226
  has: require(resolvedAddr == scoreValidatorAddr, "Resolved address not the same as the validator address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  file: SquiggleGame.sol
  line: 88
  has: function setScoreValidatorAddress
  says: setScoreValidatorAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  fn: scoreValidatorAddr()(address)
  is: '0x4faaee1b7f2d85599f65e37ab042174612f8f759'
  says: The signer it keeps in storage is 0x4faaee1b7f2d85599f65e37ab042174612f8f759 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4faaee1b7f2d85599f65e37ab042174612f8f759'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  file: 'SquiggleGame.sol'
  line: 220
  has: 'require(scoreLockingOpen, "Score locking is not open yet");'
  says: 'lockScore, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  fn: 'scoreLockingOpen()(bool)'
  is: false
  says: 'At the block scoreLockingOpen() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  file: 'SquiggleGame.sol'
  lines:
  - 207
  - 208
  has: 'function flipScoreLocking() external onlyOwner {'
  says: 'The owner can open it with flipScoreLocking'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6'
  fn: 'owner()(address)'
  is: '0xfa96217c8910a260f377ed9b0dd7044692e0b7f8'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: lockScore (SquiggleGame.sol:225-226) accepts only ECDSA from stored scoreValidatorAddr (0x4faa\u2026f759, no code), no 1271 selector; onlyOwner setScoreValidatorAddress rotates it, owner is a live EOA."
  claims: "52fb56b7d5d4b8de39b2f05b5919cd6c80d9fca79175673a1c8a80f87e3d1692"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: lockScore, the signed entry, reverts unless this guard holds; At the block scoreLockingOpen() is false, so the guard fails; The owner can open it with flipScoreLocking; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "8a71ecc62022cf6b41778df8319e8026c36c39377cbfdeb1fb09fd0194800a04"
related: []
---

## What happens

SquiggleGame checks the signer's ECDSA signature for signed score locks, but score locking is closed. The owner can open it; then a signer that takes real code breaks signed score locks. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [lockScore](https://etherscan.io/address/0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setScoreValidatorAddress and flipScoreLocking](https://etherscan.io/address/0xefa0e55d1a23f962995e9abca42dc0ecb6bae1a6#code) change the signer and open score locking, which is closed; only the owner can call them.
- The signer at the block is [0x4faa…f759](https://etherscan.io/address/0x4faaee1b7f2d85599f65e37ab042174612f8f759), an account without code.

## Reviewer notes

### Mechanism

lockScore (SquiggleGame.sol, line 218) recovers a signer on line 225 and tests it on line 226 against the signer it keeps in storage (scoreValidatorAddr() returns 0x4faaee1b7f2d85599f65e37ab042174612f8f759). Neither isValidSignature selector is in the code, so that account is never asked. setScoreValidatorAddress (SquiggleGame.sol, line 88) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: scoreLockingOpen() is false, so lockScore, the signed entry, reverts at line 220. The owner, an account without code that has sent transactions, can open it with flipScoreLocking (line 207); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
