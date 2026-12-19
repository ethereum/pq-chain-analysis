---
id: contract-35dfcc8e-signed-shortcut-lost
format: 2
title: MDAO-LP holders whose accounts take real code lose permit; approve still works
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
  address: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  code: bytecode
  code_url: https://etherscan.io/address/0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell MDAO-LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: name()(string)
  is: MetaverseDAO LPs
  says: the token's name is MetaverseDAO LPs
  for:
  - what
- id: symbol
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: symbol()(string)
  is: MDAO-LP
  says: the token's symbol is MDAO-LP
  for:
  - what
- id: token0
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: token0()(address)
  is: '0x353e41e66f58ce91d07d778520685473f38a7125'
  says: token0 is MDAO
  for:
  - what
- id: token1
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: totalSupply()(uint256)
  is: '47192372265017574553'
  says: '47.19 MDAO-LP are in supply: the pool is in use here'
  for:
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  is: '10000000000000000'
  says: the pool holds 0.01 WETH
  for:
  - what
  - whose
- id: mdao
  call: '0x353e41e66f58ce91d07d778520685473f38a7125'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  is: '222712000000000000000000'
  says: the pool holds 222,712 MDAO
  for:
  - what
  - whose
- id: burn-fn
  selector: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: burn(address)
  says: the pool has burn, which returns the reserves to liquidity providers
  for:
  - whose
- id: permit-fn
  selector: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: sig-err
  bytecode: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  has: 50616e63616b653a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason Pancake: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b9b19c4b718df6f2f8a2c65d7171ece6fb48143057ace0ae0b5e233600a82e54e316e73929a25f01d1af2d420003d46b01f3d4306b8a52609b459fc56103a8ecc'
  is: 0x
  says: a permit signed with ECDSA by the key of 0x7e5f4552 for its own tokens is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
  data: '0xd505accf000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b9b19c4b718df6f2f8a2c65d7171ece6fb48143057ace0ae0b5e233600a82e54e316e73929a25f01d1af2d420003d46b01f3d4306b8a52609b459fc56103a8ecc'
  reverts_with: 'Pancake: INVALID_SIGNATURE'
  says: 'the same signature with a contract (WETH) as owner is refused: the recovered address must be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef'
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
- who: r46-35dfcc8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaverseDAO LP pair (unverified Pancake-style): permit is ECDSA-only, approve direct. PQ-19,
    INFORMATIONAL from LOW; bytecode, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit compares ecrecover with owner, no 1271 selectors; test permit ok for EOA, reverts for a contract owner; approve ok"
  claims: "2d91192acf37049a4870d74d05ac20555f9ed8812becebd34ceec88c664869af"
related: []
---

## What happens

The MetaverseDAO LPs (MDAO-LP) pool holds MDAO and WETH for its liquidity providers and lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef#code) accepts a signature only when the recovered address is the holder, and the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x35dfcc8e337c0ad6247dec561b3bd74e9faa08ef#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork with Pancake revert strings: token0 MDAO (0x353e41e6), token1 WETH, factory 0x4427be36. permit (selector d505accf) checks the deadline, builds the EIP-712 digest with the stored domain separator and the holder's nonce, recovers the signer through a static call that forwards all remaining gas, and reverts with 'Pancake: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner argument; then it sets the allowance. A simulated permit signed by a test key for its own address succeeds at the block; the same signature with a contract (WETH) as owner reverts with that message. approve (095ea7b3) sets msg.sender's allowance and returns true. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so its permits revert; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount on the recovery: the static call in the permit path forwards GAS (bytes 0190855afa158015).
- Ruled out: an unused address: totalSupply is 47.19 MDAO-LP and the pool holds 222,712 MDAO and 0.01 WETH at the block; it is dormant (no calls in the 90 days to the block; reserves last updated at timestamp 1671061163, December 2022), but nothing is paused and holders can still approve, permit or burn.
- Ruled out: copies: the study's family counts only this address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
