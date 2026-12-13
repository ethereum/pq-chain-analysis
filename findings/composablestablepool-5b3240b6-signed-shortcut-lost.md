---
id: composablestablepool-5b3240b6-signed-shortcut-lost
format: 2
title: Balancer DOLA pool token holders with real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  name: ComposableStablePool
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64#code
  copies: 13
  family: 6ce727ef60cfff7b70bc8d4f0fcf4084
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit requires a valid signature of the owner before it sets the allowance
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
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
  source: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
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
- id: no1271
  bytecode: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271s
  bytecode: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
- id: virtual
  source: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  file: contracts/ComposableStablePool.sol
  line: 49
  has: how much BPT is actually owned outside the Vault
  says: the pool's actual supply counts the pool tokens owned outside the Vault, by those who joined
  for:
  - what
  - whose
- id: actual
  call: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  fn: getActualSupply()(uint256)
  is: 22397884799994558571
  says: about 22.4 pool tokens are outstanding at the block
  for:
  - evidence-2
  - what
  - whose
- id: recovery
  call: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  fn: inRecoveryMode()(bool)
  is: true
  says: the pool is in recovery mode
  for:
  - evidence-2
  - what
- id: notpaused
  call: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1670268003
  - 1672860003
  says: the pool is not paused
  for:
  - what
- id: team
  source: '0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64'
  file: '@balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol'
  line: 23
  has: '@author Balancer Labs'
  says: the verified pool token code is Balancer Labs' own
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
- who: r-5b3240b6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Balancer ComposableStablePool token (DOLA pool): permit accepts only ecrecover equal to the owner,
    no ERC-1271; approve works by direct call. PQ-19, INFORMATIONAL. In recovery mode, not paused, about 22.4 BPT
    outstanding at the block. Project balancer from BalancerPoolToken.sol line 23 (@author Balancer Labs). Kept;
    the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to equal the owner (EOASignaturesValidator.sol:88-91) with no ERC-1271, approve stays open (ERC20.sol:148-151); supply, recovery and pause states read"
  claims: "d272a2834c682340c9b91a78df19fa1e22c35179f4e8905b9c20a628739f99a5"
related: []
---

## What happens

This Balancer pool's token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; approve and EIP-7702 delegations keep working. The pool is in recovery mode, is not paused, and holders still own pool tokens.

## Evidence

- [permit](https://etherscan.io/address/0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64#code) accepts only a signature whose ecrecover result equals the owner; approve sets the caller's allowance.
- The [token](https://etherscan.io/address/0x5b3240b6be3e7487d61cd1afdfc7fe4fa1d81e64#readContract) reports an actual supply above zero and recovery mode on.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) builds the EIP-2612 struct hash and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 46-67), which requires _isValidSignature: ecrecover over the EIP-712 digest must return the owner (lines 88-91); there is no ERC-1271 branch. On success it sets the allowance with _approve. approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature, so the act stays open by a direct call; transferFrom also lets a holder move its own tokens without allowance, and the Vault has infinite allowance (BalancerPoolToken.sol, lines 58-85). At block 26,438,999 getActualSupply is about 22.4 BPT (virtual supply plus unpaid fees, BPT outside the Vault), recovery mode is on and the pool is not paused. permit checks neither pause nor recovery mode.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _isValidSignature has none (EOASignaturesValidator.sol, lines 69-92), and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: the source calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: getVault returns the Balancer Vault and getPoolId encodes this address, so the address is a registered pool of its own with tokens outstanding.
- Ruled out: a rechecked signature: permit is checked in the same call that sets the allowance, so no other party holds a signature checked later.
- Ruled out: the 12 other addresses that run the same code are separate rows; this card reads this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
