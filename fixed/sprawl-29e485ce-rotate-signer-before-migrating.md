---
id: sprawl-29e485ce-rotate-signer-before-migrating
format: 2
title: 'Sprawl: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused. If the owner unpauses it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  name: Sprawl
  code: verified
  code_url: https://etherscan.io/address/0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb81bf68014f14c3ba15778bcd739579f55607cf2'
value:
  usd: 81
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOperator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  line: 1133
  has: address recovered = ecrecover(digest, s.v, s.r, s.s);
  says: _verifyOperator recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  line: 1134
  has: if (recovered == address(0) || recovered != operator) revert BadOperatorSig();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  line: 972
  has: function setOperator
  says: setOperator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  fn: operator()(address)
  is: '0x3d366160865bf8ae665cf89c98098c644310229f'
  says: The signer it keeps in storage is 0x3d366160865bf8ae665cf89c98098c644310229f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3d366160865bf8ae665cf89c98098c644310229f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: link-condition
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  line: 499
  has: 'if (paused) revert Paused();'
  says: collectLink reverts while paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: entity-condition
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  line: 580
  has: 'if (paused) revert Paused();'
  says: collectEntity reverts while paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: arc-condition
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  line: 660
  has: 'if (paused) revert Paused();'
  says: collectArc reverts while paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused-on
  call: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pause-setter
  source: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  file: src/Sprawl.sol
  lines:
  - 979
  - 980
  has: 'function setPaused(bool p) external onlyOwner { paused = p;'
  says: The owner can unpause
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2'
  fn: owner()(address)
  is: '0xb81bf68014f14c3ba15778bcd739579f55607cf2'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xb81bf68014f14c3ba15778bcd739579f55607cf2'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xb81bf68014f14c3ba15778bcd739579f55607cf2'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collect functions revert while paused (on) then operator ecrecover (Sprawl.sol:1133-1134); owner codeless can setPaused and setOperator"
  claims: "572a604740083f7855a0b1c4e5b1aac316511d99b9a2967f2c5e511421e3dbc4"
related: []
---

## What happens

Sprawl's signed collectLink, collectEntity and collectArc are dormant: the contract is paused. The owner can reopen them; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setOperator can replace the signer first.

## Evidence

- [collectLink, collectEntity and collectArc](https://etherscan.io/address/0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2#code) need the contract unpaused before their ECDSA signature against the stored signer is accepted.
- [setPaused](https://etherscan.io/address/0x29e485ce51a4df0b9f4e468855c1c9b4145bdee2#code) reopens the path; only the owner can call it. setOperator replaces the signer.
- The contract is paused; the owner is [0xb81b…7cf2](https://etherscan.io/address/0xb81bf68014f14c3ba15778bcd739579f55607cf2), an account without code.

## Reviewer notes

### Mechanism

_verifyOperator (src/Sprawl.sol, line 1130) recovers a signer on line 1133 and tests it on line 1134 against the signer it keeps in storage (operator() returns 0x3d366160865bf8ae665cf89c98098c644310229f). Neither isValidSignature selector is in the code, so that account is never asked. setOperator (src/Sprawl.sol, line 972) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused is on and collectLink, collectEntity and collectArc (lines 499, 580, 660) revert on it before the operator signature is checked. The owner, an account without code that has sent transactions, can reopen it with setPaused (line 979); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause that is on and the owner's setPaused that reopens it; migration notice and rating stand.
