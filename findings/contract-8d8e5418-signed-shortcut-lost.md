---
id: contract-8d8e5418-signed-shortcut-lost
format: 2
title: DexTrust LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a liquidity holder moves its account to real code, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  code: bytecode
  code_url: https://etherscan.io/address/0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: name()(string)
  is: DexTrust LP
  says: the liquidity token is named DexTrust LP
  for:
  - what
- id: factory
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: factory()(address)
  is: '0xAcb9a2D78092e3e01fc5FaaC70C8Dd7050b13981'
  says: the pair was initialized by its factory
  for:
  - notes
- id: token0
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: token0()(address)
  is: '0xA9d2927d3a04309E008B6af6E2e282AE2952e7fD'
  says: token0 is ZIP
  for:
  - notes
- id: token1
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - notes
- id: zip-sym
  call: '0xa9d2927d3a04309e008b6af6e2e282ae2952e7fd'
  fn: symbol()(string)
  is: ZIP
  says: token0's symbol is ZIP
  for:
  - notes
- id: reserves
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '236383030394801153069262'
  - '42621268393701'
  - '1785877931'
  says: the pair has non-zero reserves
  for:
  - notes
- id: zip-bal
  call: '0xa9d2927d3a04309e008b6af6e2e282ae2952e7fd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  is: '236383030394801153069262'
  says: the pair holds 236,383.03 ZIP
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  is: '42621268393701'
  says: the pair holds 0.0000426 WETH
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: permit-sel
  selector: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - what
- id: sig-text
  bytecode: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  has: 44657854727573743a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text DexTrust: INVALID_SIGNATURE'
  for:
  - what
- id: permit-ok
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cd81696f238fbf7d00a261b228820f8aca874b20f88e00841e46606d7e9ccdd54535c790298e961588bb4d0a98839dc3b322c28c2ef479546faee1dace57a9540'
  is: 0x
  says: a permit signed by a test key for its own address (0xf39F…2266) passes at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  data: '0xd505accf000000000000000000000000f3d09c8a70a8ab48b6d6df478e0e6a4350096e73000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cd81696f238fbf7d00a261b228820f8aca874b20f88e00841e46606d7e9ccdd54535c790298e961588bb4d0a98839dc3b322c28c2ef479546faee1dace57a9540'
  reverts_with: 'DexTrust: INVALID_SIGNATURE'
  says: 'the same signature naming another owner reverts: permit requires the recovered address to be the named
    owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1000
  from: '0xf3d09c8a70a8ab48b6d6df478e0e6a4350096e73'
  is: true
  says: the holder can call approve itself with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask signers through final ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not ask signers through legacy ERC-1271
  for:
  - notes
- id: no-pause
  selector: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: paused()
  absent: true
  says: the code has no paused flag getter
  for:
  - what
- id: all-gas
  bytecode: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL is preceded by GAS, so it forwards all remaining gas
  for:
  - notes
- id: supply
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: totalSupply()(uint256)
  is: '3162277660168379331'
  says: total liquidity token supply at the block
  for:
  - evidence-2
  - what
- id: holder-bal
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3d09c8a70a8ab48b6d6df478e0e6a4350096e73'
  is: '3162277660168378331'
  says: 0xf3d0…6e73 holds all of the supply but 1,000 base units
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000 minimum liquidity is at address zero
  for:
  - evidence-2
  - what
- id: holder-code
  code: '0xf3d09c8a70a8ab48b6d6df478e0e6a4350096e73'
  is: empty
  says: the holder's account has no code
  for:
  - evidence-2
  - what
- id: holder-nonce
  nonce: '0xf3d09c8a70a8ab48b6d6df478e0e6a4350096e73'
  is: 276
  says: the holder's key has sent 276 transactions
  for:
  - notes
- id: holder-permits
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: nonces(address)(uint256)
  args:
  - '0xf3d09c8a70a8ab48b6d6df478e0e6a4350096e73'
  is: '0'
  says: the holder has never used permit
  for:
  - notes
- id: burn-sim
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: burn(address)(uint256,uint256)
  args:
  - '0xf3d09c8a70a8ab48b6d6df478e0e6a4350096e73'
  override:
    '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b':
      stateDiff:
        '0xd62611f34f14b3c78a0ca90daa624b9e3a14c5650a3559c00f870ec028692757': '0x0000000000000000000000000000000000000000000000002be2aac7077d57db'
  is:
  - '236383030394801078318384'
  - '42621268393700'
  says: with the holder's liquidity tokens placed at the pair, burn pays nearly all reserves to the holder
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for a recovered account with real code, and still recovers an EIP-7702 delegation
  for:
  - what
- id: decimals
  call: '0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b'
  fn: decimals()(uint8)
  is: '18'
  says: the LP token has 18 decimals
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d8e5418, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified DexTrust LP pair: permit accepts only ECDSA, no ERC-1271; a holder whose account takes
    real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Refuter agreed; whose was cleared
    before refuting because value.usd is 0; after verification a decimals check was added.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show permit takes only the ecrecovered owner, approve from the code-less holder returns true, no 1271 or pause selector: path live"
  claims: "9e21420341ac64630e635409feb657a25c13f9848ba9228a3147fd7779641749"
related: []
---

## What happens

This DexTrust pair lets a liquidity holder approve a spender by a signed permit or by calling approve. Permit has no pause and is live: an account with no code holds all liquidity tokens but 1,000 base units. If it moves to real code, permit fails for it; approve and EIP-7702 delegations still work.

## Evidence

- [permit](https://etherscan.io/address/0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b#code) passes only when ecrecover returns the named owner; approve sets the caller's own allowance.
- Of the [pair's](https://etherscan.io/token/0x8d8e541895bb4651cc4e0cb735c87b3ff6035f3b#balances) 3.16 liquidity tokens, all but 1,000 base units sit at one account with no code.

## Reviewer notes

### Mechanism

The code is unverified; it is a Uniswap V2 style pair (name DexTrust LP, factory 0xAcb9…3981, token0 ZIP 0xA9d2…e7fD, token1 WETH). permit (selector 0xd505accf) recovers the EIP-712 signer with ecrecover and reverts with 'DexTrust: INVALID_SIGNATURE' unless it equals the owner argument: a permit signed by a test key for its own address passes at the block, and the same signature naming another owner reverts with that text. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit fails for it; an EIP-7702 delegation still recovers. approve called by the holder returns true with no signature. The code has no ERC-1271 selector, no pause and no paused selector, so the only guard on permit is each call's deadline and nonce. At the block, of 3,162,277,660,168,379,331 base units of supply, 3,162,277,660,168,378,331 are at 0xf3d0…6e73, an account with no code and nonce 276 whose permit nonce is 0, and 1,000 at address zero. The pair holds 236,383.03 ZIP and 0.0000426 WETH; burning the holder's liquidity tokens (a call with them placed at the pair) pays out nearly all of both to the holder, so the reserves are the holder's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: breaking by itself: no replay exists for this code; the recovery's STATICCALL takes all remaining gas (GAS right before STATICCALL), and the test permit passes today.
- Ruled out: unused implementation: the pair is initialized by its factory, has non-zero reserves and a liquidity holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
