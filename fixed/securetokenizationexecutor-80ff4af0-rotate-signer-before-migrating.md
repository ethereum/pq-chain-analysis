---
id: securetokenizationexecutor-80ff4af0-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No fund is registered, so release is off. If the owner registers one, a signer with real code breaks release.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  name: SecureTokenizationExecutor
  code: verified
  code_url: https://etherscan.io/address/0x80ff4af0eefa351e53b8e736a5986d34df549238#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb81087f5a42d3f1246dcc374bae98f7c0fc04167'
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
  source: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  file: SecureTokenizationExecutor.sol
  line: 138
  has: require(messageHash.toEthSignedMessageHash().recover(sig) == signer, "Invalid signature");
  says: release recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  file: SecureTokenizationExecutor.sol
  line: 200
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  fn: signer()(address)
  is: '0xb81087f5a42d3f1246dcc374bae98f7c0fc04167'
  says: The signer it keeps in storage is 0xb81087f5a42d3f1246dcc374bae98f7c0fc04167 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb81087f5a42d3f1246dcc374bae98f7c0fc04167'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  file: SecureTokenizationExecutor.sol
  line: 77
  has: 'require(funds[h].isRegistered, "Fund not found");'
  says: 'release, the signed entry, carries the exists modifier and reverts unless the fund is registered'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  fn: 'registered()(uint256)'
  is: 0
  says: 'At the block no fund has been registered, so the guard fails for every fund'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  file: SecureTokenizationExecutor.sol
  lines:
  - 92
  - 98
  has: 'function register( bytes32 h, uint256 eur, uint256 usd, address[] calldata addrs, uint256[] calldata pcts ) external onlyOwner mainnet whenNotPaused {'
  says: 'Only the owner can register a fund with register'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-counter
  source: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  file: SecureTokenizationExecutor.sol
  line: 119
  has: 'registered++;'
  says: 'register counts every fund it registers'
  for:
  - notes
- id: owner
  call: '0x80ff4af0eefa351e53b8e736a5986d34df549238'
  fn: 'owner()(address)'
  is: '0xb81087f5a42d3f1246dcc374bae98f7c0fc04167'
  says: 'The owner, the same account as the signer, can reopen it'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-nonce
  nonce: '0xb81087f5a42d3f1246dcc374bae98f7c0fc04167'
  min: 1
  says: 'The owner has sent transactions'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: release (line 138) accepts only an ECDSA signature from the stored signer, with no 1271 path; owner-only setSigner (line 200) replaces it; the signer 0xb810\u20264167 has no code at the block."
  claims: "bfb3f96fe928bf44d1d9c7d456e74c9f057a1b424dbd751fc3f692218007390d"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release carries exists(h) (line 77) before ECDSA vs signer (138); registered() is 0 and only register (onlyOwner, line 92) sets isRegistered and increments it; owner=signer is a live EOA"
  claims: "aeed9a3fb31fb3b6c199eeae3fd0c10bd121904ec11e8114e5b06a887535bc5e"
related: []
---

## What happens

This contract checks the signer's ECDSA signature in release, but no fund is registered, so release is off. The owner can register a fund; then a signer that takes real code breaks release. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [release](https://etherscan.io/address/0x80ff4af0eefa351e53b8e736a5986d34df549238#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and register](https://etherscan.io/address/0x80ff4af0eefa351e53b8e736a5986d34df549238#code) change the signer and register a fund, without which release is off; only the owner can call them.
- The signer at the block is [0xb810…4167](https://etherscan.io/address/0xb81087f5a42d3f1246dcc374bae98f7c0fc04167), an account without code.

## Reviewer notes

### Mechanism

release (SecureTokenizationExecutor.sol, line 125) recovers a signer on line 138 and tests it on line 138 against the signer it keeps in storage (signer() returns 0xb81087f5a42d3f1246dcc374bae98f7c0fc04167). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (SecureTokenizationExecutor.sol, line 200) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: registered() is 0, so no fund exists and release, the signed entry, reverts in its exists modifier (line 77) for every fund. register (line 92), which counts each fund it registers (line 119), is onlyOwner; the owner, the signer's own account, has no code and has sent transactions, so it can register a fund and the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
