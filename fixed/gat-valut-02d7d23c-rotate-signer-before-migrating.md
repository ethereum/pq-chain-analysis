---
id: gat-valut-02d7d23c-rotate-signer-before-migrating
format: 2
title: 'GAT_Valut: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  name: GAT_Valut
  code: verified
  code_url: https://etherscan.io/address/0x02d7d23ca050b0aec73310df298a179ace9d0c7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2171f1da3083e848babeb7f478b871d0384c00aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with _setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  file: contracts/gat_valut.sol
  line: 74
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  file: contracts/gat_valut.sol
  line: 65
  has: function _setSigner
  says: _setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  file: 'gat_valut.sol'
  line: 106
  has: 'require(!paused, "Paused");'
  says: 'withdraw reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: withdraw is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  file: 'gat_valut.sol'
  lines: [49, 50]
  has: 'function setPaused(bool _state) external onlyOwner { paused = _state;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x02d7d23ca050b0aec73310df298a179ace9d0c7b'
  fn: 'owner()(address)'
  is: '0x2171f1da3083e848babeb7f478b871d0384c00aa'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (gat_valut.sol:74) compares the ECDSA-recovered address with the stored _signer, there is no 1271 selector, and onlyOwner _setSigner (line 65) is held by a live owner (no code)"
  claims: "3f5a1ea0f707aaa5777907cee126123783c69687bf8e43ae2851dc9374b6bdb1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is shut at the block (paused() read; gat_valut.sol:106); the owner can reopen it with setPaused (line 49); recovery against the signer, no 1271 selector."
  claims: "a38f521c804fbf5df7ed3cb01e658c6735ee1a5bdd9c77e1b5806a85ddc79de7"
related: []
---

## What happens

GAT_Valut's withdraw checks the stored signer's ECDSA signature, and at the block withdraw is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks withdraw. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x02d7d23ca050b0aec73310df298a179ace9d0c7b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [_setSigner](https://etherscan.io/address/0x02d7d23ca050b0aec73310df298a179ace9d0c7b#code) changes the signer; only the owner can call it.
- At the block the contract is paused; the owner can unpause it with [setPaused](https://etherscan.io/address/0x02d7d23ca050b0aec73310df298a179ace9d0c7b#code).

## Reviewer notes

### Mechanism

_verify (contracts/gat_valut.sol, line 69) recovers a signer on line 74 and tests it on line 74 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/gat_valut.sol, line 65) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so withdraw reverts (line 106). The owner, an account without code that has sent transactions, can unpause it with setPaused (line 49); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
