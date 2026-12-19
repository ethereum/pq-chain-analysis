---
id: tokensale-af873457-rotate-signer-before-migrating
format: 2
title: 'TokenSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  name: TokenSale
  code: verified
  code_url: https://etherscan.io/address/0xaf8734576ac37f45ae2dcce82582456968cd11a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x04a11d3453ef2e7174a95a07fcae749a182a3f07'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowanceSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  file: contracts/TokenSale.sol
  line: 67
  has: address signer = ECDSA.recover(messageHash, allowanceSignature);
  says: invest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  file: contracts/TokenSale.sol
  line: 68
  has: require(signer == allowanceSigner, InvalidAllowanceSignature());
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  file: contracts/TokenSale.sol
  line: 112
  has: function setAllowanceSigner
  says: setAllowanceSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  fn: allowanceSigner()(address)
  is: '0x28f5500291deb91b3f690ea10dde48ead3d15c8a'
  says: The signer it keeps in storage is 0x28f5500291deb91b3f690ea10dde48ead3d15c8a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x28f5500291deb91b3f690ea10dde48ead3d15c8a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  file: 'TokenSale.sol'
  line: 63
  has: 'require(block.timestamp <= endTimestamp, SaleHasEnded());'
  says: 'invest reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  fn: 'endTimestamp()(uint48)'
  is: 1735578000
  says: 'endTimestamp at the block: invest is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  file: 'TokenSale.sol'
  lines: [117, 120]
  has: 'function setStartAndEndTimestamp(uint48 newStartTimestamp, uint48 newEndTimestamp) external onlyOwner { require(newStartTimestamp < newEndTimestamp, StartTimestampMustBeBeforeEndTimestamp()); startTimestamp = newStartTimestamp;'
  says: 'the owner can set new times with setStartAndEndTimestamp'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xaf8734576ac37f45ae2dcce82582456968cd11a2'
  fn: 'owner()(address)'
  is: '0x04a11d3453ef2e7174a95a07fcae749a182a3f07'
  says: 'the owner is a Safe with a threshold of 2'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0x04a11d3453ef2e7174a95a07fcae749a182a3f07'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: invest checks ECDSA.recover against the stored allowanceSigner (TokenSale.sol:67-68), with no 1271 path; owner-only setAllowanceSigner (line 112) rotates it; signer has no code"
  claims: "d8b1ef8d2bf144a0b58d838ca3ef65f572b4a3da4159c0f8c0dde8e302771cd9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: invest is shut at the block (endTimestamp() read; TokenSale.sol:63); the owner can reopen it with setStartAndEndTimestamp (line 117); recovery against the signer, no 1271 selector."
  claims: "17b38bf81d6d0cf3fcc94b736b01c97e31a6c164ef079bd8e138ffef66c1a8a4"
related: []
---

## What happens

TokenSale's invest checks the stored signer's ECDSA signature, and at the block invest is shut: the sale ended in December 2024. The owner can set new times; then a signer that takes real code breaks invest. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [invest](https://etherscan.io/address/0xaf8734576ac37f45ae2dcce82582456968cd11a2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowanceSigner and setStartAndEndTimestamp](https://etherscan.io/address/0xaf8734576ac37f45ae2dcce82582456968cd11a2#code) change the signer and reopen invest, which is shut at the block.
- The signer at the block is [0x28f5…5c8a](https://etherscan.io/address/0x28f5500291deb91b3f690ea10dde48ead3d15c8a), an account without code.

## Reviewer notes

### Mechanism

invest (contracts/TokenSale.sol, line 60) recovers a signer on line 67 and tests it on line 68 against the signer it keeps in storage (allowanceSigner() returns 0x28f5500291deb91b3f690ea10dde48ead3d15c8a). Neither isValidSignature selector is in the code, so that account is never asked. setAllowanceSigner (contracts/TokenSale.sol, line 112) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: endTimestamp() is 1735578000 (December 2024), so invest reverts at line 63. The owner, a Safe with a threshold of 2, can set new times with setStartAndEndTimestamp (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
