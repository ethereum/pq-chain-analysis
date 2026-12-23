---
id: asteth-1982b2f5-signed-shortcut-lost
format: 2
title: Aave V2 aSTETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  name: AStETH
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a#code
  proxy_of: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
value:
  usd: 3731110
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell aSTETH holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  says: the proxy runs the AStETH code at 0xbd233d4f
  for:
  - what
- id: name
  call: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  fn: name()(string)
  is: Aave interest bearing STETH
  says: the token is Aave's aSTETH
  for:
  - what
- id: reserve
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  is:
  - '18446965358997940214816'
  - '1000153366102149160654887735'
  - '1000000000000000000000000000'
  - '0'
  - '0'
  - '0'
  - '1794885071'
  - '0x1982b2F5814301d4e9a8b0201555376e62F82428'
  - '0x66457616Dd8489dF5D0AFD8678F4A260088aAF55'
  - '0xA9DEAc9f00Dc4310c35603FCD9D34d1A750f81Db'
  - '0xff04ed5f7a6C3a0F1e5Ea20617F8C6f513D5A77c'
  - '31'
  says: Aave V2's lending pool lists this proxy as the stETH reserve's aToken
  for:
  - notes
- id: frozen
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  is: '18446965358997940214816'
  says: 'the stETH reserve''s configuration is 0x3e8031229cc206c1c20: bits 56 (active) and 57 (frozen) are set,
    borrowing (bit 58) is off'
  for:
  - what
- id: frozen-bits
  source: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  file: contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  file: contracts/protocol/tokenization/lido/AStETH.sol
  line: 319
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  file: contracts/protocol/tokenization/lido/AStETH.sol
  line: 307
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  file: contracts/protocol/tokenization/lido/AStETH.sol
  lines:
  - 320
  - 321
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  file: contracts/protocol/tokenization/IncentivizedERC20.sol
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
  call: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x71ec33417e8ccca0492436080c91810d6b91d2eafc0b63ce53842db67723bdce'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - notes
- id: no-1271
  bytecode: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  has: 1626ba7e
  absent: true
  says: the AStETH runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  has: 20c13b0b
  absent: true
  says: the AStETH runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: mint
  source: '0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a'
  file: contracts/protocol/tokenization/lido/AStETH.sol
  lines:
  - 126
  - 130
  has: ) external override onlyLendingPool returns (bool) {
  says: aSTETH is minted only by the lending pool, to users who supply stETH
  for:
  - whose
- id: supply
  call: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  fn: totalSupply()(uint256)
  is: '2077599240713788328193'
  says: 2,077.6 aSTETH are outstanding at the block
  for:
  - whose
- id: backing
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  is: '2077599240713788327953'
  says: the token holds 2,077.6 stETH, the depositors' stETH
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
  bytecode: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  has: 311bb771e4f8952e6da169b425e7e92d6ac45756
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
  fn: admin()(address)
  from: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
  is: '0x311Bb771e4F8952E6Da169b425E7e92d6Ac45756'
  says: called by 0x311bb771, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0x1982b2f5814301d4e9a8b0201555376e62f82428'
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
- who: r-1982b2f5, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the Aave v2 aSTETH proxy in use (EIP-1967 implementation 0xbd23...893a,
    whose own row is removed; admin Aave V2''s lending pool configurator 0x311b...5756; the pool''s registered stETH
    aToken). permit (AStETH.sol 319) requires ecrecover == owner with no ERC-1271 route; approve sets the same allowance
    with no signature; the frozen reserve blocks neither. INFORMATIONAL PQ-19 notice, impact liveness: a holder
    who moves its account to real code loses permit only. 2,077.6 aSTETH outstanding against 2,077.6 stETH, users''
    funds (treasury 0.16%). Consistent with the filed aFRAX card atoken-d4937682. Refuter agreed with no objection.'
related: []
---

## What happens

Aave V2's aSTETH token, whose stETH reserve is frozen, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AStETH code at 0xbd233d4f (EIP-1967 slot), and Aave V2's lending pool lists it as the stETH reserve's aToken. permit (AStETH.sol lines 298-322) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 108-111, not overridden in AStETH) sets the caller's allowance with no signature, so the same act stays open by a direct call. aSTETH is minted and burned only by the lending pool (onlyLendingPool) as users supply and withdraw stETH; at the block 2,077.6 aSTETH are outstanding against 2,077.6 stETH held, the depositors' stETH (borrowing is off). The reserve is active and frozen: no new supply, but permit and approve are token functions with no reserve check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 319), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AStETH runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause, and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: freezing stops new supply and borrows only; permit and approve have no reserve check.
- Ruled out: the implementation 0xbd233d4ffdaa9b7d1d3e6b18cccb8d091142893a: removed in this review as used only behind this proxy, which is the address in use.
- Ruled out: conflict with the filed aFRAX card (atoken-d4937682): none; same code path, same INFORMATIONAL notice and wording.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
