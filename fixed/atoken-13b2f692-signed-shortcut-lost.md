---
id: atoken-13b2f692-signed-shortcut-lost
format: 2
title: Aave AMM aAmmWBTC permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb#code
  proxy_of: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x23a875ede3f1030138701683e42e9b16a7f87768'
value:
  usd: 9135
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell aAmmWBTC holders whose accounts take real code to call approve directly; permit stops for them, an
  EIP-7702 delegation keeps it.
evidence_level: source
checks:
- id: name
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: name()(string)
  is: Aave AMM Market WBTC
  says: the token is Aave's AMM market WBTC token
  for:
  - what
- id: pool
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: POOL()(address)
  is: '0x7937D4799803FbBe595ed57278Bc4cA21f3bFfCB'
  says: its lending pool is 0x7937d479
  for:
  - notes
- id: reserve
  call: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  fn: getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,address,address,address,address,uint8)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is:
  - '182623273031927771962200'
  - '1017693711946983996082755715'
  - '1315999610775203615312555500'
  - '345480181155536533715218'
  - '94835977605158071855723085'
  - '86044972006447589819653855'
  - '1792286855'
  - '0x13B2f6928D7204328b0E8E4BCd0379aA06EA21FA'
  - '0x55E575d092c934503D7635A837584E2900e01d2b'
  - '0x3b99fdaFdfE70d65101a4ba8cDC35dAFbD26375f'
  - '0xd102F58BF7B2509A2d8664be7C4A90102526B5c6'
  - '4'
  says: the lending pool lists this proxy as the WBTC reserve's aToken, with stable debt token 0x55e575d0 and variable
    debt token 0x3b99fdaf
  for:
  - what
- id: frozen
  call: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '182623273031927771962200'
  says: 'the WBTC reserve''s configuration is 0x26ac07082af81d4c1b58: bits 56 (active), 57 (frozen) and 58 (borrowing
    enabled) are set'
  for:
  - what
- id: frozen-bits
  source: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  file: contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 35
  - 37
  has: '//bit 57: reserve is frozen'
  says: bit 56 marks the reserve active, bit 57 frozen, bit 58 borrowing enabled
  for:
  - what
- id: permit-recover
  source: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  file: contracts/protocol/tokenization/AToken.sol
  line: 361
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  file: contracts/protocol/tokenization/AToken.sol
  line: 349
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - what
- id: permit-approve
  source: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  file: contracts/protocol/tokenization/AToken.sol
  line: 363
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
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
- id: no-1271
  bytecode: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  has: 1626ba7e
  absent: true
  says: the AToken runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  has: 20c13b0b
  absent: true
  says: the AToken runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: impl-supply
  call: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation has no supply of its own
  for:
  - notes
