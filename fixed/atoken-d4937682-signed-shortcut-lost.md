---
id: atoken-d4937682-signed-shortcut-lost
format: 2
title: Aave V2 aFRAX permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  name: AToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xb5ae2299c71affdc2dad3b53974d56d5651fdd35#code
  proxy_of: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  copies: 1
  upgradeable: 'yes'
  admin: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
value:
  usd: 507250
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell aFRAX holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b5ae2299c71affdc2dad3b53974d56d5651fdd35'
  says: the proxy runs the AToken code at 0xb5ae2299
  for:
  - what
- id: name
  call: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  fn: name()(string)
  is: Aave interest bearing FRAX
  says: the token is Aave's aFRAX
  for:
  - what
- id: reserve
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0x853d955acef822db058eb8505911ed77f175b99e'
  is:
  - '184449215232353501184000'
  - '1100173325509977332862157764'
  - '1913349665388219579606470139'
  - '184741073130588737266'
  - '200000000000000000000000000'
  - '0'
  - '1792447799'
  - '0xd4937682df3C8aEF4FE912A96A74121C0829E664'
  - '0x3916e3B6c84b161df1b2733dFfc9569a1dA710c2'
  - '0xfE8F19B17fFeF0fDbfe2671F248903055AFAA8Ca'
  - '0x6855E5544Cd803BF24c9612b3F12C009116B0ee1'
  - '29'
  says: Aave V2's lending pool lists this proxy as the FRAX reserve's aToken
  for:
  - notes
- id: frozen
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x853d955acef822db058eb8505911ed77f175b99e'
  is: '184449215232353501184000'
  says: 'the FRAX reserve''s configuration is 0x270f0312000000000000: bits 56 (active) and 57 (frozen) are set,
    borrowing (bit 58) is off'
  for:
  - what
- id: frozen-bits
  source: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  file: '@aave/protocol-v2/contracts/protocol/libraries/types/DataTypes.sol'
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol'
  line: 308
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol'
  line: 296
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol'
  lines:
  - 309
  - 310
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/IncentivizedERC20.sol'
  lines:
  - 108
  - 109
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain
  call: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x2c20bee704e5c8e3f263f8e0e44a632ae4950c12c82a8dea5cd7d836780ac377'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - notes
- id: no-1271
  bytecode: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  has: 1626ba7e
  absent: true
  says: the AToken runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  has: 20c13b0b
  absent: true
  says: the AToken runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: mint
  source: '0xb5ae2299c71affdc2dad3b53974d56d5651fdd35'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol'
  lines:
  - 132
  - 136
  has: ) external override onlyLendingPool returns (bool) {
  says: aTokens are minted only by the lending pool, to users who supply FRAX
  for:
  - whose
- id: supply
  call: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  fn: totalSupply()(uint256)
  is: '518010106854467084637137'
  says: 518,010 aFRAX are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  is: '512039302657467611017168'
  says: the token holds 512,039 FRAX, the depositors' FRAX not lent out
  for:
  - whose
- id: not-paused
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: paused()(bool)
  is: 'false'
  says: the lending pool is not paused at the block
  for:
  - notes
- id: admin-bytes
  bytecode: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  has: 311bb771e4f8952e6da169b425e7e92d6ac45756
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  fn: admin()(address)
  from: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
  is: '0x311Bb771e4F8952E6Da169b425E7e92d6Ac45756'
  says: called by 0x311bb771, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0xd4937682df3c8aef4fe912a96a74121c0829e664'
  file: contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol
  lines:
  - 50
  - 51
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the proxy's code
  for:
  - upgradeable
- id: configurator
  call: '0xb53c1a33016b2dc2ff3653530bff1848a515c8c5'
  fn: getLendingPoolConfigurator()(address)
  is: '0x311Bb771e4F8952E6Da169b425E7e92d6Ac45756'
  says: the admin is Aave V2's lending pool configurator, as the pool's addresses provider names it
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4937682, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the AToken implementation 0xb5ae2299, removed). Aave V2
    aFRAX proxy: permit (AToken line 308) requires owner == ecrecover with no ERC-1271 route; approve sets the same
    allowance directly. In use: 518,010 aFRAX outstanding, 512,039 FRAX held (07,250, depositors'' money). The FRAX
    reserve is frozen but permit and approve stay open. Upgradeable by Aave V2''s lending pool configurator 0x311b...5756
    (admin fixed in the proxy). INFORMATIONAL PQ-19 notice, as the row was added; nothing breaks unless a holder
    moves to real code. Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

Aave V2's aFRAX token, whose FRAX reserve is frozen, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xb5ae2299c71affdc2dad3b53974d56d5651fdd35#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AToken code at 0xb5ae2299 (EIP-1967 slot). permit (AToken.sol lines 287-311) requires a non-zero owner, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 108-111) sets the caller's allowance with no signature, so the same act stays open by a direct call. aFRAX is minted and burned only by Aave V2's lending pool (onlyLendingPool) as users supply and withdraw FRAX; at the block 518,010 aFRAX are outstanding and the token holds 512,039 FRAX of their deposits. The pool lists this proxy as the FRAX reserve's aToken; the reserve's configuration has the active and frozen bits set, so no new supply, while withdrawals, transfers, approve and permit stay open. The proxy's admin is an immutable in its code, Aave V2's lending pool configurator 0x311bb771 (named by the pool's addresses provider), which alone may call upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 308), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AToken runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause (only transfers go through finalizeTransfer), and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: freezing stops new supply and borrows only; permit and approve are token functions with no reserve check.
- Ruled out: the implementation 0xb5ae2299c71affdc2dad3b53974d56d5651fdd35: never initialized and not used on its own; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
