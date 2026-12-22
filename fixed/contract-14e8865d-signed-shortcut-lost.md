---
id: contract-14e8865d-signed-shortcut-lost
format: 2
title: PANA-V1 pool token holders whose accounts take real code lose permit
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
  address: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  code: bytecode
  code_url: https://etherscan.io/address/0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae#code
  copies: 3
  family: 2f6042d9e4ede86baafa953369a3bd14
  upgradeable: 'no'
  admin: '0x4e7c528f779ba863659520f3b8997e0e3ed480a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool token holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: name()(string)
  is: Panaromaswap V1
  says: the pool token's name is Panaromaswap V1
  for:
  - what
- id: token0
  call: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: token0 is DAI
  for:
  - what
- id: token1
  call: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: permit-fn
  selector: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: recover-cmp
  bytecode: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  has: 73ffffffffffffffffffffffffffffffffffffffff811615801590611f3c57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  has: 50616e61726f6d617377617056313a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with PanaromaswapV1: INVALID_SIGNATURE when the check fails'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shift
  bytecode: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the pool token's supply is 1,000 base units
  for:
  - what
- id: zero-bal
  call: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the whole supply
  for:
  - what
- id: permit-tx
  tx: '0xbee2f6147f3e0bac80d6410e26f775125d05052201cb5874f5d14fdc54916e7e'
  to: '0x05BF8478F80DA49e80A6fC3C81152cdC803b0D45'
  ok: true
  says: a liquidity removal with permit succeeded through the router
  for:
  - evidence-2
- id: nonce-used
  call: '0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae'
  fn: nonces(address)(uint256)
  args:
  - '0xb7cd4c024b5a369758c984c1a2b455eaf8e53c87'
  is: '1'
  says: 'that sender''s permit nonce at this pool token is 1: one permit was accepted'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14e8865d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Panaromaswap V1 DAI/WETH pool token (unverified Uniswap V2 fork): permit forwards all gas to ecrecover
    and requires the recovered owner, no ERC-1271 or code-size path; a direct approve works. PQ-19, INFORMATIONAL;
    a candidate on bytecode evidence. The pair holds only dust and all supply sits at the zero address. Kept; the
    refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode requires the ecrecover result non-zero and equal to owner, no 1271 selector in any form; approve stays; cited tx is removeLiquidityWithPermit emitting this pair's Approval"
  claims: "e7559a33a3e2a64a06aa87d506fe772cb76ba50ebb6ebb8b45b52796cf3f40d4"
related: []
---

## What happens

The Panaromaswap V1 DAI/WETH pool token lets a holder approve a spender by ECDSA-signed permit or by direct approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. All 1,000 units of supply sit at the zero address, so no holder has any today.

## Evidence

- [permit](https://etherscan.io/address/0x14e8865d1734de5ecc56a8b60ff188b19a2ebcae#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [A 2023 liquidity removal](https://etherscan.io/tx/0xbee2f6147f3e0bac80d6410e26f775125d05052201cb5874f5d14fdc54916e7e) used a signed permit for this pool token.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair fork (pool token PANA-V1, DAI/WETH). permit (selector d505accf) builds an EIP-712 digest from the Uniswap V2 permit typehash, calls the ecrecover precompile with all remaining gas (GAS then STATICCALL at 0x1eaf), then requires the recovered address to be non-zero and equal to the owner argument (bytecode at 0x1eed-0x1f3c), else reverts with 'PanaromaswapV1: INVALID_SIGNATURE'. approve (095ea7b3) sets the caller's own allowance without a signature. Under EIP-8151 recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e, its shifted form 0b135d3f, nor the legacy 20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x1eb0 is preceded by GAS, so all gas is forwarded.
- Ruled out: an unused address: the pair has reserves (40,793 DAI base units and 25 WETH wei) and a permit was used through a router in block 17,563,040; the 2 other addresses running this code are not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
