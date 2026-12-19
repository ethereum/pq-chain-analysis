---
id: contract-270601e4-signed-shortcut-lost
format: 2
title: WETH-USDT pair token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  code: bytecode
  code_url: https://etherscan.io/address/0x270601e42fa6a9075ca0c858a13512b113a8eb57#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - action
- id: ecdsa
  bytecode: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  has: 82805260015afa156105ca57
  says: permit STATICCALLs the ecrecover precompile with all gas and reverts if the call fails
  for:
  - evidence-1
  - what
- id: bad-sig
  bytecode: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  has: 8551169081151591826105c0575b50501561056257
  says: the recovered address must be nonzero, else permit jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  has: 5b149050388061054f56
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - what
- id: bad-sig-msg
  bytecode: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert text is UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: approve-direct
  bytecode: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  has: 60243590336129cb56
  says: approve passes msg.sender and the amount straight to the internal approve, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  fn: totalSupply()(uint256)
  is: '1000'
  says: total supply is the 1,000-unit minimum liquidity
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000-unit minimum
  for:
  - evidence-2
  - what
- id: token0
  call: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x270601e42fa6a9075ca0c858a13512b113a8eb57'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's WETH-USDT pair is another address, so this is not Uniswap's pair
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-270601e4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Not Uniswap''s pair (getPair). Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the minimum supply; getPair shows it is not Uniswap's"
  claims: "4d3675a1ccc5d5f6c324960ed2efcb208edd413a74512eb38f82e23b1035455a"
related: []
---

## What happens

This WETH-USDT pair token's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation still works, as does approve by a direct call. Its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x270601e42fa6a9075ca0c858a13512b113a8eb57#code) recovers the permit signature, requires it to equal the owner, else reverts INVALID_SIGNATURE.
- The [token's](https://etherscan.io/address/0x270601e42fa6a9075ca0c858a13512b113a8eb57#code) whole supply is the 1,000-unit minimum, held by the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode of a pair token with UniswapV2 revert strings. permit (0xd505accf) checks the deadline, bumps nonces[owner] (slot 4), hashes PERMIT_TYPEHASH 0x6e71edae... with the stored DOMAIN_SEPARATOR (slot 3; the constructor builds it with CHAINID and ADDRESS), prefixes 0x1901, STATICCALLs the ecrecover precompile with all gas (pc 0x524-0x52c, failure reverts), requires recovered != 0 (pc 0x52d-0x556) and recovered == owner (pc 0x5c0-0x5c1), else reverts 'UniswapV2: INVALID_SIGNATURE', then runs the internal approve (pc 0x29cb). approve (0x095ea7b3) calls the same internal approve for msg.sender with no guard. The constructor stores the constant 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f in slot 12, which factory() returns; it stores the deployer in slot 8 (fee setters 0x211d9a53, 0x77fc2b19 and the list setter 0x44d931c2, each capped at 10,000) and slot 11 (initialize). initialize emits a log with the PairCreated topic. The Uniswap V2 factory's getPair for its tokens (WETH, USDT) names another address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the bytecode has no 0x1626ba7e or 0x20c13b0b, and after the recovery permit compares only with the owner argument (pc 0x52d-0x5c1).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x526), so the price change breaks nothing by itself.
- Ruled out: Uniswap's own pair: factory() is a constant the constructor writes (slot 12, the Uniswap V2 factory address), but that factory's getPair(WETH, USDT) returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, not this address (check getpair).
- Ruled out: the fee and list setters and initialize: only the deployer stored in slots 8 and 11 can call them; none touches permit or approve.
- Ruled out: users today: totalSupply is 1,000 and balanceOf(0x0) is 1,000, the whole supply being the 1,000-unit minimum, so no holder can use permit or approve now; anyone could add liquidity later (mint) and become one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
