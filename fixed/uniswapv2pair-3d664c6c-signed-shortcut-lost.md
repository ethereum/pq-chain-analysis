---
id: uniswapv2pair-3d664c6c-signed-shortcut-lost
format: 2
title: Akronswap WBTC-WETH pool tokens lose permit for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve stays open, and the pool has no liquidity
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  name: UniswapV2Pair
  project: akronswap
  code: verified
  code_url: https://etherscan.io/address/0x3d664c6c6c442415495c81a5bc50a7a34b4a689c#code
  copies: 4
  family: 347c5f6268298283e184d9bf9f7a9c76
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit once a holder's account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  file: contracts/UniswapV2ERC20.sol
  lines:
  - 91
  - 92
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''UniswapV2: INVALID_SIGNATURE'');'
  says: permit recovers the signer with ecrecover and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  file: contracts/UniswapV2ERC20.sol
  lines:
  - 64
  - 67
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  file: contracts/UniswapV2Pair.sol
  line: 131
  has: _mint(to, liquidity);
  says: pool tokens are minted to the liquidity provider the caller names
  for:
  - whose
- id: team
  source: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  file: contracts/UniswapV2ERC20.sol
  line: 10
  has: string public constant name = 'Akronswap LP Token';
  says: the verified source names the token Akronswap LP Token
  for:
  - project
  - what
- id: pair
  call: '0xaf39606bec181887951ab6912ac7ea216bd6e4b4'
  fn: getPair(address,address)(address)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  says: the factory lists this address as its WBTC-WETH pair
  for:
  - what
- id: supply
  call: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - evidence-2
  - justification
  - what
- id: reserves
  storage: '0x3d664c6c6c442415495c81a5bc50a7a34b4a689c'
  slot: '0x8'
  is: 0
  says: the reserves and last-update time are all zero, so the pool has never held liquidity
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d664c6c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Akronswap WBTC-WETH pair: permit accepts only the owner''s ECDSA signature, approve stays direct.
    PQ-19, INFORMATIONAL (re-rated from LOW). Never held liquidity (supply and reserves 0); the old row''s 540 USD
    belongs to another copy. Team from the verified token name. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (UniswapV2ERC20.sol:91-92) beside signature-free approve (64-67); node shows getPair match, totalSupply 0, slot 8 zero"
  claims: "762fdeb86e58b44ae2099823494190267439e9cbca8dbf5fefde97a748fc9b1e"
related: []
---

## What happens

This Akronswap WBTC-WETH pool lets a pool-token holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The pool has never held liquidity, and no pool tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x3d664c6c6c442415495c81a5bc50a7a34b4a689c#code) requires the recovered address to equal the owner; approve beside it needs no signature.
- [The pool](https://etherscan.io/address/0x3d664c6c6c442415495c81a5bc50a7a34b4a689c#readContract) has a total supply of 0 and zero reserves.

## Reviewer notes

### Mechanism

permit (UniswapV2ERC20.sol, lines 82-94) builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires a non-zero recovered address equal to owner, then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for that owner. approve (lines 64-67) sets the same allowance for msg.sender with no signature, and transfer needs none either. Pool tokens appear only through mint (UniswapV2Pair.sol, lines 115-136; minted to the named address at line 131), which credits them to the address the caller names; _mintFee mints nothing while the factory's feeTo is zero. At the block totalSupply (slot 0) is 0 and the reserves slot (slot 8) is 0, so the pool has never been minted into or synced; anyone can still add liquidity, so the permit path can come into use. The factory 0xaf39606b... returns this address for getPair(WBTC, WETH).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 82-94).
- Ruled out: a rated issue: ecrecover is called as a Solidity builtin with all gas forwarded, and the recovered address is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this is a pair the factory created and initialized (token0 WBTC, token1 WETH, factory set), not code behind proxies.
- Ruled out: value: the address holds nothing at the block; the row's 540 USD is another copy of the family (0xbd504d0a...), not this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
