---
id: luminapair-33a57722-signed-shortcut-lost
format: 2
title: 'Empty LUMINA/USDT pair: LP holders moving to real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve sets the same allowance, and
  no LP token exists.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  name: LUMINAPair
  code: verified
  code_url: https://etherscan.io/address/0x33a57722786ea92b35e237141e4aa1d4f140bc83#code
  copies: 3
  family: 72bb87191b92f728c316ae09e9ad005e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Once the pool gets liquidity, tell LP holders that permit stops when their account takes real code and that
  approve keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  line: 192
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  lines:
  - 192
  - 194
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''LUMINA : INVALID_SIGNATURE'');'
  says: permit reverts unless the recovered address is non-zero and is the owner named in the call, then sets that
    owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  line: 184
  has: 'require(deadline >= block.timestamp, ''LUMINA : EXPIRED'');'
  says: permit's only other guard is the deadline
  for:
  - notes
- id: approve
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  lines:
  - 165
  - 168
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  has: 855afa
  says: 'the code holds DUP6 GAS STATICCALL: the precompile call is sent all remaining gas'
  for:
  - notes
- id: permit-live
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  data: '0xd505accf0000000000000000000000007cef1ef68832d0f5677357facfdfd9bea87fcb33000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ce4fb972895c20ccde205f8bcf179d759a6b515ea98052912406fe4c2fac2cef41e36aaa98148cdf465adeb7fc8776a1ba2d96c6dbc0444926185334a59d656b8'
  is: 0x
  says: 'a permit correctly signed by a fresh key (owner 0x7cef1ef6) succeeds at the block: the signed path is open'
  for:
  - what
- id: fresh-code
  code: '0x7cef1ef68832d0f5677357facfdfd9bea87fcb33'
  is: empty
  says: the fresh signer of that permit has no code at the block
  for:
  - notes
- id: zero-revert
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'LUMINA : INVALID_SIGNATURE'
  says: 'a permit whose signature recovers nothing (r = 0) reverts with ''LUMINA : INVALID_SIGNATURE'' at the block'
  for:
  - action
  - evidence-1
  - what
- id: pair
  call: '0x3b4ee4c76b04fef6c5061c339cefde9c88a81591'
  fn: getPair(address,address)(address)
  args:
  - '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x33A57722786EA92b35e237141e4Aa1D4F140bC83'
  says: the factory 0x3b4ee4c7 lists this address as its LUMINA/USDT pair
  for:
  - what
- id: factory
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: factory()(address)
  is: '0x3B4eE4C76b04FeF6c5061C339CefDe9C88a81591'
  says: the pair's factory is 0x3b4ee4c7
  for:
  - notes
- id: token0
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: token0()(address)
  is: '0x6428ca3826f67d71B6cAeDeFba58d6f7ad1eeF51'
  says: token0 is the LUMINA token
  for:
  - what
- id: token1
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: lumina-symbol
  call: '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51'
  fn: symbol()(string)
  is: LUMINA
  says: token0's symbol is LUMINA
  for:
  - notes
- id: supply
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP token exists
  for:
  - justification
  - what
- id: reserves
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '0'
  - '0'
  - '0'
  says: reserves and the last-update time are zero
  for:
  - evidence-3
  - what
- id: update-src
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  lines:
  - 327
  - 329
  has: blockTimestampLast = blockTimestamp;
  says: _update writes the reserves and the current block time
  for:
  - evidence-3
  - what
- id: mint-update
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  line: 373
  has: _update(balance0, balance1, _reserve0, _reserve1);
  says: mint calls _update
  for:
  - evidence-3
  - what
- id: burn-update
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  line: 398
  has: _update(balance0, balance1, _reserve0, _reserve1);
  says: burn calls _update
  for:
  - evidence-3
  - what
- id: swap-update
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  line: 430
  has: _update(balance0, balance1, _reserve0, _reserve1);
  says: swap calls _update
  for:
  - evidence-3
  - what
