---
id: weightedpool-b814ca71-signed-shortcut-lost
format: 2
title: Balancer pool token holders with real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  name: WeightedPool
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0xb814ca71d95d294826806f092ed87fdf5c076055#code
  copies: 154
  family: 0f75fdf999509f2c2a91b0786c3782a9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit requires a valid signature of the owner before it sets the allowance
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  lines:
  - 88
  - 91
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature counts only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 151
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  file: '@balancer-labs/v2-pool-utils/contracts/BasePool.sol'
  line: 342
  has: _mintPoolTokens(recipient, bptAmountOut - _getMinimumBpt());
  says: pool tokens are minted to the users who join
  for:
  - whose
- id: init
  source: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  file: '@balancer-labs/v2-pool-utils/contracts/BasePool.sol'
  lines:
  - 328
  - 341
  has: _mintPoolTokens(address(0), _getMinimumBpt());
  says: initialization mints a minimum to address(0), so a zero supply means the pool was never initialized
  for:
  - what
- id: supply
  call: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - evidence-2
  - what
- id: notpaused
  call: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1701713387
  - 1701713387
  says: the pool is not paused and its pause window ended in 2023, so it can no longer be paused
  for:
  - evidence-2
  - what
- id: team
  source: '0xb814ca71d95d294826806f092ed87fdf5c076055'
  file: contracts/WeightedPoolProtocolFees.sol
  line: 18
  has: '@balancer-labs/v2-interfaces'
  says: the verified source is Balancer Labs' v2 code
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b814ca71, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer V2 WeightedPool (verified): its pool token''s permit accepts only an ECDSA signature
    whose ecrecover result equals the owner (EOASignaturesValidator, no ERC-1271), and approve stays open to a holder
    by a direct call. Re-rated from LOW to INFORMATIONAL PQ-19, a migration notice: tell holders to approve directly
    once their accounts take real code. At the block the pool was never initialized (totalSupply 0), it is not paused
    and can no longer be paused, so joins and permit remain possible; recovery mode does not touch permit. Refuter
    agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover==owner with no ERC-1271 branch (EOASignaturesValidator.sol:69-91), approve stays direct (ERC20.sol:148-151); totalSupply 0, not paused"
  claims: "4c292d1af80c15b01da3e134d246b3c6e9972e4375ccb98cc75b42433127df45"
related: []
---

## What happens

This Balancer pool's token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; approve and EIP-7702 delegations keep working. The pool has issued no tokens yet, and anyone can still join it.

## Evidence

- [permit](https://etherscan.io/address/0xb814ca71d95d294826806f092ed87fdf5c076055#code) accepts only a signature whose ecrecover result equals the owner; approve sets the caller's allowance.
- The [token](https://etherscan.io/address/0xb814ca71d95d294826806f092ed87fdf5c076055#readContract) has a total supply of zero and is not paused.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) builds the EIP-2612 struct hash and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 46-67), which requires _isValidSignature: ecrecover over the EIP-712 digest must return the owner (lines 88-91); there is no ERC-1271 branch. On success it sets the allowance with _approve. approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature, so the act stays open by a direct call. At block 26,438,999 totalSupply is 0: onJoinPool mints the minimum BPT to address(0) on initialization (BasePool.sol, lines 328-342), so the pool was never initialized. getPausedState is not paused and its pause window has ended, so joins are open (_beforeSwapJoinExit only checks the pause). The pool is in recovery mode, which affects exits and protocol fees, not permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 154 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _isValidSignature has none (EOASignaturesValidator.sol, lines 69-92).
- Ruled out: a fixed gas amount: the source calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a path closed for good: the pool is not paused and anyone can initialize it through the Vault, so a future holder can still use permit.
- Ruled out: an unused implementation: getVault returns the Balancer Vault and getPoolId encodes this address, so the address is a registered pool of its own.
- Ruled out: the other 153 addresses that run the same code are separate rows; this card reads this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
