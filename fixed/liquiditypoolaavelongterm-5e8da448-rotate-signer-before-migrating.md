---
id: liquiditypoolaavelongterm-5e8da448-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The pool is paused at the block. If the pauser reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  name: LiquidityPoolAaveLongTerm
  code: verified
  code_url: https://etherscan.io/address/0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422#code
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
  source: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  file: contracts/LiquidityPool.sol
  line: 439
  has: address signer = digest.recover(signature);
  says: _validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  file: contracts/LiquidityPool.sol
  line: 440
  has: require(signer == mpcAddress, InvalidSignature());
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  file: contracts/LiquidityPool.sol
  line: 306
  has: function setMPCAddress
  says: setMPCAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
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
- id: shut-condition
  source: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  file: 'LiquidityPool.sol'
  line: 98
  has: 'require(!paused, EnforcedPause());'
  says: 'borrow reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: borrow is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  file: 'LiquidityPool.sol'
  lines: [327, 328]
  has: 'function unpause() external override onlyRole(PAUSER_ROLE) whenPaused() { paused = false;'
  says: 'the pauser can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-pauser
  call: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x5041555345525f524f4c45000000000000000000000000000000000000000000', '0x83b8d2eada788943c3e80892f37f9c102271c1d6']
  is: true
  says: '0x83b8…c1d6 holds the pauser role'
  for: [what, notes]
- id: shut-pauser-unpause
  call: '0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422'
  data: '0x3f4ba83a'
  from: '0x83b8d2eada788943c3e80892f37f9c102271c1d6'
  is: '0x'
  says: 'unpause succeeds from the pauser'
  for: [what, notes]
- id: shut-pauser-threshold
  call: '0x83b8d2eada788943c3e80892f37f9c102271c1d6'
  fn: 'getThreshold()(uint256)'
  is: 3
  says: 'the pauser is a Safe with a threshold of 3'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrow is shut at the block (paused() read; LiquidityPool.sol:98); the pauser can reopen it with unpause (line 327); recovery against the signer, no 1271 selector."
  claims: "d6cb168b067ffa6bab60e0a7f7c6ebbfed24b12f4ed35d5ba180b2584b7e780d"
related: []
---

## What happens

LiquidityPoolAaveLongTerm's borrow checks the stored signer's ECDSA signature, and at the block borrow is shut: the pool is paused. The pauser can unpause it; then a signer that takes real code breaks borrow. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSig](https://etherscan.io/address/0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMPCAddress and unpause](https://etherscan.io/address/0x5e8da448f3f7290ca355bbf7ef9f323ab8fde422#code) change the signer and reopen borrow, which is shut at the block.
- The signer at the block is [0x3f68…99c2](https://etherscan.io/address/0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2), an account without code.

## Reviewer notes

### Mechanism

_validateSig (contracts/LiquidityPool.sol, line 438) recovers a signer on line 439 and tests it on line 440 against the signer it keeps in storage (mpcAddress() returns 0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2). Neither isValidSignature selector is in the code, so that account is never asked. setMPCAddress (contracts/LiquidityPool.sol, line 306) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so borrow and the other signed calls revert in whenNotPaused (line 98). The pauser, a Safe with a threshold of 3 (0x83b8…c1d6), can unpause it with unpause (line 327): an eth_call from it succeeds; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
