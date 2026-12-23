---
id: composablestablepool-373b347b-signed-shortcut-lost
format: 2
title: Balancer test pool token holders with real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  name: ComposableStablePool
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0x373b347bc87998b151a5e9b6bb6ca692b766648a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit requires a valid signature of the owner before it sets the allowance
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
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
  source: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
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
  bytecode: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271s
  bytecode: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
- id: supply
  call: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - evidence-2
  - what
- id: recovery
  call: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  fn: inRecoveryMode()(bool)
  is: true
  says: the pool is in recovery mode
  for:
  - evidence-2
  - what
- id: name
  call: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
  fn: name()(string)
  is: DO NOT USE - Mock Composable Stable Pool
  says: the token names itself a mock pool not for use
  for:
  - evidence-2
  - what
- id: team
  source: '0x373b347bc87998b151a5e9b6bb6ca692b766648a'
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-373b347b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: Balancer ComposableStablePool (mock, zero supply) registered
    in the Vault and joinable, permit via EOASignaturesValidator is ecrecover only with no ERC-1271 path, approve
    is direct; dormant not closed; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (ERC20Permit.sol:51) needs ecrecover==owner (EOASignaturesValidator.sol:88-91), no ERC-1271; approve (ERC20.sol:148) stays open; node confirms supply 0, recovery on, not paused."
  claims: "7c1449586afbf3a6550a8192f9ffebdb377c3dc1e973c6a3e008e9282d9140d6"
related: []
---

## What happens

This Balancer test pool's token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; approve and EIP-7702 delegations keep working. At this block nobody holds its tokens, and it is in recovery mode.

## Evidence

- [permit](https://etherscan.io/address/0x373b347bc87998b151a5e9b6bb6ca692b766648a#code) accepts only a signature whose ecrecover result equals the owner; approve sets the caller's allowance.
- The [token](https://etherscan.io/address/0x373b347bc87998b151a5e9b6bb6ca692b766648a#readContract) reports a total supply of zero, recovery mode on, and the name "DO NOT USE - Mock Composable Stable Pool".

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) builds the EIP-2612 struct hash and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 46-67), which requires _isValidSignature: ecrecover over the EIP-712 digest must return the owner (lines 88-91); there is no ERC-1271 branch and nothing in the source overrides _isValidSignature. On success it sets the allowance with _approve. approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature, so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0 (getActualSupply reverts BAL#004, as the pool was never initialized), recovery mode is on and the pool is not paused; getVault is the Balancer Vault and getPoolId encodes this address, so it is a registered pool of its own. permit checks neither pause nor recovery mode, so the signed path is open but no holder has a balance at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: _isValidSignature (EOASignaturesValidator.sol, lines 69-92) has none, and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: getVault returns the Balancer Vault and getPoolId encodes this address; it is a deployed pool, though its supply is zero.
- Ruled out: a rechecked signature: permit is checked in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