- id: mint
  source: '0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb'
  file: contracts/protocol/tokenization/AToken.sol
  lines:
  - 148
  - 152
  has: ) external override onlyLendingPool returns (bool) {
  says: aAmmWBTC is minted only by the lending pool, to users who supply WBTC
  for:
  - whose
- id: supply
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: totalSupply()(uint256)
  is: '22431445'
  says: 0.22431445 aAmmWBTC (8 decimals) are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  is: '14208649'
  says: the token holds 0.14208649 WBTC of the depositors' WBTC
  for:
  - notes
- id: debt
  call: '0x3b99fdafdfe70d65101a4ba8cdc35dafbd26375f'
  fn: totalSupply()(uint256)
  is: '8208219'
  says: borrowers still owe 0.08208219 WBTC of variable debt to the reserve
  for:
  - notes
- id: treasury-addr
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: RESERVE_TREASURY_ADDRESS()(address)
  is: '0x464C71f6c2F760DdA6093dCB91C24c39e5d6e18c'
  says: the token's reserve treasury
  for:
  - whose
- id: treasury
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464C71f6c2F760DdA6093dCB91C24c39e5d6e18c'
  is: '2674808'
  says: the reserve treasury holds 0.02674808 aAmmWBTC, about 12% of the supply
  for:
  - whose
- id: not-paused
  call: '0x7937d4799803fbbe595ed57278bc4ca21f3bffcb'
  fn: paused()(bool)
  is: 'false'
  says: the lending pool is not paused at the block
  for:
  - notes
- id: admin-bytes
  bytecode: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  has: 23a875ede3f1030138701683e42e9b16a7f87768
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: admin()(address)
  from: '0x23a875ede3f1030138701683e42e9b16a7f87768'
  is: '0x23A875eDe3F1030138701683e42E9b16A7F87768'
  says: called by 0x23a875ed, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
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
  is: '0x23A875eDe3F1030138701683e42E9b16A7F87768'
  says: the admin is the lending pool configurator, as the pool's addresses provider names it
  for:
  - admin
- id: provider-pool
  call: '0xacc030ef66f9dfeae9cbb0cd1b25654b82cfa8d5'
  fn: getLendingPool()(address)
  is: '0x7937D4799803FbBe595ed57278Bc4cA21f3bFfCB'
  says: this addresses provider's lending pool is 0x7937d479
  for:
  - notes
- id: scaled-supply-200k-earlier
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: scaledTotalSupply()(uint256)
  at: 26238999
  says: 'scaled supply 200,000 blocks earlier is the same: no mint or burn in about 28 days'
  is: '22040802'
  for:
  - what
- id: wbtc-held-200k-earlier
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  at: 26238999
  says: WBTC held by the token 200,000 blocks earlier is the same as at the block (14,208,649)
  is: '14208649'
  for:
  - what
- id: scaled-supply-now
  call: '0x13b2f6928d7204328b0e8e4bcd0379aa06ea21fa'
  fn: scaledTotalSupply()(uint256)
  says: scaled supply of aAmmWBTC at the block
  is: '22040802'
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
- who: r-13b2f692, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the card should say the market is quiet (scaled supply and WBTC held unchanged over
    the 200,000 blocks before the block, checks scaled-supply-200k-earlier and wbtc-held-200k-earlier; it did move
    1,000,000 blocks earlier, scaled-supply-1m-earlier); the rest holds (the card was edited after this answer)'
- who: reader-27, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aave AMM aAmmWBTC permit stops for holders whose accounts take real code. Aave''s AMM WBTC token,
    whose reserve is frozen, lets a holder approve a spender by an ECDSA permit or by calling approve. A holder
    whose account takes real code loses permit; approve works, and a 7702 delegation keeps permit. Its supply and
    WBTC held are unchanged for 200,000 blocks. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness,
    whose mixed. Refuter: disagree. Quiet-market sentence added from the refuter''s checks.'
- who: "reader-27"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:361 requires owner == ecrecover, no ERC-1271 selector; approve (IncentivizedERC20.sol:110) stays as the card says; supply and backing checks pass; no other card."
  claims: "1be0af9bc391df009eed8270e1629dd150e6a7507146f428ba16abdeae3ac92c"
related: []
---

## What happens

Aave's AMM WBTC token, whose reserve is frozen, lets a holder approve a spender by an ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve works, and a 7702 delegation keeps permit. Its supply and WBTC held are unchanged for 200,000 blocks.

## Evidence

- [permit](https://etherscan.io/address/0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb#code) requires ecrecover to return the named owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the AToken code at 0xc787e5d4 (EIP-1967 slot); its name is Aave AMM Market WBTC, and the lending pool 0x7937d479 lists it as the WBTC reserve's aToken. permit (AToken.sol lines 340-364) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce and the domain set at initialization, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (IncentivizedERC20.sol lines 110-112, not overridden in AToken) sets the caller's allowance with no signature, so the same act stays open by a direct call. aAmmWBTC is minted only by the lending pool (mint, line 148-152; mintToTreasury, line 171) against WBTC deposited in the reserve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (line 361), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the AToken runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: neither checks the pool's pause, and the lending pool's paused() is false at the block.
- Ruled out: a frozen reserve closing the path: permit and approve have no reserve check (AToken.sol lines 340-364, IncentivizedERC20.sol lines 110-111), and the reserve was updated in October 2026 (last update timestamp 1,792,286,855), with 22,431,445 aAmmWBTC outstanding.
- Ruled out: the implementation 0xc787e5d41e293dcf22ecf4f1044917205e0fa5eb: it has no supply of its own (totalSupply 0) and no row of its own; this proxy is the address in use.
- Ruled out: a conflict with the filed aAmmWETH card (atoken-f9fb4ad9): none; same permit and approve path, same INFORMATIONAL notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
