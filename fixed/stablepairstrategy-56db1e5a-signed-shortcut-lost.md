---
id: stablepairstrategy-56db1e5a-signed-shortcut-lost
format: 2
title: Strategy share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56db1e5a0095cf9d75c975500e5b9c98be8e019e'
  name: StablePairStrategy
  code: verified
  code_url: https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code
  proxy_of: '0x2556b60df66833793ce16e2595d32d339cde235c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once a holder's account takes real
  code.
evidence_level: source
checks:
- id: erc20
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 37
  has: contract StablePairStrategy is TrancheManager, OwnableWithRouter, ERC20 {
  says: the strategy is itself an ERC20 share token
  for:
  - what
- id: recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a direct approve function exists
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-caller
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 202
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initial
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: the first shares are minted by initialDeposit, open to the owner or the router
  for:
  - notes
- id: gate
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/access/OwnableWithRouter.sol
  line: 32
  has: if (msg.sender != owner() && msg.sender != router) revert Unauthorized();
  says: only the owner or the router passes the deposit gate
  for:
  - notes
- id: supply
  call: '0x56db1e5a0095cf9d75c975500e5b9c98be8e019e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: refliq
  call: '0x56db1e5a0095cf9d75c975500e5b9c98be8e019e'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: the strategy's position is not opened at the block
  for:
  - what
- id: owner
  call: '0x56db1e5a0095cf9d75c975500e5b9c98be8e019e'
  fn: owner()(address)
  is: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  says: the proxy's owner is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3
  for:
  - notes
- id: managed
  call: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  fn: isManagedStrategy(address)(bool)
  args:
  - '0x56db1e5a0095cf9d75c975500e5b9c98be8e019e'
  is: 'true'
  says: the manager lists this proxy as one of its strategies
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-56db1e5a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: StablePairStrategy beacon proxy, share permit (Solady) is ECDSA-only,
    direct approve open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f3396e94e7b1dc5ac9b3697228b78e6a1f836855b781cacbf31dfb4337a058c5"
related: []
---

## What happens

This strategy proxy's share token has a permit that accepts only the holder's ECDSA signature. A holder whose account takes real code loses permit but can still approve directly; EIP-7702 delegations keep it. Permit has no pause, but no shares exist yet: the position is not opened.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) recovers the signer with ECDSA and reverts unless it equals the holder; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

The proxy is a beacon proxy of manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3, running StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady's ERC20. permit (ERC20.sol, lines 389-469) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454). approve (line 186) writes the allowance of caller() (line 202), so a holder with real code can approve directly. Shares are minted by initialDeposit (line 125) and deposit (line 140), both gated to the owner or the router (OwnableWithRouter.sol, line 32). At the block totalSupply and referenceLiquidity are 0, owner() is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3, which lists this proxy as managed, and the router is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol, lines 389-469).
- Ruled out: a fixed gas amount: the recovery forwards all gas (line 448), so nothing breaks with nobody migrating.
- Ruled out: unused implementation: this address is an initialized proxy whose owner is the manager and which the manager lists as managed; the implementation 0x2556b60df66833793ce16e2595d32d339cde235c disables initializers in its constructor.
- Ruled out: a pause on permit: permit has no guard besides the deadline and the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
