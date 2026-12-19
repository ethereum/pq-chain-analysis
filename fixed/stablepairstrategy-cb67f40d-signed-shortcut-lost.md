---
id: stablepairstrategy-cb67f40d-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb67f40d62de6cb15789981dc2274d09f437b829'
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
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xcb67f40d62de6cb15789981dc2274d09f437b829'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the share token's name at this address is Stable Pair Strategy
  for:
  - what
- id: supply
  call: '0xcb67f40d62de6cb15789981dc2274d09f437b829'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at this address at the block
  for:
  - what
- id: owner
  call: '0xcb67f40d62de6cb15789981dc2274d09f437b829'
  fn: owner()(address)
  is: '0x6f333f73418be8Db19CdD96583F729d56D3D65c3'
  says: the owner is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3
  for:
  - notes
- id: router
  call: '0xcb67f40d62de6cb15789981dc2274d09f437b829'
  fn: router()(address)
  is: '0x3f83d93aE8cAfB37A39e7b14F5Be450cb65F4d47'
  says: the router is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47
  for:
  - notes
- id: deposit
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 135
  has: function deposit() public onlyOwnerOrRouter returns (uint256 shares) {
  says: deposit, which mints shares, is open to the owner or the router
  for:
  - notes
- id: owner-router
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/access/OwnableWithRouter.sol
  line: 32
  has: if (msg.sender != owner() && msg.sender != router) revert Unauthorized();
  says: the owner or the router may call deposit
  for:
  - notes
- id: permit-fn
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: approve(address,uint256)
  says: the code behind the proxy has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2556b60df66833793ce16e2595d32d339cde235c'
  has: 1626ba7e
  absent: true
  says: the code behind the proxy holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2556b60df66833793ce16e2595d32d339cde235c'
  has: 20c13b0b
  absent: true
  says: the code behind the proxy holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ref-liq
  call: '0xcb67f40d62de6cb15789981dc2274d09f437b829'
  fn: referenceLiquidity()(uint128)
  is: '0'
  says: 'the position is not opened: reference liquidity is 0'
  for:
  - what
- id: deposit-guard
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 136
  has: if (referenceLiquidity == 0) revert PositionNotOpened();
  says: deposit reverts until the position is opened
  for:
  - what
- id: initial-fn
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: src/StablePairStrategy.sol
  line: 117
  has: function initialDeposit(address recipient) public onlyOwnerOrRouter returns (uint256 shares) {
  says: initialDeposit opens the position for the owner or router
  for:
  - what
- id: mgr-impl
  storage: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  says: the manager runs implementation 0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc
  for:
  - what
- id: mgr-no-initial
  bytecode: '0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  has: 60506aff
  absent: true
  says: the manager's code never calls initialDeposit
  for:
  - what
- id: mgr-no-deposit
  bytecode: '0x1aa6f81d7298291f79f4bd3d6346e85b2241fdfc'
  has: d0e30db0
  absent: true
  says: the manager's code never calls deposit()
  for:
  - what
- id: router-impl
  storage: '0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba85181367ee441a02d32a28b1bcd9334ce40273'
  says: the router runs implementation 0xba85181367ee441a02d32a28b1bcd9334ce40273
  for:
  - what
- id: router-initial
  bytecode: '0xba85181367ee441a02d32a28b1bcd9334ce40273'
  has: 6360506aff60e01b
  says: the router's code builds an initialDeposit call
  for:
  - what
- id: router-no-deposit
  bytecode: '0xba85181367ee441a02d32a28b1bcd9334ce40273'
  has: d0e30db0
  absent: true
  says: the router's code never calls deposit()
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
- who: r-cb67f40d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''the manager or its router can mint them'' is loose: deposit() reverts while referenceLiquidity
    is 0 and neither implementation calls it; only the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 calls initialDeposit,
    the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 has no such call; say ''the router can open the position
    and mint them''. (the card was edited after this answer)'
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
  claims: "119d2b2e81dbec7ab5a2d7d19630e0604c95e7f1810ee13f6e6e8253d00d89c6"
related: []
---

## What happens

This strategy share token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. No shares exist and permit has no pause; only the router can open the position and mint shares. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a beacon proxy; its beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 points to StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c, which inherits Solady's ERC20. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest, recovers the signer with the ecrecover precompile on line 448 and reverts unless the result equals the holder (line 454). approve (line 186) sets the caller's own allowance. Nothing asks the holder's account through ERC-1271. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits are refused; an EIP-7702 delegation still recovers. Shares are minted by initialDeposit and deposit, both onlyOwnerOrRouter (StablePairStrategy.sol, lines 117 and 135); owner() is the manager 0x6f333f73418be8db19cdd96583f729d56d3d65c3 and router() is 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47 at the block. totalSupply() is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation code, whose hash matches the dossier's (0x30e5823c...).
- Ruled out: another signed function: the only recovery in the source is permit's, line 448 of the Solady ERC20.
- Ruled out: a pause or kill flag gating permit: the source has none; permit checks only the deadline and the signature.
- Ruled out: a fixed gas amount: permit forwards all gas to the precompile (line 448), so nothing breaks with nobody migrating.
- Ruled out: an uninitialized proxy: owner(), lendingModule() and positionsContract() are set at the block, so this address is configured for use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
