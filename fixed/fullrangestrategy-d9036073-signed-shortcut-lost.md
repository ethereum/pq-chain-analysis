---
id: fullrangestrategy-d9036073-signed-shortcut-lost
format: 2
title: ETH/USDT LPT permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder whose account takes real code can still approve by a direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  name: FullRangeStrategy
  code: verified
  code_url: https://etherscan.io/address/0xa37d422149c59d9e37c030cadfdaaa65a627f6a8#code
  proxy_of: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x91cd350646fdcf6295353c9ad811d14aef21314d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use a direct approve call instead of a permit before moving the signing account to real code.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  says: the proxy's EIP-1967 slot names the implementation whose verified source the card reads
  for:
  - what
- id: proxy-code
  code: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  is: contract
  bytes: 61
  says: 'the address is a 61-byte contract: a proxy, not the strategy''s own code'
  for:
  - notes
- id: inherits
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: src/base/BaseStrategy.sol
  line: 15
  has: abstract contract BaseStrategy is UniswapV4LP, AaveDepositor, ERC20, Ownable, Initializable, UUPSUpgradeable
    {
  says: the strategy inherits Solady's ERC20, so its shares are an ERC20 with permit
  for:
  - what
- id: poolkey
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: poolKey()(address,address,uint24,int24,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 3000
  - 60
  - '0x0000000000000000000000000000000000000000'
  says: the vault's pool is ETH/USDT, fee 3,000, tick spacing 60, no hooks
  for:
  - what
- id: permit-selector
  selector: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code has the permit function
  for:
  - what
- id: permit-revert
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 453
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) { mstore(0x00, 0xddafbaef) // `InvalidPermit()`. revert(0x1c,
    0x04)
  says: permit compares the ecrecover result with the owner and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: permit-gas
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit gives the precompile all its gas, not a fixed amount below the new price
  for:
  - notes
- id: approve
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the caller's own allowance directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: totalSupply()(uint256)
  is: 37064299386
  says: 37,064,299,386 raw share units are outstanding at the block
  for:
  - evidence-2
- id: router-holds
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6145359Abe7e0f7B9a853737B8d760F61656Bce'
  is: 0
  says: the router holds no shares at the block; other accounts hold the outstanding units
  for:
  - evidence-2
- id: assets
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: getTotalAssets()(uint256,uint256)
  is:
  - 703491745115175
  - 2034458
  says: the strategy manages 703,491,745,115,175 raw units on its ETH side and 2,034,458 on its USDT side
  for:
  - notes
- id: router-set
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: router()(address)
  is: '0xb6145359Abe7e0f7B9a853737B8d760F61656Bce'
  says: the deposit and withdrawal router is set at the block
  for:
  - notes
- id: name-set
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: name()(string)
  is: ETH/USDT LPT
  says: 'the proxy is initialized: the share token answers name ETH/USDT LPT'
  for:
  - notes
- id: owner
  call: '0xd9036073c94c9b4be58cfccef9548cc4145e7028'
  fn: owner()(address)
  is: '0x91cd350646fdcf6295353c9ad811d14aef21314d'
  says: the vault's owner, the only account that can upgrade it, is 0x91cd3506
  for:
  - notes
- id: owner-eoa
  code: '0x91cd350646fdcf6295353c9ad811d14aef21314d'
  is: empty
  says: the owner is an externally owned account at the block
  for:
  - notes
- id: upgrade-auth
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: src/base/BaseStrategy.sol
  line: 52
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: upgrading needs only the vault's owner
  for:
  - notes
- id: mint-router
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: src/FullRangeStrategy.sol
  lines:
  - 71
  - 116
  has: _mint(router, shares);
  says: deposit is onlyRouter and mints the shares to the router
  for:
  - notes
- id: burn-router
  source: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  file: src/FullRangeStrategy.sol
  lines:
  - 150
  - 164
  has: _burn(router, shares);
  says: withdraw is onlyRouter and burns the shares from the router
  for:
  - notes
- id: one-ecrecover
  bytecode: '0xa37d422149c59d9e37c030cadfdaaa65a627f6a8'
  has: 60015afa
  says: the deployed runtime code calls the ecrecover precompile with its gas forwarded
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
- who: r-d9036073, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FullRangeStrategy''s ETH/USDT Uniswap V4 LP share token lets holders permit allowances by signature:
    the permit assembly recovers with the ecrecover precompile and reverts InvalidPermit otherwise, with no ERC-1271
    selector in the 20,174-byte runtime, so under EIP-8151 a holder whose account takes real code loses permit while
    direct approve survives; nothing locks, so the PQ-19 migration notice at INFORMATIONAL stands. The address holds
    0 ETH and 0 priced tokens; project unset, which the draft leaves empty rather than guessing. Fix: holders moving
    to real code should use direct approve instead of permit. Refuter agreed with no objections.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and 6 header facts re-ran ok at block 26438999: the 61-byte proxy delegates to verified FullRangeStrategy, the share token's Solady permit recovers with all gas forwarded and reverts InvalidPermit unless the recovery equals the owner, there is no ERC-1271 branch, and direct approve stores the caller's allowance without a signature. Nothing fails with nobody migrating, so the PQ-19 migration notice at INFORMATIONAL follows from the code and state."
  claims: "26067e25c3a9d733238ae0fc2d32cd9c66a2e85c92cb9f0061284b2bf342cc0a"
related: []
---

## What happens

The vault's shares are an ERC20 for a Uniswap V4 ETH/USDT position. A holder sets an allowance by a permit signature or a direct approve call; once the holder's account takes real code, permit reverts, approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [Permit](https://etherscan.io/address/0xa37d422149c59d9e37c030cadfdaaa65a627f6a8#code) sets an allowance only when the recovery returns the owner; approve is the direct call.
- At the block 37,064,299,386 raw share units are outstanding and the router itself holds none ([token page](https://etherscan.io/address/0xd9036073c94c9b4be58cfccef9548cc4145e7028)).

## Reviewer notes

### Mechanism

The address is a 61-byte proxy whose EIP-1967 slot names the verified FullRangeStrategy implementation 0xa37d422149c59d9e37c030cadfdaaa65a627f6a8. BaseStrategy inherits Solady's ERC20, so the share token carries the EIP-2612 permit: it rebuilds the EIP-712 digest, calls the ecrecover precompile with all forwarded gas, and reverts with InvalidPermit unless the recovered address equals owner; there is no ERC-1271 branch and no pause. approve stores the caller's own allowance without a signature (Permit2's allowance is fixed at the maximum, so approve of Permit2 only accepts max). deposit and withdraw are onlyRouter and mint to and burn from the router (0xb6145359 at the block). The vault is a UUPS proxy: _authorizeUpgrade needs onlyOwner, and owner() is 0x91cd3506, an EOA. Under EIP-8151 a recovery of an account with real code returns nothing, so permit reverts for that holder; an EIP-7702 delegation still recovers. At the block the router held no shares, so other accounts hold all 37,064,299,386 raw units outstanding, and the strategy managed 703,491,745,115,175 raw units on its ETH side and 2,034,458 on its USDT side.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the implementation's own not-affected verdict does not carry over: the proxy is initialized (name ETH/USDT LPT, owner, router and shares all set at the block).
- Ruled out: an ERC-1271 path for holders with code: permit compares the raw recovery with owner and reverts otherwise (ERC20.sol lines 448-456), and the deployed runtime code contains a single call to the precompile.
- Ruled out: a fixed-gas failure with nobody migrating: permit forwards all gas to the precompile (line 448), so no constant below the new price breaks it.
- Ruled out: an unused address: 37,064,299,386 raw share units are outstanding, the router holds none of them, and the strategy manages assets (703,491,745,115,175 raw units on its ETH side, 2,034,458 on its USDT side).
- Ruled out: a closed path: Solady's ERC20 has no pause; permit's only guards are the deadline and the fixed Permit2 allowance.
- Ruled out: a rated finding: the only signature this contract checks is a holder's own allowance; no other party relies on a signature it re-checks later, so a migrated holder loses only the shortcut.
- Ruled out: another contract checking signatures on this one's behalf: the vault's Uniswap V4 and Aave calls carry no signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
