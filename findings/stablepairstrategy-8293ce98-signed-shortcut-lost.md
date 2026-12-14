---
id: stablepairstrategy-8293ce98-signed-shortcut-lost
format: 2
title: Strategy share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8293ce984015ea0bc332e43a1ca643585d9c6464'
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
action: Tell share holders to use a direct approve() call instead of a signed permit once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder
  for:
  - evidence-1
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a holder can set an allowance by a direct approve() call
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: shares are minted by initialDeposit, which only the owner or the router can call
  for:
  - what
- id: supply
  call: '0x8293ce984015ea0bc332e43a1ca643585d9c6464'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8293ce984015ea0bc332e43a1ca643585d9c6464'
  fn: owner()(address)
  is: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  says: the owner is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3
  for:
  - notes
- id: router
  call: '0x8293ce984015ea0bc332e43a1ca643585d9c6464'
  fn: router()(address)
  is: '0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47'
  says: the router is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47
  for:
  - what
- id: deposit-closed
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 136
  has: if (referenceLiquidity == 0) revert PositionNotOpened();
  says: deposit() reverts until the position is opened
  for:
  - what
- id: router-calls
  selector: '0xba85181367ee441a02d32a28b1bcd9334ce40273'
  fn: initialDeposit(address)
  says: the router's implementation 0xba85181367ee441a02d32a28b1bcd9334ce40273 holds the initialDeposit selector
  for:
  - what
- id: manager-no-call
  selector: '0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  fn: initialDeposit(address)
  absent: true
  says: the manager's implementation 0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc has no initialDeposit call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8293ce98, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the owner (manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3) has no initialDeposit
    call of its own; only the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 can open the position and mint shares,
    so the card should say "the router can mint them" (the card was edited after this answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: StablePairStrategy beacon proxy, share permit (Solady) is ECDSA-only,
    direct approve open. Refuter''s one objection (the manager cannot open the position; only the router can) was
    fixed by the author.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "54895c38af1e511ba7b77a1d5637329bda5976dd30d84f64bd981fde7470131f"
related: []
---

## What happens

This strategy's share token accepts an ECDSA-signed permit that must recover the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve() stays open. Dormant: no shares exist, and only the router can open the position and mint them.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) calls the ecrecover precompile and reverts unless it returns the holder's address.
- The [share token](https://etherscan.io/address/0x8293ce984015ea0bc332e43a1ca643585d9c6464) has a total supply of zero.

## Reviewer notes

### Mechanism

The address is a beacon proxy whose beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points at StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady ERC20. permit (ERC20.sol, lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the result equals owner (line 454); there is no ERC-1271 branch. approve (line 186) sets the same allowance from the holder's own call. Shares are minted only by initialDeposit and deposit, both onlyOwnerOrRouter; owner() is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and router() is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47, both contracts at the block. Total supply is zero, so no holder can use permit until shares are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 389-466).
- Ruled out: a gas amount fixed in the code: the recovery forwards gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: other recoveries in this code: the only ecrecover call in the implementation's sources is in permit.
- Ruled out: Permit2 as a second signed path: the token gives Permit2 0x000000000022d473030f116ddee9f6b43ac78ba3 an infinite allowance (lines 667-669); not cited on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
