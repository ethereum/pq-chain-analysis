---
id: zombielore-1cd06f4d-rotate-signer-before-migrating
format: 2
title: 'ZombieLore: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  name: ZombieLore
  code: verified
  code_url: https://etherscan.io/address/0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98c5d9a61e042d4a7dfcb49fef196aea99294f89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  file: contracts/ZombieLore.sol
  line: 112
  has: require(ECDSA.recover(message, sig) == signVerifier, "verification failure");
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  file: contracts/ZombieLore.sol
  line: 158
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  fn: signVerifier()(address)
  is: '0x84f16a350a4d1f618db6a78818fbd10b1a67cb74'
  says: The signer it keeps in storage is 0x84f16a350a4d1f618db6a78818fbd10b1a67cb74 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x84f16a350a4d1f618db6a78818fbd10b1a67cb74'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  file: ZombieLore.sol
  line: 121
  has: ) external isZombieOwner(zombieId) whenNotPaused nonReentrant {
  says: setMetadataKey runs only while the contract is not paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  call: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  fn: paused()(bool)
  is: true
  says: The contract is paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: unpause
  source: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  file: ZombieLore.sol
  line: 169
  has: function unpause() external onlyOwner { _unpause(); }
  says: The owner can unpause the contract
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  fn: owner()(address)
  is: '0x98c5d9a61e042d4a7dfcb49fef196aea99294f89'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  file: 'ZombieLore.sol'
  lines: [116, 121]
  has: 'whenNotPaused'
  says: 'setMetadataKey reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: setMetadataKey is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  file: 'ZombieLore.sol'
  line: 169
  has: 'function unpause() external onlyOwner { _unpause(); }'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5'
  fn: 'owner()(address)'
  is: '0x98c5d9a61e042d4a7dfcb49fef196aea99294f89'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (ZombieLore.sol:112) checks ECDSA.recover against the stored signVerifier (0x84f1\u2026cb74, no code), no ERC-1271 path; owner-only setSignVerifier (line 158) replaces it"
  claims: "b4ea01492450b99834675258a6a31bef35cebb024ad0761f6d0045e44da193be"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setMetadataKey carries whenNotPaused (ZombieLore.sol:121) and paused() is true; the owner can unpause (line 169)."
  claims: "df42d0e249b28d3e5b26b9a0a6fc7393a8598084accbee412def8ceb37d3fb5b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setMetadataKey is shut at the block (paused() read; ZombieLore.sol:116); the owner can reopen it with unpause (line 169); recovery against the signer, no 1271 selector."
  claims: "c49cd7be1d55d445cdcb2df12f51f493ac4842a022793ad9ad2a1ad2e84ce054"
related: []
---

## What happens

ZombieLore's setMetadataKey checks the stored signer's ECDSA signature, and at the block setMetadataKey is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks setMetadataKey. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [setMetadataKey](https://etherscan.io/address/0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5#code) runs only while the contract is not paused, then checks the signature in verifySignature by ECDSA recovery against the stored signer.
- At the block the contract is paused; the owner can unpause it with [unpause](https://etherscan.io/address/0x1cd06f4d9942ae7aec390ae2f4c4669642947cc5#code).
- The contract is paused; the owner is [0x98c5…4f89](https://etherscan.io/address/0x98c5d9a61e042d4a7dfcb49fef196aea99294f89), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/ZombieLore.sol, line 105) recovers a signer on line 112 and tests it on line 112 against the signer it keeps in storage (signVerifier() returns 0x84f16a350a4d1f618db6a78818fbd10b1a67cb74). Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (contracts/ZombieLore.sol, line 158) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and setMetadataKey carries whenNotPaused (line 121). The owner, an account without code that has sent transactions, can unpause with unpause (line 169); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: paused() is true at the block, so setMetadataKey reverts (line 121). The owner, an account without code that has sent transactions, can unpause it with unpause (line 169); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused contract and the owner's way to unpause it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
