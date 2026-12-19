---
id: atoken-ffc97d72-signed-shortcut-lost
format: 2
title: Aave V2 aAAVE permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  name: AToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c#code
  proxy_of: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
value:
  usd: 387329
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell aAAVE holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000da5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  says: the proxy runs the AToken code at 0xda5e8e1c
  for:
  - what
- id: name
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: name()(string)
  is: Aave interest bearing AAVE
  says: the token is Aave's aAAVE
  for:
  - what
- id: symbol
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: symbol()(string)
  is: aAAVE
  says: its symbol is aAAVE
  for:
  - notes
- id: underlying
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  says: its underlying asset is AAVE
  for:
  - notes
- id: pool
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: POOL()(address)
  is: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  says: its lending pool is Aave V2's 0x7d2768de
  for:
  - notes
- id: reserve
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is:
  - '221285503071427016'
  - '1000414484787800607288720994'
  - '1000000000000000000000000000'
  - '0'
  - '0'
  - '0'
  - '1794760331'
  - '0xFFC97d72E13E01096502Cb8Eb52dEe56f74DAD7B'
  - '0x079D6a3E844BcECf5720478A718Edb6575362C5f'
  - '0xF7DBA49d571745D9d7fcb56225B05BEA803EBf3C'
  - '0xd4cA26F2496195C4F886D464D8578368236bB747'
  - '6'
  says: Aave V2's lending pool lists this proxy as the AAVE reserve's aToken
  for:
  - what
- id: frozen
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is: '221285503071427016'
  says: 'the AAVE reserve''s configuration is 0x31229fe1c8419c8: bits 56 (active) and 57 (frozen) are set, borrowing
    (bit 58) is off'
  for:
  - what
- id: frozen-bits
  source: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  file: contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  file: contracts/protocol/tokenization/AToken.sol
  line: 289
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  file: contracts/protocol/tokenization/AToken.sol
  line: 277
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 290
  - 291
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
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
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x842c814edd555ae9d7845afbd685bc72009566a308bd021203358f8b8f4306ab'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - notes
- id: no-1271
  bytecode: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  has: 1626ba7e
  absent: true
  says: the AToken runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  has: 20c13b0b
  absent: true
  says: the AToken runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: impl-supply
  call: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation has no supply of its own
  for:
  - notes
- id: mint
  source: '0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 120
  - 124
  has: ) external override onlyLendingPool returns (bool) {
  says: aAAVE is minted only by the lending pool, to users who supply AAVE
  for:
  - whose
- id: supply
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: totalSupply()(uint256)
  is: '3484132471092762744179'
  says: 3,484.13 aAAVE are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  is: '3486159057132762744180'
  says: the token holds 3,486.16 AAVE, the depositors' AAVE
  for:
  - whose
- id: treasury-addr
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: RESERVE_TREASURY_ADDRESS()(address)
  is: '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  says: the token's reserve treasury
  for:
  - notes
- id: treasury
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  is: '713848027739221344'
  says: the reserve treasury holds 0.71 aAAVE, about 0.02% of the supply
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
  bytecode: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  has: 311bb771e4f8952e6da169b425e7e92d6ac45756
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
  fn: admin()(address)
  from: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
  is: '0x311Bb771e4F8952E6Da169b425E7e92d6Ac45756'
  says: called by 0x311bb771, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0xffc97d72e13e01096502cb8eb52dee56f74dad7b'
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
- id: provider-pool
  call: '0xb53c1a33016b2dc2ff3653530bff1848a515c8c5'
  fn: getLendingPool()(address)
  is: '0x7d2768dE32b0b80b7a3454c06BdAc94A69DDc7A9'
  says: this addresses provider's lending pool is 0x7d2768de
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffc97d72, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Aave V2 aAAVE EIP-1967 proxy (implementation 0xda5e...0f8c; admin the V2
    configurator 0x311b...5756). permit requires ecrecover == owner (line 289), no ERC-1271; approve sets the same
    allowance directly; the frozen reserve and pause gate neither. INFORMATIONAL PQ-19 notice, impact liveness.
    3,484.13 aAAVE outstanding against 3,486.16 AAVE held, nothing borrowed: depositors'' funds (treasury 0.02%).
    Consistent with the filed aFRAX and aSTETH cards. Refuter agreed with no objection.'
related: []
---

## What happens

Aave V2's aAAVE token, whose AAVE reserve is frozen, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AToken code at 0xda5e8e1c (EIP-1967 slot), and Aave V2's lending pool lists it as the AAVE reserve's aToken. permit (AToken.sol lines 268-292) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 108-111, not overridden in AToken) sets the caller's allowance with no signature, so the same act stays open by a direct call. aAAVE is minted only by the lending pool to users who supply AAVE; 3,484.13 aAAVE are outstanding against 3,486.16 AAVE held by the token (borrowing is off on the reserve), and the reserve treasury holds 0.71 aAAVE (about 0.02%). The admin is Aave V2's lending pool configurator, immutable in the proxy's code, and can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 289), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AToken runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause, and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: freezing stops new supply and borrows only; permit and approve have no reserve check.
- Ruled out: the implementation 0xda5e8e1c3596d3cc11a4dd5ad66b8f03b5410f8c: it has no supply of its own and has no row; this proxy is the address in use.
- Ruled out: conflict with the filed aSTETH (asteth-1982b2f5) and aAmmWETH (atoken-f9fb4ad9) cards: none; same permit path, same INFORMATIONAL notice and wording.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
