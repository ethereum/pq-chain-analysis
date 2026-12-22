---
id: liquiditypoolstablecoin-2781650e-rotate-signer-before-migrating
format: 2
title: 'LiquidityPoolStablecoin: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: The pool is paused. If a pauser unpauses it, a signer with real code breaks signed borrows.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  name: LiquidityPoolStablecoin
  code: verified
  code_url: https://etherscan.io/address/0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setMPCAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  file: contracts/LiquidityPool.sol
  line: 437
  has: address signer = digest.recover(signature);
  says: _validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  file: contracts/LiquidityPool.sol
  line: 438
  has: require(signer == mpcAddress, InvalidSignature());
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  file: contracts/LiquidityPool.sol
  line: 305
  has: function setMPCAddress
  says: setMPCAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  fn: mpcAddress()(address)
  is: '0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2'
  says: The signer it keeps in storage is 0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  file: 'contracts/LiquidityPool.sol'
  line: 98
  has: 'require(!paused, EnforcedPause());'
  says: 'borrow, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  fn: 'paused()(bool)'
  is: true
  says: 'At the block paused() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  file: 'contracts/LiquidityPool.sol'
  lines:
  - 326
  - 327
  has: 'function unpause() external override onlyRole(PAUSER_ROLE) whenPaused() {'
  says: 'A PAUSER_ROLE holder can unpause it with unpause'
  for:
  - what
  - evidence-2
  - notes
- id: pauser
  call: '0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x5041555345525f524f4c45000000000000000000000000000000000000000000'
  - '0x83b8d2eada788943c3e80892f37f9c102271c1d6'
  is: true
  says: '0x83b8…c1d6 holds PAUSER_ROLE, which unpause needs'
  for:
  - what
  - evidence-2
  - notes
- id: pauser-code
  code: '0x83b8d2eada788943c3e80892f37f9c102271c1d6'
  is: 'contract'
  says: 'The pauser is a contract'
  for:
  - what
  - evidence-2
  - notes
- id: pauser-safe
  bytecode: '0x83b8d2eada788943c3e80892f37f9c102271c1d6'
  has: 'a619486e'
  says: 'The pauser''s code is a Safe proxy: it answers masterCopy()'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The four signed borrow entries need whenNotPaused (line 98), and paused() is true at the block; unpause (line 326) needs PAUSER_ROLE, which a Safe proxy holds (hasRole true, code with masterCopy), so the path can reopen. Every claim is backed by a check that passed on the node."
  claims: "d4b5b59a47b25dd99cf82552577033bca8fc0130093b5b8d9757badff199ad34"
related: []
---

## What happens

LiquidityPoolStablecoin checks the MPC signer's ECDSA signature for borrows, but the pool is paused. A Safe multisig with the pauser role can unpause it; then a signer that takes real code breaks borrows. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSig](https://etherscan.io/address/0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMPCAddress and unpause](https://etherscan.io/address/0x2781650e1d76b56b3bcd9836e4d16e04c86d3d07#code) change the signer and unpause the pool, which is paused; only role holders can call them.
- The signer at the block is [0x3f68…99c2](https://etherscan.io/address/0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2), an account without code.

## Reviewer notes

### Mechanism

_validateSig (contracts/LiquidityPool.sol, line 436) recovers a signer on line 437 and tests it on line 438 against the signer it keeps in storage (mpcAddress() returns 0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2). Neither isValidSignature selector is in the code, so that account is never asked. setMPCAddress (contracts/LiquidityPool.sol, line 305) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so borrow and the three other signed borrow entries revert in whenNotPaused at line 98. A Safe multisig that holds PAUSER_ROLE can unpause the pool with unpause (line 326); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and a pauser's way to reopen it; migration notice and rating stand.
