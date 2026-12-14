---
id: stablepairstrategy-5fe2919c-signed-shortcut-lost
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
  address: '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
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
- id: permit-compare
  source: '0x2556b60df66833793ce16e2595d32d339cde235c'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 463
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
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
  - 204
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
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x2556b60df66833793ce16e2595d32d339cde235c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: router
  call: '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
  fn: router()(address)
  is: '0x3f83d93aE8cAfB37A39e7b14F5Be450cb65F4d47'
  says: the proxy is initialized with a router
  for:
  - notes
- id: managed
  call: '0x6f333f73418be8db19cdd96583f729d56d3d65c3'
  fn: isManagedStrategy(address)(bool)
  args:
  - '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
  is: 'true'
  says: the manager counts this proxy as one of its strategies
  for:
  - notes
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
  is: '0'
  says: the proxy holds no WBTC
  for:
  - notes
- id: cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
  is: '0'
  says: the proxy holds no cbBTC
  for:
  - notes
- id: net-assets
  call: '0x5fe2919c30ef744917dde9d5d660a023a7506f7c'
  fn: getNetAssets()(int256,int256)
  is:
  - '0'
  - '0'
  says: the strategy's net assets in both pair tokens are zero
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
- who: r-5fe2919c, the row's refuter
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
  claims: "bd3f0988d5143ce428e0c46dea6ea149d18a42464161a0c08ca2414348d9d42f"
related: []
---

## What happens

The strategy's share token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. The path is live but unused: no shares exist.

## Evidence

- [permit](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x2556b60df66833793ce16e2595d32d339cde235c#code) sets the caller's own allowance directly, with no signature.
- [The strategy](https://etherscan.io/address/0x5fe2919c30ef744917dde9d5d660a023a7506f7c#readProxyContract) has issued no shares at the block.

## Reviewer notes

### Mechanism

The address is a beacon proxy whose beacon 0x6f333f73418be8db19cdd96583f729d56d3d65c3 (also its owner) points to StablePairStrategy 0x2556b60df66833793ce16e2595d32d339cde235c. The strategy mints transferable ERC20 shares (Solady ERC20) on initialDeposit (to a recipient) and deposit (to the caller), both callable only by the owner or the router 0x3f83d93ae8cafb37a39e7b14f5be450cb65f4d47. Solady permit (ERC20.sol lines 389-468) hashes the EIP-712 permit, calls ecrecover with all remaining gas (line 448), reverts unless the result equals the owner argument (line 454), then sets the allowance. There is no ERC-1271 branch. approve (lines 186-208) sets the caller's allowance with no signature. Permit2 0x000000000022d473030f116ddee9f6b43ac78ba3 also has a fixed infinite allowance (_givePermit2InfiniteAllowance returns true and is not overridden). At block 26,438,999 the proxy is initialized (owner and router set, isManagedStrategy true on the manager), totalSupply is 0 and referenceLiquidity is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20.sol lines 389-468) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with gas(), no fixed gas amount (line 448).
- Ruled out: implementation code unused on its own: this address is the initialized proxy (owner and router set; the manager reports it as managed); the implementation's constructor disables initializers.
- Ruled out: a second signed path in the strategy: no other recovery in the source; deposits and withdrawals are owner or router calls.
- Ruled out: holdings: WBTC and cbBTC balances are 0 at the block, and getNetAssets returns 0 and 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
