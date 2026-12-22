---
id: stablepairstrategy-68609046-signed-shortcut-lost
format: 2
title: Strategy share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code breaks permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68609046de1b638a8aaa0e65e71cc7092a684e13'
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
action: Approve spenders with a direct approve call instead of permit before moving a share-holding account to real
  code.
evidence_level: source
checks:
- id: inherits
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 37
  has: contract StablePairStrategy is TrancheManager, OwnableWithRouter, ERC20 {
  says: the strategy is a Solady ERC20 share token
  for:
  - what
- id: permit
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the share token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a holder can set an allowance by a direct approve call
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 140
  has: _mint(msg.sender, shares);
  says: deposit mints shares to its caller
  for:
  - notes
- id: supply
  call: '0x68609046de1b638a8aaa0e65e71cc7092a684e13'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x68609046de1b638a8aaa0e65e71cc7092a684e13'
  fn: owner()(address)
  is: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  says: the owner is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3
  for:
  - what
- id: router
  call: '0x68609046de1b638a8aaa0e65e71cc7092a684e13'
  fn: router()(address)
  is: '0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47'
  says: the router is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47
  for:
  - what
- id: opened
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 136
  has: if (referenceLiquidity == 0) revert PositionNotOpened();
  says: deposit reverts until the position is opened
  for:
  - what
- id: initial
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: initialDeposit, which opens the position, is callable by the owner or the router
  for:
  - what
- id: mgrimpl
  storage: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  says: the owner 0x6f333f73418be8db19cdd96583f729d56d3d65c3 runs implementation 0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc
  for:
  - what
- id: mgrinit
  selector: '0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  fn: initialDeposit(address)
  absent: true
  says: the owner's implementation 0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc has no initialDeposit selector
  for:
  - what
- id: mgrdep
  selector: '0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  fn: deposit()
  absent: true
  says: the owner's implementation 0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc has no deposit selector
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
- who: r-68609046, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the owner cannot mint: deposit() reverts while referenceLiquidity is 0 and the manager
    0x6f333f73418be8db19cdd96583f729d56d3d65c3 has no initialDeposit or deposit call of its own; the card should
    say only the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 can open the position with initialDeposit (the
    card was edited after this answer)'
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
  claims: "435ef224e02bd681a451bec00206269ee04da920a3d5e44369ed699d469e6e98"
related: []
---

## What happens

This strategy's share token accepts permits signed with ECDSA only. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open. Dormant: no shares exist at this block, and only the router can open the position and mint them.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) recovers the signer with the ecrecover precompile and reverts unless it equals the owner; it asks no ERC-1271 wallet.
- [The share token](https://etherscan.io/address/0x68609046de1b638a8aaa0e65e71cc7092a684e13#readProxyContract) has a total supply of zero at this block.

## Reviewer notes

### Mechanism

The address is a beacon proxy whose beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points at StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady's ERC20 (StablePairStrategy.sol line 37). Solady's permit (ERC20.sol lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); on success it sets the allowance. There is no ERC-1271 branch. approve (line 186) sets the same allowance by a direct call. Shares are minted only by initialDeposit (to a recipient, line 125) and deposit (to the caller, line 140), both restricted to the owner (the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3) or the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47. At the block totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (ERC20.sol lines 389-466) and the strategy does not override it.
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: totalSupply is 0, but the owner or router can mint shares with initialDeposit or deposit, so permit can be used again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
