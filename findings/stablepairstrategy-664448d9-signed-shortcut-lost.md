---
id: stablepairstrategy-664448d9-signed-shortcut-lost
format: 2
title: Strategy share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a share holder moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x664448d9489754877aae52f91fea9a1159b93b54'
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
action: Approve share spenders with a direct approve call instead of permit before moving a share-holding account
  to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code exposes permit
  for:
  - what
- id: approve
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets an allowance from the caller's own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x664448d9489754877aae52f91fea9a1159b93b54'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: refliq
  call: '0x664448d9489754877aae52f91fea9a1159b93b54'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: the strategy's position is not opened
  for:
  - what
- id: initdep
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: the owner or router opens the position and mints the first shares
  for:
  - what
- id: owner
  call: '0x664448d9489754877aae52f91fea9a1159b93b54'
  fn: owner()(address)
  is: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  says: the strategy's owner is the manager contract
  for:
  - what
- id: owner-code
  code: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  is: contract
  says: the manager has code
  for:
  - what
- id: router
  call: '0x664448d9489754877aae52f91fea9a1159b93b54'
  fn: router()(address)
  is: '0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47'
  says: a router is set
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
- who: r-664448d9, the row's refuter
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
  claims: "c136572b51295f7e45b4666902b837c6a6c3296a97c77493286a2b52edb42c1c"
related: []
---

## What happens

Holders of this strategy's shares can approve a spender by ECDSA-signed permit or by a direct approve call. Holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps permit. Permit is live, but no shares exist: the position is not opened yet.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) recovers the signer with ecrecover and reverts unless it equals the share owner.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the same allowance from the holder's own call, with no signature.

## Reviewer notes

### Mechanism

The address is a beacon proxy; its beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points to StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady's ERC20. permit (ERC20.sol lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (lines 454-457); it never asks the owner's code. approve (line 186) sets the same allowance from msg.sender. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits fail; approve from the account still works. Shares are minted by initialDeposit and deposit, both onlyOwnerOrRouter; the owner is the manager contract 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47. At the block totalSupply is 0 and referenceLiquidity is 0, so deposit reverts with PositionNotOpened until initialDeposit opens the position.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol lines 389-466).
- Ruled out: a gas amount fixed in the code: the precompile gets gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: a path closed for good: the position is unopened, but the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 both have code and can call initialDeposit.
- Ruled out: deposits and withdrawals: they are owner-or-router calls and use no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
