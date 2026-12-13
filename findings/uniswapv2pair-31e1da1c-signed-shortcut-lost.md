---
id: uniswapv2pair-31e1da1c-signed-shortcut-lost
format: 2
title: KittySwaps WETH/USDT LP permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost when a holder's account takes real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  name: UniswapV2Pair
  project: kittyswaps
  code: verified
  code_url: https://etherscan.io/address/0x31e1da1c359f3eaa37ce9430c1972a5871f22712#code
  copies: 6
  family: 973b5d09bd135518ceb4336be3b01ba2
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders whose accounts take real code: call approve directly instead of permit; an EIP-7702 delegation
  keeps permit.'
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  file: UniswapV2Pair.sol
  lines:
  - 132
  - 133
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''UniswapV2: INVALID_SIGNATURE'');'
  says: permit recovers the signer with ecrecover and requires it to be the named owner, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  file: UniswapV2Pair.sol
  lines:
  - 105
  - 108
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-to
  source: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  file: UniswapV2Pair.sol
  line: 346
  has: _mint(to, liquidity);
  says: LP tokens are minted to the liquidity providers named in mint
  for:
  - whose
- id: lp-name
  source: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  file: UniswapV2Pair.sol
  line: 51
  has: string public constant name = 'KittySwaps LP Token';
  says: the verified source names the LP token KittySwaps
  for:
  - project
  - what
- id: pair
  call: '0x02b3f41cdc0744cad91630594144bbde89be0eb0'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  says: the pair's factory registers this address as its WETH/USDT pair
  for:
  - what
- id: token0
  call: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: reserves
  call: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '0'
  - '0'
  - '0'
  says: the pool has never had reserves
  for:
  - what
- id: migrator
  call: '0x02b3f41cdc0744cad91630594144bbde89be0eb0'
  fn: migrator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the factory's migrator is unset, so anyone can add the first liquidity
  for:
  - what
- id: permit-good
  call: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b872ae3891ef33638058eb00eaaa477eee6cac1a272dc59afa8ea87090672cb7832b260f1d259d8269133156da98c3965eed2b3188a46f80f04acd71b9f005fe9'
  is: 0x
  says: a permit signed by a test key for its own address passes
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x31e1da1c359f3eaa37ce9430c1972a5871f22712'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '4102444800'
  - '27'
  - '0x872ae3891ef33638058eb00eaaa477eee6cac1a272dc59afa8ea87090672cb78'
  - '0x32b260f1d259d8269133156da98c3965eed2b3188a46f80f04acd71b9f005fe9'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature naming another owner reverts
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-31e1da1c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KittySwaps WETH/USDT pair (verified UniswapV2Pair, LP token named KittySwaps LP Token): permit
    accepts only an ecrecover result equal to the named owner, no ERC-1271; approve stays open: INFORMATIONAL migration
    notice (PQ-19), re-rated from LOW. No LP tokens exist and the pair holds nothing at the block, but anyone can
    add first liquidity (migrator unset). Reader correction after the pre-filing check: dropped an unchecked count
    of copies from the notes. Author and refuter agree.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ecdsa (lines 132-133), permit-good/bad and approve settle it; supply, reserves and migrator with mint's line-338 guard show no LP yet and the path live and open to anyone."
  claims: "fba1493018a993cd7922e4f2db38fbdd550f19e0729f4ddf32bb17a2956e9795"
related: []
---

## What happens

This KittySwaps WETH/USDT pool lets an LP token holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve. No LP tokens exist yet: nobody has added liquidity, and anyone still can.

## Evidence

- [permit](https://etherscan.io/address/0x31e1da1c359f3eaa37ce9430c1972a5871f22712#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x31e1da1c359f3eaa37ce9430c1972a5871f22712#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 123-135) checks the deadline, builds the EIP-712 digest with nonces[owner]++, calls ecrecover and requires a non-zero result equal to owner, then sets the allowance. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code cannot use permit. approve (lines 105-108) sets msg.sender's allowance directly, so the same act stays open. The guards on the signed path are the caller's deadline and the per-owner nonce; there is no pause or admin switch, so the path is live. At the block the pair is the factory's registered WETH/USDT pair, has total supply 0 and reserves 0, and the factory's migrator is unset, so anyone can add liquidity through mint and hold LP tokens. Solidity 0.6.12's ecrecover forwards all available gas, so nothing breaks without a holder migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 132-133).
- Ruled out: a path closed for good: permit's only guards are the deadline and nonce, and the migrator is unset, so liquidity can still be added.
- Ruled out: an unused implementation: the factory's getPair returns this address for WETH/USDT and token0/token1 are set.
- Ruled out: a fixed gas amount: Solidity 0.6.12 ecrecover forwards all gas; nothing fails with no holder migrating.
- Ruled out: executed: a permit signed by a test key passes at the block, and the same signature naming another owner reverts with INVALID_SIGNATURE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
