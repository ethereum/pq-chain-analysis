---
id: trendygangv2-b2d0d5db-rotate-signer-before-migrating
format: 2
title: 'TrendyGangV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  name: TrendyGangV2
  code: verified
  code_url: https://etherscan.io/address/0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  file: contracts/TrendyGangV2.sol
  line: 179
  has: require(recoverSigner(hashes, sig) == authSigner, "Invalid sig");
  says: claimBySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  file: contracts/TrendyGangV2.sol
  line: 75
  has: function setAuthSigner
  says: setAuthSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  fn: authSigner()(address)
  is: '0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5'
  says: The signer it keeps in storage is 0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  file: 'TrendyGangV2.sol'
  line: 167
  has: 'require(!paused, "Contract is paused");'
  says: 'claimBySig reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: claimBySig is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  file: 'TrendyGangV2.sol'
  lines: [252, 253]
  has: 'function setPaused(bool _state) public onlyOwner { paused = _state;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc'
  fn: 'owner()(address)'
  is: '0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimBySig (line 179) compares ecrecover with stored authSigner 0x6aa9\u2026e9f5 (no code); no 1271 selector; owner-only setAuthSigner (line 75) replaces it, owner is a live key"
  claims: "d7ff13d0ee4971b4fc31390770f276cc0b15b65bf7c2a240259b64159b282368"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBySig is shut at the block (paused() read; TrendyGangV2.sol:167); the owner can reopen it with setPaused (line 252); recovery against the signer, no 1271 selector."
  claims: "deb0c57469a4d624aec3e51ace37187e5de29311b2d24fc073d8d4867537a1bc"
related: []
---

## What happens

TrendyGangV2's claimBySig checks the stored signer's ECDSA signature, and at the block claimBySig is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks claimBySig. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimBySig](https://etherscan.io/address/0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthSigner and setPaused](https://etherscan.io/address/0xb2d0d5dbbfeb4f7a9075934b2c6553e9296672cc#code) change the signer and reopen claimBySig, which is shut at the block.
- The signer at the block is [0x6aa9…e9f5](https://etherscan.io/address/0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5), an account without code.

## Reviewer notes

### Mechanism

claimBySig (contracts/TrendyGangV2.sol, line 162) recovers a signer on line 179 and tests it on line 179 against the signer it keeps in storage (authSigner() returns 0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5). Neither isValidSignature selector is in the code, so that account is never asked. setAuthSigner (contracts/TrendyGangV2.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so claimBySig reverts (line 167). The owner, an account without code that has sent transactions, can unpause it with setPaused (line 252); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
