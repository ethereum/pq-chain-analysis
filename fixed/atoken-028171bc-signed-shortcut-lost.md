---
id: atoken-028171bc-signed-shortcut-lost
format: 2
title: Aave V2 aDAI permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  name: AToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x7b2a3cf972c3193f26cdec6217d27379b6417bd0#code
  proxy_of: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
value:
  usd: 6811454
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell aDAI holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007b2a3cf972c3193f26cdec6217d27379b6417bd0'
  says: the proxy runs the AToken code at 0x7b2a3cf9
  for:
  - what
- id: name
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: name()(string)
  is: Aave interest bearing DAI
  says: the token is Aave's aDAI
  for:
  - what
- id: symbol
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: symbol()(string)
  is: aDAI
  says: its symbol is aDAI
  for:
  - notes
- id: underlying
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: its underlying asset is DAI
  for:
  - notes
- id: pool
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: POOL()(address)
  is: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  says: its lending pool is Aave V2's 0x7d2768de
  for:
  - notes
- id: reserve
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is:
  - '156797545910531047823516'
  - '1192249412145468817884829523'
  - '1690181172361287357727062763'
  - '2497418333253674324355335'
  - '94190778928670284727085018'
  - '107070524628587245556333603'
  - '1794841211'
  - '0x028171bCA77440897B824Ca71D1c56caC55b68A3'
  - '0x778A13D3eeb110A4f7bb6529F99c000119a08E92'
  - '0x6C3c78838c761c6Ac7bE9F59fe808ea2A6E4379d'
  - '0x54bE9DB9E111EBCe28c702825154f8c49e1eE93E'
  - '9'
  says: Aave V2's lending pool lists this proxy as the DAI reserve's aToken, with stable debt token 0x778a13d3 and
    variable debt token 0x6c3c7883
  for:
  - what
- id: frozen
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '156797545910531047823516'
  says: 'the DAI reserve''s configuration is 0x2134031228a01e14189c: bits 56 (active) and 57 (frozen) are set, borrowing
    (bit 58) is off'
  for:
  - what
- id: frozen-bits
  source: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  file: '@aave/protocol-v2/contracts/protocol/libraries/types/DataTypes.sol'
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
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
  source: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol'
  line: 296
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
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
  source: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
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
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xbba185eb98a6a758d774f3e1e50e9dd5e5fa8ea851d4834b887232c373d618fe'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - notes
- id: no-1271
  bytecode: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  has: 1626ba7e
  absent: true
  says: the AToken runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  has: 20c13b0b
  absent: true
  says: the AToken runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: impl-supply
  call: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation has no supply of its own
  for:
  - notes
- id: mint
  source: '0x7b2a3cf972c3193f26cdec6217d27379b6417bd0'
  file: '@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol'
  lines:
  - 132
  - 136
  has: ) external override onlyLendingPool returns (bool) {
  says: aDAI is minted only by the lending pool, to users who supply DAI
  for:
  - whose
- id: supply
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: totalSupply()(uint256)
  is: '8159679539345621267007766'
  says: 8,159,679.5 aDAI are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x028171bca77440897b824ca71d1c56cac55b68a3'
  is: '6814772769615872575727926'
  says: the token holds 6,814,772.8 DAI of the depositors' DAI
  for:
  - whose
- id: debt
  call: '0x6c3c78838c761c6ac7be9f59fe808ea2a6e4379d'
  fn: totalSupply()(uint256)
  is: '1463809591077363976267979'
  says: borrowers still owe 1,463,809.6 DAI of variable debt to the reserve
  for:
  - whose
- id: stable-debt
  call: '0x778a13d3eeb110a4f7bb6529f99c000119a08e92'
  fn: totalSupply()(uint256)
  is: '0'
  says: no stable debt is outstanding
  for:
  - notes
- id: treasury-addr
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: RESERVE_TREASURY_ADDRESS()(address)
  is: '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  says: the token's reserve treasury
  for:
  - notes
- id: treasury
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  is: '24389924463363664897235'
  says: the reserve treasury holds 24,389.9 aDAI, about 0.3% of the supply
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
  bytecode: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  has: 311bb771e4f8952e6da169b425e7e92d6ac45756
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: admin()(address)
  from: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
  is: '0x311Bb771e4F8952E6Da169b425E7e92d6Ac45756'
  says: called by 0x311bb771, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0x028171bca77440897b824ca71d1c56cac55b68a3'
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
- who: r-028171bc, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Aave V2 aDAI EIP-1967 proxy (implementation 0x7b2a...7bd0; admin the V2
    lending pool configurator 0x311b...5756). permit requires owner == ecrecover (line 308), no ERC-1271; approve
    sets the same allowance directly; the frozen reserve and the pool''s pause gate neither. INFORMATIONAL PQ-19
    notice, impact liveness. 8,159,679.5 aDAI outstanding against 6,814,772.8 DAI held and 1,463,809.6 DAI borrowed:
    users'' funds (treasury ~0.3%). Consistent with the filed aFRAX and aSTETH cards. Refuter agreed with no objection.'
related: []
---

## What happens

Aave V2's aDAI token, whose DAI reserve is frozen, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x7b2a3cf972c3193f26cdec6217d27379b6417bd0#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AToken code at 0x7b2a3cf9 (EIP-1967 slot), and Aave V2's lending pool lists it as the DAI reserve's aToken. permit (AToken.sol lines 287-311) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 108-111, not overridden in AToken) sets the caller's allowance with no signature, so the same act stays open by a direct call. aDAI is minted only by the lending pool to users who supply DAI; 8,159,679.5 aDAI are outstanding, against 6,814,772.8 DAI held by the token and 1,463,809.6 DAI of variable debt still owed by borrowers (borrowing is off on the reserve; stable debt is zero). The reserve treasury holds 24,389.9 aDAI (about 0.3%). The admin is Aave V2's lending pool configurator, immutable in the proxy's code, and can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 308), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AToken runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause, and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: freezing stops new supply and borrows only; permit and approve have no reserve check.
- Ruled out: the implementation 0x7b2a3cf972c3193f26cdec6217d27379b6417bd0: it has no supply of its own and has no row; this proxy is the address in use. The aDAI implementation row 0xb7bf8e4908ad1caf1a638b30ef80afc581fdc968 is removed in this review as unused.
- Ruled out: conflict with the filed aSTETH (asteth-1982b2f5), aAmmWETH (atoken-f9fb4ad9) and aAAVE (atoken-ffc97d72) cards: none; same permit path, same INFORMATIONAL notice and wording.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