- id: sync-update
  source: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  file: LUMINAPair.sol
  lines:
  - 443
  - 444
  has: _update(IERC20(token0).balanceOf(address(this)), IERC20(token1).balanceOf(address(this)), reserve0, reserve1);
  says: sync calls _update
  for:
  - evidence-3
  - what
- id: mint-now
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: ds-math-sub-underflow
  says: mint reverts at the block with nothing deposited
  for:
  - notes
- id: mint-sim
  call: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  override:
    '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51':
      stateDiff:
        '0x7feef8364a8e02eb8d727cda757882b24d05dd54552b51172e9442dae00737ca': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xc1b42ddf8541543353a707ee0742ad731d9821f0ddfc37e3365a2524f242a8d0': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: '0x00000000000000000000000000000000000000000000000000001cc2c05db86b'
  says: 'with 1,000 LUMINA and 1 USDT credited to the pair, mint issues LP tokens: the pool can start'
  for:
  - action
- id: lumina-supply
  call: '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51'
  fn: totalSupply()(uint256)
  is: '0'
  says: LUMINA has no supply
  for:
  - what
- id: lumina-owner
  call: '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51'
  fn: owner()(address)
  is: '0x6d3F4735B2bbaE6da316609345c7a4d745B6ba2E'
  says: LUMINA's owner is 0x6d3f4735
  for:
  - what
- id: owner-mint
  call: '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51'
  fn: mint(uint256)(bool)
  args:
  - '1000'
  from: '0x6d3F4735B2bbaE6da316609345c7a4d745B6ba2E'
  is: 'true'
  says: a mint from LUMINA's owner succeeds at the block
  for:
  - what
- id: other-mint
  call: '0x6428ca3826f67d71b6caedefba58d6f7ad1eef51'
  fn: mint(uint256)(bool)
  args:
  - '1000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: a mint from any other address reverts
  for:
  - what
- id: owner-code
  code: '0x6d3f4735b2bbae6da316609345c7a4d745b6ba2e'
  is: empty
  says: LUMINA's owner is an account without code
  for:
  - notes
- id: owner-nonce-before
  nonce: '0x6d3f4735b2bbae6da316609345c7a4d745b6ba2e'
  is: 5
  at: 25679643
  says: LUMINA's owner had sent 5 transactions by block 25,679,643
  for:
  - notes
- id: owner-nonce-last
  nonce: '0x6d3f4735b2bbae6da316609345c7a4d745b6ba2e'
  is: 6
  at: 25679644
  says: its 6th transaction is in block 25,679,644
  for:
  - notes
- id: owner-nonce-now
  nonce: '0x6d3f4735b2bbae6da316609345c7a4d745b6ba2e'
  is: 6
  says: still 6 at the block
  for:
  - notes
- id: deploy-before
  code: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  is: empty
  at: 23497141
  says: no code at this address at block 23,497,141
  for:
  - notes
- id: deploy-after
  code: '0x33a57722786ea92b35e237141e4aa1d4f140bc83'
  is: contract
  at: 23497142
  says: the pair has code at block 23,497,142
  for:
  - notes
- id: copy-1
  call: '0x3b4ee4c76b04fef6c5061c339cefde9c88a81591'
  fn: allPairs(uint256)(address)
  args:
  - '0'
  is: '0xA5F444D7D70b9a1F7aC6C0FA1A749179Ed18Ebf7'
  says: the factory's first pair is 0xa5f444d7
  for:
  - notes
- id: copy-1-supply
  call: '0xa5f444d7d70b9a1f7ac6c0fa1a749179ed18ebf7'
  fn: totalSupply()(uint256)
  is: '0'
  says: 0xa5f444d7 has no LP supply
  for:
  - notes
- id: copy-2
  call: '0x3b4ee4c76b04fef6c5061c339cefde9c88a81591'
  fn: allPairs(uint256)(address)
  args:
  - '2'
  is: '0xC154106742aB0e2a24581772Cb9373C3Eca7614F'
  says: the factory's third pair is 0xc1541067
  for:
  - notes
