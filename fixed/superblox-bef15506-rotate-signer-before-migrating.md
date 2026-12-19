---
id: superblox-bef15506-rotate-signer-before-migrating
format: 2
title: 'superBLOX: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  name: superBLOX
  code: verified
  code_url: https://etherscan.io/address/0xbef155068aa489e60439d14f6ed8b82ed4e50685#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3446f2e321a0cf2956ea42bf2293bae203106556'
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
  source: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  file: contracts/superBLOX.sol
  line: 150
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: checkVipSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  file: contracts/superBLOX.sol
  line: 153
  has: require(owner()==signer, 'Invalid signature');
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  fn: owner()(address)
  is: '0x3446f2e321a0cf2956ea42bf2293bae203106556'
  says: Its owner is 0x3446f2e321a0cf2956ea42bf2293bae203106556 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3446f2e321a0cf2956ea42bf2293bae203106556'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  file: 'superBLOX.sol'
  lines: [76, 82]
  has: 'whenNotPaused'
  says: 'vipMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: vipMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  file: 'superBLOX.sol'
  lines: [52, 53]
  has: 'function unpause() public onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbef155068aa489e60439d14f6ed8b82ed4e50685'
  fn: 'owner()(address)'
  is: '0x3446f2e321a0cf2956ea42bf2293bae203106556'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkVipSig recovers via ECDSA (line 150) and requires owner()==signer (line 153); no 1271 selector; transferOwnership exists; owner 0x3446\u20266556 has no code."
  claims: "ba373580b5df253590fcbcda31b2aaf13a84a5b7afa9966fef5f0f4cecf5b66b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vipMint is shut at the block (paused() read; superBLOX.sol:76); the owner can reopen it with unpause (line 52); recovery against the signer, no 1271 selector."
  claims: "31b4abba97a4111b91a16d7534bd74e533fc77cbf66a9ac87600ba5ddd962362"
related: []
---

## What happens

superBLOX's vipMint checks its owner's ECDSA signature, and at the block vipMint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks vipMint. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [checkVipSig](https://etherscan.io/address/0xbef155068aa489e60439d14f6ed8b82ed4e50685#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and unpause](https://etherscan.io/address/0xbef155068aa489e60439d14f6ed8b82ed4e50685#code) change the signer and reopen vipMint, which is shut at the block.
- The signer at the block is [0x3446…6556](https://etherscan.io/address/0x3446f2e321a0cf2956ea42bf2293bae203106556), an account without code.

## Reviewer notes

### Mechanism

checkVipSig (contracts/superBLOX.sol, line 143) recovers a signer on line 150 and tests it on line 153 against its owner (owner() returns 0x3446f2e321a0cf2956ea42bf2293bae203106556). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so vipMint reverts (line 82). The owner, an account without code that has sent transactions, can unpause it with unpause (line 52); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
