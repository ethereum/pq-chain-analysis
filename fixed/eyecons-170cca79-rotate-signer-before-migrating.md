---
id: eyecons-170cca79-rotate-signer-before-migrating
format: 2
title: 'Eyecons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is left to mint at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  name: Eyecons
  code: verified
  code_url: https://etherscan.io/address/0x170cca7976ef9b0848d862fe2daae5d183ac6420#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1302818823b63b8c8313a1d1444b07110cccf99b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  file: contracts/Eyecons.sol
  line: 175
  has: if (hash.toEthSignedMessageHash().recover(signature_) != authorizer) {
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  file: contracts/Eyecons.sol
  line: 100
  has: function updateAuthorizer
  says: updateAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  fn: authorizer()(address)
  is: '0x2ad2084e2582d054cca4c4a1fac8b1abf60efc58'
  says: The signer it keeps in storage is 0x2ad2084e2582d054cca4c4a1fac8b1abf60efc58 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2ad2084e2582d054cca4c4a1fac8b1abf60efc58'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: amount-condition
  source: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  file: Eyecons.sol
  line: 167
  has: if (amount_ > availableAmountToMint || amount_ == 0) {
  says: mint reverts for an amount above what is open to mint, and for zero
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: amount-zero
  call: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  fn: availableAmountToMint()(uint256)
  is: 0
  says: Nothing is open to mint at the block
  for:
  - what
  - evidence-3
  - notes
- id: amount-setter
  source: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  file: Eyecons.sol
  line: 126
  has: function increaseAvailableAmountToMint(uint256 amount_) external onlyOwner {
  says: The owner can open an amount to mint
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  fn: owner()(address)
  is: '0x1302818823b63b8c8313a1d1444b07110cccf99b'
  says: The owner is a contract
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-threshold
  call: '0x1302818823b63b8c8313a1d1444b07110cccf99b'
  fn: getThreshold()(uint256)
  is: 2
  says: The owner contract answers a threshold of 2
  for:
  - notes
- id: supply
  call: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  fn: totalSupply()(uint256)
  is: 0
  says: Nothing has been minted, so supply is left to open
  for:
  - notes
- id: shut-condition
  source: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  file: 'Eyecons.sol'
  line: 167
  has: 'if (amount_ > availableAmountToMint || amount_ == 0) {'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  fn: 'availableAmountToMint()(uint256)'
  is: 0
  says: 'availableAmountToMint at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  file: 'Eyecons.sol'
  lines: [126, 135]
  has: 'function increaseAvailableAmountToMint(uint256 amount_) external onlyOwner {'
  says: 'the owner can raise the amount available with increaseAvailableAmountToMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x170cca7976ef9b0848d862fe2daae5d183ac6420'
  fn: 'owner()(address)'
  is: '0x1302818823b63b8c8313a1d1444b07110cccf99b'
  says: 'the owner is a Safe with a threshold of 2'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0x1302818823b63b8c8313a1d1444b07110cccf99b'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the owner is a Safe with a threshold of 2'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (Eyecons.sol:175) accepts only an ECDSA signature by the stored authorizer, with no ERC-1271 path; owner-only updateAuthorizer (:100) can replace it; the signer 0x2ad2\u2026fc58 has no code."
  claims: "66f605d154a8628f06a2bfe3ba86ab69aa2e19c29b4d7f87bd1c3615052972ad"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint reverts above availableAmountToMint (Eyecons.sol:167), which is 0; the owner, a Safe, can raise it with increaseAvailableAmountToMint (line 126)."
  claims: "b4a4c8a2735f5ec83476d7ccffe5a940fa3a94af90cc3f9b1d5bdfadd1f5e3af"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (availableAmountToMint() read; Eyecons.sol:167); the owner can reopen it with increaseAvailableAmountToMint (line 126); recovery against the signer, no 1271 selector."
  claims: "76b9de43a800268dd58b9b4dca5a8c9d2940765e7b9989c3b8806c72887f3934"
related: []
---

## What happens

Eyecons's mint checks the stored signer's ECDSA signature, and at the block mint is shut: nothing is left to mint. The owner can raise the amount available; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x170cca7976ef9b0848d862fe2daae5d183ac6420#code) reverts above the amount open to mint, then recovers the signature with ECDSA against the stored signer.
- At the block nothing is left to mint; the owner can raise the amount available with [increaseAvailableAmountToMint](https://etherscan.io/address/0x170cca7976ef9b0848d862fe2daae5d183ac6420#code).
- The amount open to mint is zero; the owner is [0x1302…f99b](https://etherscan.io/address/0x1302818823b63b8c8313a1d1444b07110cccf99b), a contract.

## Reviewer notes

### Mechanism

mint (contracts/Eyecons.sol, line 158) recovers a signer on line 175 and tests it on line 175 against the signer it keeps in storage (authorizer() returns 0x2ad2084e2582d054cca4c4a1fac8b1abf60efc58). Neither isValidSignature selector is in the code, so that account is never asked. updateAuthorizer (contracts/Eyecons.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: availableAmountToMint() is 0, so mint reverts on line 167 for any amount. The owner, a contract with a threshold of 2 (getThreshold), can open an amount with increaseAvailableAmountToMint (line 126); totalSupply() is 0, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: availableAmountToMint() is 0, so mint reverts at line 167 for any amount. The owner, a Safe with a threshold of 2, can raise it with increaseAvailableAmountToMint (line 126); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that nothing is open to mint and the owner's way to open it; migration notice and rating stand.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
