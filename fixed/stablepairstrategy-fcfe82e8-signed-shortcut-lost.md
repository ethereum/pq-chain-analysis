---
id: stablepairstrategy-fcfe82e8-signed-shortcut-lost
format: 2
title: Stable Pair Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcfe82e84889874fdd38cb8ba50338861095ec18'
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
action: Tell share holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code that runs here never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code that runs here never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xfcfe82e84889874fdd38cb8ba50338861095ec18'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: mint-initial
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: initialDeposit, which mints the first shares, is limited to the owner or router
  for:
  - what
- id: mint-deposit
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 135
  has: function deposit() public onlyOwnerOrRouter returns (uint256 shares) {
  says: deposit, which mints further shares, is limited to the owner or router
  for:
  - notes
- id: guard
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/access/OwnableWithRouter.sol
  line: 32
  has: if (msg.sender != owner() && msg.sender != router) revert Unauthorized();
  says: the guard admits only the owner and the router
  for:
  - what
- id: owner
  call: '0xfcfe82e84889874fdd38cb8ba50338861095ec18'
  fn: owner()(address)
  is: '0x6f333f73418be8Db19CdD96583F729d56D3D65c3'
  says: the strategy's owner is its manager contract
  for:
  - what
- id: router
  call: '0xfcfe82e84889874fdd38cb8ba50338861095ec18'
  fn: router()(address)
  is: '0x3f83d93aE8cAfB37A39e7b14F5Be450cb65F4d47'
  says: a router is set at the block
  for:
  - what
- id: refliq-zero
  call: '0xfcfe82e84889874fdd38cb8ba50338861095ec18'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: the strategy's position is not opened at the block
  for:
  - what
- id: deposit-guard
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 136
  has: if (referenceLiquidity == 0) revert PositionNotOpened();
  says: deposit reverts while the position is not opened, so only initialDeposit can mint the first shares
  for:
  - what
- id: router-impl
  storage: '0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba85181367ee441a02d32a28b1bcd9334ce40273'
  says: the router's implementation is 0xba85181367ee441a02d32a28b1bcd9334ce40273
  for:
  - what
- id: router-initial
  selector: '0xba85181367ee441a02d32a28b1bcd9334ce40273'
  fn: initialDeposit(address)
  says: the router's implementation holds the initialDeposit selector
  for:
  - what
- id: mgr-impl
  storage: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  says: the owner manager's implementation is 0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc
  for:
  - what
- id: mgr-no-initial
  selector: '0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  fn: initialDeposit(address)
  absent: true
  says: the owner manager's implementation has no initialDeposit call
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
- who: r-fcfe82e8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: while referenceLiquidity is 0, deposit() reverts and only the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47
    calls initialDeposit (the owner/manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 has no such call), so the
    card should say only the router can open the position and mint the first shares (the card was edited after this
    answer)'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: StablePairStrategy beacon proxy, share permit (Solady) is ECDSA-only,
    direct approve open. Refuter''s one objection (only the router can open the position) was fixed by the author.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2db0e677c1c6809c60ee98d81b005adde124f8901836284cd5e5782a90d2f85e"
related: []
---

## What happens

This strategy's share permit recovers the holder's ECDSA signature and never asks an account with code. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No shares exist yet; only its router can open the position and mint them.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) recovers the signer with the ecrecover precompile and reverts unless it is the holder; nothing asks ERC-1271.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0xfcfe82e84889874fdd38cb8ba50338861095ec18#readProxyContract) is zero: no shares exist yet.

## Reviewer notes

### Mechanism

The address is a beacon proxy whose beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points at StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c (code hash matches the dossier). Its shares are a Solady ERC20. permit (ERC20.sol 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); there is no ERC-1271 branch. approve (line 186) sets the caller's allowance directly. Shares are minted only by initialDeposit (to a recipient) and deposit (to the caller), both onlyOwnerOrRouter; the owner is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 at the block. totalSupply and referenceLiquidity are 0 at the block: the strategy is initialized but its position is not opened.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 448), so nothing breaks without a holder migrating.
- Ruled out: an unused implementation: this address is an initialized proxy with an owner, router, lending module and Positions contract set.
- Ruled out: the implementation 0x2556b60df66833793ce16e2595d32d339cde235c itself: its constructor disables initializers, so it is not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
