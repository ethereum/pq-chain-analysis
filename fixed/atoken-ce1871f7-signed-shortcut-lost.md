---
id: atoken-ce1871f7-signed-shortcut-lost
format: 2
title: Aave V2 aLUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce1871f791548600cb59efbeffc9c38719142079'
  name: AToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x893e606358205ad994e610ad48e8aef98aeaddbe#code
  proxy_of: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  copies: 1
  upgradeable: 'yes'
  admin: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
value:
  usd: 18
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell aLUSD holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xce1871f791548600cb59efbeffc9c38719142079'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000893e606358205ad994e610ad48e8aef98aeaddbe'
  says: the proxy runs the AToken code at 0x893e6063
  for:
  - what
- id: admin-slot
  storage: '0xce1871f791548600cb59efbeffc9c38719142079'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 admin slot is empty: the admin is held in the proxy''s code, not in storage'
  for:
  - upgradeable
- id: name
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: name()(string)
  is: Aave interest bearing LUSD
  says: the token is Aave's aLUSD
  for:
  - what
- id: symbol
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: symbol()(string)
  is: aLUSD
  says: its symbol is aLUSD
  for:
  - notes
- id: underlying
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0x5f98805A4E8be255a32880FDeC7F6728C6568bA0'
  says: its underlying asset is LUSD
  for:
  - notes
- id: pool
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: POOL()(address)
  is: '0x7d2768dE32b0b80b7a3454c06BdAc94A69DDc7A9'
  says: its lending pool is Aave V2's 0x7d2768de
  for:
  - notes
- id: reserve
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  is:
  - '184449215232353501184000'
  - '1162109052903431875753356422'
  - '177052720685859002531071522930'
  - '55132565686927916194756'
  - '572770503755565114143568043'
  - '818944694541684589019190080'
  - '1794489083'
  - '0xce1871f791548600cb59efbefFC9c38719142079'
  - '0x39f010127274b2dBdB770B45e1de54d974974526'
  - '0x411066489AB40442d6Fc215aD7c64224120D33F2'
  - '0xD1A5d3eBf991293f0558268b03bca40976636DF4'
  - '36'
  says: Aave V2's lending pool lists this proxy as the LUSD reserve's aToken, with stable debt token 0x39f01012
    and variable debt token 0x41106648
  for:
  - what
- id: frozen
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  is: '184449215232353501184000'
  says: 'the LUSD reserve''s configuration is 0x270f0312000000000000: bits 56 (active) and 57 (frozen) are set,
    borrowing (bit 58) is off'
  for:
  - what
- id: frozen-bits
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  file: contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  file: contracts/protocol/tokenization/AToken.sol
  line: 308
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  file: contracts/protocol/tokenization/AToken.sol
  line: 296
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 309
  - 310
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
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
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x73a0d94dd6e810d27db2946314df44af698617f5e72f2a129a8804d15b930cbf'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - notes
- id: no-1271
  bytecode: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  has: 1626ba7e
  absent: true
  says: the AToken runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  has: 20c13b0b
  absent: true
  says: the AToken runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: impl-supply
  call: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation has no supply of its own
  for:
  - notes
- id: mint
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 132
  - 136
  has: ) external override onlyLendingPool returns (bool) {
  says: aLUSD is minted only by the lending pool, to users who supply LUSD
  for:
  - whose
- id: supply
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: totalSupply()(uint256)
  is: '5574522601992615667225'
  says: 5,574.52 aLUSD are outstanding at the block
  for:
  - whose
- id: held
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce1871f791548600cb59efbeffc9c38719142079'
  is: '17634309241789157158'
  says: the token holds 17.63 LUSD
  for:
  - notes
- id: debt
  call: '0x411066489ab40442d6fc215ad7c64224120d33f2'
  fn: totalSupply()(uint256)
  is: '457333479185614666005'
  says: borrowers owe 457.33 LUSD of variable debt to the reserve
  for:
  - notes
- id: stable-debt
  call: '0x39f010127274b2dbdb770b45e1de54d974974526'
  fn: totalSupply()(uint256)
  is: '0'
  says: no stable debt is outstanding
  for:
  - notes
- id: treasury-addr
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: RESERVE_TREASURY_ADDRESS()(address)
  is: '0x464C71f6c2F760DdA6093dCB91C24c39e5d6e18c'
  says: the token's reserve treasury
  for:
  - whose
- id: treasury
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  is: '1337237473939898719218'
  says: the reserve treasury holds 1,337.24 aLUSD, about 24% of the supply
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
  bytecode: '0xce1871f791548600cb59efbeffc9c38719142079'
  has: 311bb771e4f8952e6da169b425e7e92d6ac45756
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0xce1871f791548600cb59efbeffc9c38719142079'
  fn: admin()(address)
  from: '0x311bb771e4f8952e6da169b425e7e92d6ac45756'
  is: '0x311Bb771e4F8952E6Da169b425E7e92d6Ac45756'
  says: called by 0x311bb771, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0xce1871f791548600cb59efbeffc9c38719142079'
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
- id: team
  source: '0x893e606358205ad994e610ad48e8aef98aeaddbe'
  file: contracts/protocol/tokenization/AToken.sol
  line: 17
  has: '@author Aave'
  says: the verified source names Aave as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r46-ce1871f7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave V2 aLUSD proxy (copy in use of 0x893e6063): permit is ECDSA-only, approve direct; admin
    is the lending pool configurator. PQ-19, INFORMATIONAL from LOW; project aave. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with owner (line 308), no 1271; approve direct; pool lists the proxy as LUSD aToken; configurator admin"
  claims: "94a94f83b2729a94cf9322ba1a93a0460c5a4384b7490e52c823c41899d076e4"
related: []
---

## What happens

Aave V2's aLUSD token, whose LUSD reserve is frozen, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x893e606358205ad994e610ad48e8aef98aeaddbe#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AToken code at 0x893e6063 (EIP-1967 slot); its name is Aave interest bearing LUSD, and Aave V2's lending pool 0x7d2768de lists it as the LUSD reserve's aToken. permit (AToken.sol lines 287-311) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 108-111, not overridden in AToken) sets the caller's allowance with no signature, so the same act stays open by a direct call. aLUSD is minted only by the lending pool (mint, lines 132-136); 5,574.52 aLUSD are outstanding, the token holds 17.63 LUSD and borrowers owe 457.33 LUSD of variable debt (stable debt zero). The reserve treasury holds 1,337.24 aLUSD, about 24% of the supply, so the money is the depositors' and the treasury's. The LUSD reserve is active and frozen with borrowing off. The admin is Aave V2's lending pool configurator 0x311bb771, immutable in the proxy's code (the EIP-1967 admin slot is empty), and it can replace the code (upgradeTo).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 308), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AToken runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause, and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: freezing stops new supply and borrows only; permit and approve have no reserve check.
- Ruled out: an unused address: the proxy is initialized (its permit domain is set), has 5,574.52 aLUSD outstanding, and the pool lists it as the LUSD aToken; the implementation 0x893e606358205ad994e610ad48e8aef98aeaddbe has no supply of its own and its row is removed in this review.
- Ruled out: a duplicate: no card is filed for this address; the filed Aave V2 aToken cards (aDAI atoken-028171bc, aAAVE atoken-ffc97d72, aAmmWBTC atoken-13b2f692) are other addresses and give the same INFORMATIONAL notice and wording.
- Ruled out: copies: the dossier lists no other address running this proxy's code for aLUSD.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
