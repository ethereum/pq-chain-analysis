---
id: rewardsbooster-cb6bd7e9-rotate-signer-before-migrating
format: 2
title: Rewards booster stops unstaking once its price signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the price signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  name: RewardsBooster
  project: asymetrix
  code: verified
  code_url: https://etherscan.io/address/0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7#code
  proxy_of: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb72560193a23226a4f7665d1597aabdf0d0f9f9d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the price supplier with setPriceSupplier before that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/vesting/Buyback.sol
  lines:
  - 181
  - 186
  has: ).recover(_signature) != priceSupplier
  says: the price signature is recovered with ECDSA and must equal the stored price supplier, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: tryrecover
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats an address of zero as an invalid signature
  for:
  - evidence-1
  - what
- id: revert-empty
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover throws the error from tryRecover, so an empty recovery reverts
  for:
  - what
- id: invalid
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts with this reason
  for:
  - evidence-1
  - what
- id: setter
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/vesting/Buyback.sol
  lines:
  - 97
  - 99
  has: function setPriceSupplier(address _newPriceSupplier) external onlyOwner {
  says: the owner can set a new price supplier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/vesting/Buyback.sol
  lines:
  - 251
  - 255
  has: priceSupplier = _newPriceSupplier;
  says: setPriceSupplier writes the stored price supplier
  for:
  - notes
- id: unstake
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/rewards-booster/RewardsBooster.sol
  lines:
  - 175
  - 181
  has: buybackAndBurnAsx(_ids, _asxPriceInEthOffchain, _signature);
  says: unstaking a non-fungible lock runs buybackAndBurnAsx with the price signature
  for:
  - what
- id: buyback-public
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/rewards-booster/RewardsBooster.sol
  lines:
  - 411
  - 415
  has: ) public {
  says: buybackAndBurnAsx is a public function
  for:
  - notes
- id: buyback-call
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/rewards-booster/RewardsBooster.sol
  lines:
  - 420
  - 428
  has: _buybackAndBurn(address(this).balance, _totalAsxAmount, _asxPriceInEthOffchain, _signature);
  says: it collects the positions' fees, unwraps WETH and passes the contract's ETH balance with the signature
  for:
  - what
- id: swap
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/vesting/Buyback.sol
  lines:
  - 203
  - 216
  has: ERC20BurnableUpgradeable(_asx).burn(_asxAmountToBurn);
  says: the contract swaps the ETH for ASX through the Uniswap wrapper and burns the ASX
  for:
  - what
- id: pool0
  call: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  fn: getPoolInfo(uint8)((uint256,address,address,address,address,uint32,uint32,uint8))
  args:
  - 0
  is:
  - 0
  - '0xC36442b4a4522E871399CD717aBDD847Ab11FE88'
  - '0x4C01c85AA0912A05c557D8C9a5Abd9E9a14B7e30'
  - '0xE8Df8C0b2A0E6171B54144377027d0876686a5fb'
  - '0xf7936A780875a629d1497Bd492879ce4946eB00E'
  - 604800
  - 18144000
  - 3
  says: pool 0 is non-fungible and its stake token is the Uniswap V3 position manager
  for:
  - evidence-3
  - what
- id: nft-balance
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  is: 2
  says: the contract holds two Uniswap V3 positions at the block
  for:
  - evidence-3
- id: positions
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: positions(uint256)(uint96,address,address,address,uint24,int24,int24,uint128,uint256,uint256,uint128,uint128)
  args:
  - 601102
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x67d85A291fcDC862A78812a3C26d55e28FFB2701'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - 3000
  - -887220
  - 887220
  - 159854324820508314
  - 224632783659273058996901347675627642964
  - 240227580643992733692498490725692646
  - 0
  - 0
  says: position 601102 is an ASX/WETH pool position
  for:
  - evidence-3
- id: positions2
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: positions(uint256)(uint96,address,address,address,uint24,int24,int24,uint128,uint256,uint256,uint128,uint128)
  args:
  - 605467
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x67d85A291fcDC862A78812a3C26d55e28FFB2701'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - 3000
  - -887220
  - 887220
  - 153556318388766617469
  - 504908352703949103231092610626929329584
  - 266510216700916138812124822401503268
  - 0
  - 0
  says: position 605467 is also an ASX/WETH pool position
  for:
  - evidence-3
- id: fees
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: collect((uint256,address,uint128,uint128))(uint256,uint256)
  args:
  - - 601102
    - '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
    - '340282366920938463463374607431768211455'
    - '340282366920938463463374607431768211455'
  from: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  is:
  - 1130634543612197550
  - 13451131564107
  says: collecting position 601102's fees returns ASX and WETH, so unstaking has ETH to swap
  for:
  - evidence-3
  - what
- id: owner
  call: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  fn: owner()(address)
  is: '0x18A2FBeb67ebd2f6746Ad4CD495C2790DAffA608'
  says: the owner that can call setPriceSupplier is 0x18a2...a608
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x18a2fbeb67ebd2f6746ad4cd495c2790daffa608'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two owner signatures
  for:
  - evidence-2
- id: safe-version
  call: '0x18a2fbeb67ebd2f6746ad4cd495c2790daffa608'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe of version 1.3.0
  for:
  - notes
- id: rotate-ok
  call: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  data: '0x3aa8c0e70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18a2fbeb67ebd2f6746ad4cd495c2790daffa608'
  is: 0x
  says: the owner's setPriceSupplier call succeeds at the block
  for:
  - action
  - evidence-2
- id: rotate-denied
  call: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  fn: setPriceSupplier(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000123'
  reverts_with: 'Ownable: caller is not the owner'
  says: a setPriceSupplier call from another account reverts
  for:
  - evidence-2
- id: supplier
  call: '0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e'
  fn: getPriceSupplier()(address)
  is: '0xE4EC70b21932891676f70d72B390aC2DED4DDF34'
  says: the stored price supplier is 0xe4ec...df34
  for:
  - notes
- id: supplier-code
  code: '0xe4ec70b21932891676f70d72b390ac2ded4ddf34'
  is: empty
  says: the price supplier has no code at the block
  for:
  - notes
- id: team
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/rewards-booster/RewardsBooster.sol
  line: 23
  has: '@author Asymetrix Protocol Inc Team'
  says: the verified source names Asymetrix Protocol as its author
  for:
  - project
- id: noinit
  source: '0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7'
  file: contracts/rewards-booster/RewardsBooster.sol
  line: 78
  has: _disableInitializers();
  says: the implementation locks its initializers in its constructor
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cb6bd7e9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the RewardsBooster proxy 0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e''s
    unstake requires an ECDSA price signature recovering to the stored priceSupplier (Buyback.sol 181-186); setPriceSupplier
    is onlyOwner (Buyback.sol 190-193), the owner Safe 0x18A2…a608 (2 of 3) can call it, and the supplier 0xE4EC…DF34
    has no code at the block. Empty recovery reverts, so no forged signature passes; the signed path is not active
    at the block. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: price signature is ECDSA-recovered and must equal stored priceSupplier (Buyback.sol:181-186); owner Safe 0x18a2\u2026a608 can setPriceSupplier; pool 0 stakes V3 positions."
  claims: "f687557e30a4056466eae80dad1d9351ac0bbae5c10eeafa77763a3379eee2b3"
related: []
---

## What happens

Unstaking a staked Uniswap V3 position collects fees and swaps the ETH for ASX after an ECDSA price signature recovers to the stored price supplier. If that signer's account takes real code, recovery yields no address and unstaking reverts when there is ETH to swap, until the owner replaces the key.

## Evidence

- [Buyback](https://etherscan.io/address/0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7#code) recovers the price signature with ECDSA and reverts unless it equals the stored price supplier.
- [setPriceSupplier](https://etherscan.io/address/0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7#code) is owner-only; the owner is a Safe needing two signatures, and another caller's attempt reverts.
- [The contract](https://etherscan.io/address/0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e) holds two ASX/WETH positions, and pool 0 stakes such positions.

## Reviewer notes

### Mechanism

unstake (RewardsBooster.sol lines 163-194) and extendLock (206-234) call buybackAndBurnAsx when the pool's stake token is the Uniswap V3 position manager; buybackAndBurnAsx (411-429) is public. It collects fees from the given positions into the contract, unwraps the WETH and calls _buybackAndBurn with address(this).balance (Buyback.sol lines 172-217). When that ETH amount is above zero, _buybackAndBurn hashes the EIP-712 ASXPriceInEthOffchain(price) message, recovers _signature with OpenZeppelin ECDSAUpgradeable.recover and reverts Errors.InvalidSignature unless the recovered address equals the stored priceSupplier (lines 181-186). ECDSAUpgradeable.tryRecover returns InvalidSignature when ecrecover yields address(0) (ECDSAUpgradeable.sol lines 139-142) and recover throws it (88-92, 26-27), so under EIP-8151 a price supplier whose account has real code stops recovering and the call reverts. priceSupplier is set at initialization (Buyback.sol line 74) and replaced by the owner through setPriceSupplier (97-99, 251-255). At the block: supplier 0xe4ec...df34 has no code; owner is Safe 1.3.0 0x18a2...a608 with threshold 2; pool 0 stakes NonfungiblePositionManager positions; the contract holds two ASX/WETH positions (601102, 605467) whose fees simulate to nonzero WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _buybackAndBurn compares the ECDSA recovery with priceSupplier and has no contract-signature check (Buyback.sol lines 181-186).
- Ruled out: Fixed gas: OpenZeppelin tryRecover calls the ecrecover builtin, which forwards all gas (ECDSAUpgradeable.sol line 139), so nothing fails on activation day.
- Ruled out: Unused implementation: the implementation 0x752cd49a2abbc96fe41ce8f07e0e4af62386bec7 is not used on its own; its proxy runs it: 0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e (RewardsBooster.sol line 78 locks its initializers).
- Ruled out: Dormant path: not dormant at the block; pool 0 stakes Uniswap V3 positions (getPoolInfo(0)), the contract holds two ASX/WETH positions (balanceOf 2) and collecting position 601102 yields WETH, so unstaking reaches the signed swap.
- Ruled out: PQ-15: the price signature is checked in the same call that uses it for the swap, not later after another party relied on it.
- Ruled out: PQ-19: the price supplier's signature attests a price the swap needs; the supplier has no direct-call path for this act to keep.
- Ruled out: Value: value.usd is 0 at the block; the staked positions belong to users of pool 0. No claim of holding nothing is made.
- Ruled out: An EIP-7702 delegation at the price supplier would still recover; only an account with real code stops counting.
- Ruled out: State reads all go through the proxy 0xcb6bd7e9ca23a1666e1c0277fd984a469e86339e; the implementation's own storage is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
