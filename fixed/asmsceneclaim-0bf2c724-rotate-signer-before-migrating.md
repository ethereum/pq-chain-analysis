---
id: asmsceneclaim-0bf2c724-rotate-signer-before-migrating
format: 2
title: 'ASMSceneClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are closed. If the owner reopens them, a signer with real code breaks private claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  name: ASMSceneClaim
  code: verified
  code_url: https://etherscan.io/address/0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3808b9029f0292c169073787d341096704a7ff4b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  file: contracts/Contract.sol
  line: 91
  has: return (_recover(hash, token) == signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  file: contracts/Contract.sol
  line: 62
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  fn: signer()(address)
  is: '0xbe61ea017b139289e7e2f8bd3561e45ed74dab7b'
  says: The signer it keeps in storage is 0xbe61ea017b139289e7e2f8bd3561e45ed74dab7b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbe61ea017b139289e7e2f8bd3561e45ed74dab7b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  file: 'contracts/Contract.sol'
  line: 110
  has: 'require(state == State.PrivateClaim, "claim is not active");'
  says: privateClaim, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  fn: 'state()(uint8)'
  is: 0
  says: At the block state() is 0, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  file: 'contracts/Contract.sol'
  lines:
  - 57
  - 58
  has: 'function setClaimToPrivate() public onlyOwner {'
  says: The owner can reopen them with setClaimToPrivate
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9'
  fn: 'owner()(address)'
  is: '0x3808b9029f0292c169073787d341096704a7ff4b'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (Contract.sol:91) only compares the ECDSA-recovered address with the stored signer, and owner-only setSigner (line 62) replaces it. The signer 0xbe61\u2026ab7b has no code; no 1271 selector exists."
  claims: "014cf55b3c2725d1631332f8b3805650b1545fb5569e577f78ad138e4e08a279"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(state == State.PrivateClaim, \"claim is not active\");') that fails at the block ( fn: 'state()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setClaimToPrivate() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "e54c29f875f4b49a65df7eaf10ec437e571255b65dcdf4492ac7d2457283eb61"
related: []
---

## What happens

ASMSceneClaim checks the signer's ECDSA signature for private claims, but claims are closed. The owner can reopen them; then a signer that takes real code breaks private claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setClaimToPrivate](https://etherscan.io/address/0x0bf2c724b3cdf1eeb9e0ebce2f4bcfdeded4bcd9#code) change the signer and reopen private claims, which are closed; only the owner can call them.
- The signer at the block is [0xbe61…ab7b](https://etherscan.io/address/0xbe61ea017b139289e7e2f8bd3561e45ed74dab7b), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/Contract.sol, line 86) recovers a signer on line 91 and tests it on line 91 against the signer it keeps in storage (signer() returns 0xbe61ea017b139289e7e2f8bd3561e45ed74dab7b). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Contract.sol, line 62) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state() is 0, Closed, so privateClaim, the signed entry, reverts at line 110. The owner, an account without code that has sent transactions, can reopen them with setClaimToPrivate (line 57); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