- id: copy-2-supply
  call: '0xc154106742ab0e2a24581772cb9373c3eca7614f'
  fn: totalSupply()(uint256)
  is: '0'
  says: 0xc1541067 has no LP supply
  for:
  - notes
- id: pairs-count
  call: '0x3b4ee4c76b04fef6c5061c339cefde9c88a81591'
  fn: allPairsLength()(uint256)
  is: '3'
  says: the factory has created three pairs
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-33a57722, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LUMINA/USDT pair 0x33a5 (factory 0x3b4e): permit checks ecrecover against the holder (no ERC-1271);
    approve gives the same allowance; a fresh-key permit passes. Dormant: no LP supply and reserves never set (last-update
    time zero); LUMINA has no supply but its owner (live EOA) can mint, so the pool can start. whose empty. LOW
    -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish live ECDSA-only permit, surviving approve, zero LP supply and reserves, and owner-enabled minting; no duplicate covers this address."
  claims: "24d92b170a776fc7e8f4e39e13108bf918e7143accd83deb4b01a458e2227121"
related: []
---

## What happens

This LUMINA/USDT pool lets an LP holder approve a spender by a signed permit or by calling approve. It has never held reserves and no LP token exists; LUMINA has no supply yet, and its owner can mint it. A holder whose account takes real code would lose permit only.

## Evidence

- [permit](https://etherscan.io/address/0x33a57722786ea92b35e237141e4aa1d4f140bc83#code) recovers the signer with ecrecover and requires a non-zero match with the owner named in the call; no ERC-1271 check.
- [approve](https://etherscan.io/address/0x33a57722786ea92b35e237141e4aa1d4f140bc83#code) sets the caller's own allowance with no signature.
- [getReserves](https://etherscan.io/address/0x33a57722786ea92b35e237141e4aa1d4f140bc83#readContract) returns zero reserves and a zero last-update time, which every mint, burn, swap or sync writes.

## Reviewer notes

### Mechanism

permit (lines 183-196) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 192) and requires it to be non-zero and equal to the owner named in the call (line 193), then sets the allowance. Under EIP-8151 an owner whose account has real code recovers to zero, so its permit reverts with 'LUMINA : INVALID_SIGNATURE'; an EIP-7702 delegation still recovers. approve (lines 165-168) sets the caller's own allowance with no signature. A permit signed by a fresh key without code succeeds at the block, so the path is open. State at the block: the LUMINA/USDT factory 0x3b4ee4c7 lists this pair, created at block 23,497,142 with token0 LUMINA (0x6428ca38) and token1 USDT. Its LP supply is zero and getReserves returns zeros, including the last-update time that _update writes on every mint, burn, swap and sync (line 329): the pool has never held reserves. mint reverts today with nothing deposited; with 1,000 LUMINA and 1 USDT at the pair (a storage override) it mints LP tokens to the caller. LUMINA's supply is zero; its owner 0x6d3f4735, an account without code, can mint it (a call from any other address reverts with 'Ownable: caller is not the owner'). That owner's nonce went from 5 to 6 at block 25,679,644 and is still 6 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code, and permit has none (lines 183-196).
- Ruled out: a gas amount fixed in the code: the precompile call takes GAS right before STATICCALL (DUP6 GAS STATICCALL), so it gets all remaining gas.
- Ruled out: a closed path: permit's only guard besides the signature is the deadline (line 184); a fresh key's permit succeeds at the block, and the pool can start once LUMINA's owner mints and someone deposits both tokens.
- Ruled out: an unused implementation: the address is no proxy target; the factory created and initialized it as its own pair (getPair returns it).
- Ruled out: other copies: the same factory's two other pairs, 0xa5f444d7 (LUMINA/WETH) and 0xc1541067 (WETH/USDT), run the same code and also have zero LP supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
