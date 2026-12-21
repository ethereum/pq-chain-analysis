---
id: contract-9d2ebcc6-signed-shortcut-lost
format: 2
title: KLP holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c#code
  copies: 2
  family: 0f8256ddf9fbb45e925d9382e7011c5a
  upgradeable: 'no'
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell KLP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: name()(string)
  is: KobeSwap LP Token
  says: the token's name is KobeSwap LP Token
  for:
  - what
- id: symbol
  call: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: symbol()(string)
  is: KLP
  says: the token's symbol is KLP
  for:
  - what
- id: supply
  call: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: totalSupply()(uint256)
  is: '25366137652486519739'
  says: '25.37 KLP are in supply: the pool is in use here'
  for:
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  is: '6487711943196041'
  says: the pool holds 0.0065 WETH
  for:
  - what
  - whose
- id: kobe
  call: '0xcb4e8cafeda995da5cedfda5205bd5664a12b848'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  is: '106935608763332385845843'
  says: the pool holds 106,935.6 KOBE
  for:
  - what
  - whose
- id: burn-fn
  selector: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: burn(address)
  says: the pool has burn, which returns the reserves to liquidity providers
  for:
  - whose
- id: permit-fn
  selector: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: sig-err
  bytecode: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c35cb861c377f9eeccee5bf42321a91764c788130450a545acb95c51cf32cc0cb12fd871b93642ca16db903e55971710483a2895e88558f118cfb8411819d3f2c'
  is: 0x
  says: a permit signed with ECDSA by the key of 0x7e5f4552 for its own tokens is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  data: '0xd505accf000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c35cb861c377f9eeccee5bf42321a91764c788130450a545acb95c51cf32cc0cb12fd871b93642ca16db903e55971710483a2895e88558f118cfb8411819d3f2c'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature with a contract (WETH) as owner is refused: the recovered address must be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder's direct approve call succeeds without a signature
  for:
  - action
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
- who: r46-9d2ebcc6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KobeSwap LP pair: permit is ECDSA-only for the holder''s own key, no ERC-1271; direct approve
    does the same act. PQ-19, INFORMATIONAL from LOW; bytecode evidence, stays candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit compares ecrecover with owner and has no 1271 selectors; test permit ok for EOA, reverts for a contract owner; approve ok"
  claims: "4684496a1a217b635a543e7416e1a9ba6d10763053ff5bd032d792bc1e8cb544"
related: []
---

## What happens

The KobeSwap LP Token (KLP) pool holds WETH and KOBE for its liquidity providers and lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c#code) accepts a signature only when the recovered address is the holder, and the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9d2ebcc6d8b7d839ef60b199eb2673bb23f7300c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork (SushiSwap style, with a migrator hook): token0 WETH, token1 KOBE, factory 0x4da45e0b. permit (selector d505accf) checks the deadline, builds the EIP-712 digest with the stored domain separator and the holder's nonce, recovers the signer through a static call that forwards all remaining gas (no fixed gas amount), and reverts with 'UniswapV2: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner argument; then it sets the allowance. A simulated permit signed by a test key for its own address succeeds at the block; the same signature with a contract as owner reverts with that message. approve (095ea7b3) sets msg.sender's allowance and returns true. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so its permits revert; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount on the recovery: the only static call in the permit path forwards GAS (bytes 0190855afa158015 at offset 0x17ed).
- Ruled out: an unused address: totalSupply is 25.37 KLP and the pool holds 0.0065 WETH and 106,935 KOBE at the block.
- Ruled out: copies: the study's family counts 2 addresses with this code; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
