---
id: contract-49c0b4b2-signed-shortcut-lost
format: 2
title: Liquidity providers whose accounts take real code lose permit on this pair
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a liquidity holder moves its account to real code, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  code: bytecode
  code_url: https://etherscan.io/address/0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7#code
  copies: 3
  family: 0a3a9589574b286286eb04c971e0c6d8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-cmp
  bytecode: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  has: 73ffffffffffffffffffffffffffffffffffffffff811615801590613aed57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b
  says: permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  has: 534352593a20494e56414c49445f5349474e4154555245
  says: 'the failed comparison reverts with SCRY: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-approve
  bytecode: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  has: 613b63898989614bbd56
  says: after the signature check permit calls the internal approve with owner, spender and value
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  has: 6116e2338484614bbd56
  says: approve calls the same internal approve with the caller as owner, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask signers through ERC-1271
  for:
  - notes
- id: lpname
  call: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: name()(string)
  is: ScurrySwap LP
  says: the liquidity token is named ScurrySwap LP
  for:
  - what
- id: token0
  call: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: token1
  call: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: totalSupply()(uint256)
  is: '1000'
  says: total liquidity token supply is 1,000 base units
  for:
  - evidence-2
  - what
- id: zero
  call: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 base units are at address zero
  for:
  - evidence-2
  - what
- id: mint-gate
  bytecode: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  has: 600e5460009073ffffffffffffffffffffffffffffffffffffffff1615806119315750600e5473ffffffffffffffffffffffffffffffffffffffff163314
  says: mint is open to anyone when slot 14 is empty, else only to the address in slot 14
  for:
  - notes
- id: router
  storage: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  slot: 14
  is: '0x000000000000000000000000a235e1518e978e5367624cddb12a084eef9f06b6'
  says: a router is set, so liquidity is added through it
  for:
  - notes
- id: router-factory
  call: '0xa235e1518e978e5367624cddb12a084eef9f06b6'
  fn: factory()(address)
  is: '0x7fe6a7729fB91e3C5C3Dbe82bE815B18660e8701'
  says: the router serves this pair's factory
  for:
  - notes
- id: factory
  call: '0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7'
  fn: factory()(address)
  is: '0x7fe6a7729fB91e3C5C3Dbe82bE815B18660e8701'
  says: the pair was initialized by its factory
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for a recovered account with real code, and still recovers an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49c0b4b2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ScurrySwap USDC/WETH pair: permit accepts only an ECDSA signature equal to the owner;
    approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode; only the minimum LP exists.
    Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: permit requires ecrecover == owner (no ERC-1271) then calls internal approve 0x4bbd; approve calls the same with CALLER; node shows supply 1,000 all at address zero."
  claims: "5086f92b6c1a61d1b962bd08ebf787329dff7e769c228dc3ed1313c802a793e3"
related: []
---

## What happens

This ScurrySwap USDC/WETH pair lets a liquidity token holder approve a spender by signed permit or by calling approve. Holders whose accounts take real code lose permit; approve and EIP-7702 delegations still work. Today its only liquidity tokens are 1,000 base units locked at address zero.

## Evidence

- [permit](https://etherscan.io/address/0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7#code) reverts unless ecrecover returns the named owner; approve sets the caller's own allowance.
- The [pair's](https://etherscan.io/token/0x49c0b4b2a6bb1c6e1901c8c11329a519aeccb0d7#balances) total supply is 1,000 base units, all held by address zero.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 fork (ScurrySwap LP, SCRY-LP). permit (selector 0xd505accf, body at 0x38a2) checks the deadline, increments nonces[owner], builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71...26c9, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x3a60), then requires a non-zero result equal to the owner argument (0x3a9e-0x3aec), else reverts 'SCRY: INVALID_SIGNATURE'; on success it jumps to the internal approve at 0x4bbd with (owner, spender, value). approve (0x16d5) calls the same internal 0x4bbd with CALLER, so a holder with code keeps the direct path. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code; an EIP-7702 delegation still recovers. At the block the pair's factory is 0x7fe6...8701, token0 USDC, token1 WETH, reserves 1 and 18,330,265 base units, totalSupply 1,000, all at address zero. mint (0x18f2) lets only the router stored in slot 14 add liquidity while one is set; slot 14 holds 0xa235...06b6, whose factory() is this pair's factory. So new holders can still appear through the router, and the notice applies to them.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the code holds no isValidSignature(bytes32,bytes) selector and permit compares the recovered address directly.
- Ruled out: breaking by itself: ecrecover gets all remaining gas (GAS before STATICCALL), no fixed gas amount; the dossier lists no replays.
- Ruled out: unused implementation: the pair is initialized (factory, token0, token1 set, 1,000 minimum liquidity minted) and is used on its own.
- Ruled out: path closed for good: mint stays open through the stored router, so new holders, and permit, can come back.
- Ruled out: the 2 other addresses running this code: their state differs and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
