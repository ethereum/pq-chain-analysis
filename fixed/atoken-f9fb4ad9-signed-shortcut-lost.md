---
id: atoken-f9fb4ad9-signed-shortcut-lost
format: 2
title: Aave AMM aAmmWETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  name: AToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd#code
  proxy_of: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x23a875ede3f1030138701683e42e9b16a7f87768'
value:
  usd: 438126
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell aAmmWETH holders whose accounts take real code to call approve directly; permit stops for them, an
  EIP-7702 delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  says: the proxy runs the AToken code at 0x517ad97c
  for:
  - what
- id: name
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: name()(string)
  is: Aave AMM Market WETH
  says: the token is Aave's AMM market WETH aToken
  for:
  - what
- id: underlying
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: its underlying asset is WETH
  for:
  - notes
- id: pool
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: POOL()(address)
  is: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  says: its lending pool is 0x7937d479
  for:
  - notes
- id: reserve
  call: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is:
  - '182623275844530104573760'
  - '1030094375977834323841155550'
  - '1246742273956296390137082719'
  - '3877412512324677484331'
  - '60785093798000491690311052'
  - '30981367247500614612888815'
  - '1794368159'
  - '0xf9Fb4AD91812b704Ba883B11d2B576E890a6730A'
  - '0x118Ee405c6be8f9BA7cC7a98064EB5DA462235CF'
  - '0xA4C273d9A0C1fe2674F0E845160d6232768a3064'
  - '0xdb838A27f91b112D722c854636F2c23720ea007E'
  - '0'
  says: the lending pool lists this proxy as the WETH reserve's aToken
  for:
  - what
- id: frozen
  call: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '182623275844530104573760'
  says: 'the WETH reserve''s configuration is 0x26ac07122904203a1f40: bits 56 (active), 57 (frozen) and 58 (borrowing)
    are set'
  for:
  - what
- id: frozen-bits
  source: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  file: contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  file: contracts/protocol/tokenization/AToken.sol
  line: 357
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  file: contracts/protocol/tokenization/AToken.sol
  line: 345
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 358
  - 359
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  file: contracts/protocol/tokenization/IncentivizedERC20.sol
  lines:
  - 110
  - 111
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x9e5a9fbbada1f4293c17e421f9b3a7599bdbb30a14c8ba3ae74bec945bebc3b2'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - notes
- id: impl-pool
  call: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  fn: POOL()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation was never initialized on its own: its pool is zero'
  for:
  - notes
- id: impl-supply
  call: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation has no supply of its own
  for:
  - notes
- id: no-1271
  bytecode: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  has: 1626ba7e
  absent: true
  says: the AToken runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  has: 20c13b0b
  absent: true
  says: the AToken runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: mint
  source: '0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 144
  - 148
  has: ) external override onlyLendingPool returns (bool) {
  says: aAmmWETH is minted only by the lending pool, to users who supply WETH
  for:
  - whose
- id: supply
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: totalSupply()(uint256)
  is: '244345330798527272076'
  says: 244.35 aAmmWETH are outstanding at the block
  for:
  - whose
- id: backing
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  is: '242788271906286476282'
  says: the token holds 242.79 WETH of the depositors' WETH; the rest is lent out
  for:
  - whose
- id: treasury
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  is: '532833266109360488'
  says: the reserve treasury holds 0.53 aAmmWETH, about 0.2% of the supply
  for:
  - whose
- id: treasury-addr
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: RESERVE_TREASURY_ADDRESS()(address)
  is: '0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'
  says: the token's reserve treasury
  for:
  - notes
- id: not-paused
  call: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  fn: paused()(bool)
  is: 'false'
  says: the lending pool is not paused at the block
  for:
  - notes
- id: admin-bytes
  bytecode: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  has: 23a875ede3f1030138701683e42e9b16a7f87768
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  fn: admin()(address)
  from: '0x23a875ede3f1030138701683e42e9b16a7f87768'
  is: '0x23a875ede3f1030138701683e42e9b16a7f87768'
  says: called by 0x23a875ed, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0xf9fb4ad91812b704ba883b11d2b576e890a6730a'
  file: contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol
  lines:
  - 50
  - 51
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the proxy's code
  for:
  - upgradeable
- id: configurator
  call: '0xacc030ef66f9dfeae9cbb0cd1b25654b82cfa8d5'
  fn: getLendingPoolConfigurator()(address)
  is: '0x23a875ede3f1030138701683e42e9b16a7f87768'
  says: the admin is the lending pool configurator, as the pool's addresses provider names it
  for:
  - admin
- id: provider-pool
  call: '0xacc030ef66f9dfeae9cbb0cd1b25654b82cfa8d5'
  fn: getLendingPool()(address)
  is: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  says: this addresses provider's lending pool is 0x7937d479
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9fb4ad9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Aave AMM Market WETH (aAmmWETH) EIP-1967 proxy of 0x517a...ffdd (never
    used on its own; same code hash as the removed 0xb803 implementation); admin is the pool configurator 0x23a8...7768.
    permit requires ecrecover == owner, no ERC-1271; approve sets the same allowance directly; the frozen reserve
    and the pool''s pause block neither (not paused). INFORMATIONAL PQ-19 notice, impact liveness. 244.35 aAmmWETH
    outstanding against 242.79 WETH held plus 1.56 lent: users'' funds (treasury ~0.2%). Consistent with the aSTETH
    card. Refuter agreed with no objection.'
related: []
---

## What happens

Aave's AMM market WETH token, whose WETH reserve is frozen, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AToken code at 0x517ad97c (EIP-1967 slot); its name is Aave AMM Market WETH, and the lending pool 0x7937d4799803fbbe595ed57278bc4ca21f3bffcb lists it as the WETH reserve's aToken. permit (AToken.sol lines 336-360) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 110-113, not overridden in AToken) sets the caller's allowance with no signature, so the same act stays open by a direct call. aAmmWETH is minted only by the lending pool (AToken.sol lines 144-148); 244.35 aAmmWETH are outstanding against 242.79 WETH held, the rest lent out, and the treasury holds 0.53 of them, so the money is the depositors'. The WETH reserve's configuration has the active, frozen and borrowing bits set. The proxy's immutable admin is 0x23a875ede3f1030138701683e42e9b16a7f87768, the pool's configurator as its addresses provider names it, and it can replace the code (upgradeTo).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 357), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AToken runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause, and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: permit and approve have no reserve check.
- Ruled out: the implementation 0x517ad97cd3543ee616cdb3d7765b201d6c9dffdd: used only behind this proxy, uninitialized on its own (zero pool, zero supply); this proxy is the address in use, and the AToken implementation row 0xb803d91e5cb0658933f096992c23e0a344961ed6 (same code) was removed in this review.
- Ruled out: a conflict with the filed Aave aSTETH card (asteth-1982b2f5): none; same permit and approve path, same INFORMATIONAL notice and wording.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
