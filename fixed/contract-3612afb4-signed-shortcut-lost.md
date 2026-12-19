---
id: contract-3612afb4-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  code: bytecode
  code_url: https://etherscan.io/address/0x3612afb4212ff467deb324c970146efaf369b1f3#code
  copies: 5
  family: b834711bdaa7c7b065213a3afb0ebb74
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  has: 4051602081039080840390855afa15801561297e
  says: permit calls the ecrecover precompile with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  bytecode: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with ''UniswapV2: INVALID_SIGNATURE'' unless the recovered address is nonzero and equals
    the owner argument'
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  has: 5b60006112ac338484613358
  says: approve calls the internal approve routine with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: pair-swap
  selector: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: swap(uint256,uint256,address,bytes)
  says: the code is a pair with a swap function
  for:
  - what
- id: token0
  call: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: token0()(address)
  is: '0xB1f66997A5760428D3a87D68b90BfE0aE64121cC'
  says: the pair's first token is set, so the pair is initialized
  for:
  - notes
- id: token1
  call: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's second token is WETH
  for:
  - what
- id: supply-total
  call: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: totalSupply()(uint256)
  is: '2327522287756800'
  says: the LP token's total supply is 2,327,522,287,756,800 units
  for:
  - what
- id: supply-zero
  call: '0x3612afb4212ff467deb324c970146efaf369b1f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 units, the minimum liquidity, sit at the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Supply beyond the minimum; holders unknown, whose empty. The refuter''s only open point
    was the $0 holding, which it could not re-read from the cache-only gateway; value.usd is the tool''s header
    fact and the card makes no holdings claim. Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; supply beyond the minimum read; holders unknown, whose empty"
  claims: "fd3842ab6711e363fba95f3f483b748e144287aaad67021380303c77ac16f4fc"
related: []
---

## What happens

This WETH pair's LP token lets a holder approve a spender by ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit only; approve still works, as does an EIP-7702 delegation. Its LP supply exceeds the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x3612afb4212ff467deb324c970146efaf369b1f3#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x3612afb4212ff467deb324c970146efaf369b1f3#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair code (swap, getReserves, token0/token1, mint, burn, skim, sync) with extra selectors swapFee, withdrawFee, withdrawFeeTo, desiredLiquidity. permit (0xd505accf, entry 0x089d, body 0x2765) requires deadline >= timestamp ('UniswapV2: EXPIRED'), builds the EIP-712 digest from the DOMAIN_SEPARATOR in slot 3, the permit typehash and nonces (slot 4, incremented), calls precompile 0x01 with all remaining gas (GAS STATICCALL at 0x296c), and requires recovered != 0 and recovered == owner ('UniswapV2: INVALID_SIGNATURE', 0x29ba-0x29f1), then calls _approve(owner, spender, value) at 0x3358. approve (0x095ea7b3, body 0x129f) calls the same _approve with CALLER as owner. No isValidSignature selector (final or legacy) is in the code, so a holder with real code has no signed path; the direct approve stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: fixed gas to the precompile: the recovery forwards GAS (bytecode 0x296c: GAS STATICCALL), so no gas finding.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a second recovery: the dossier's scan counts one ecrecover site (n_ec 1, complete) and the code has one call to 0x01 (permit).
- Ruled out: a proxy or delegated code: the scan counts no delegatecall; the tool read upgradeable no.
- Ruled out: withdrawFee/withdrawFeeTo/migrator: fee and factory paths that need no signature; not part of the signed path and not judged here.
- Ruled out: copies: the code family has 5 addresses (richest per the scan 0x4b100a599fa817a5548a524f5a44656f7e5a510a); this card covers this address only.
- Ruled out: the name string 'SushiSwap LP Token' is in the code, but the code carries selectors beyond a plain SushiSwap pair; no project is named, and no factory getPair was read.

### Questions

- Who holds the LP supply beyond the zero address's 1,000-unit minimum (needs Transfer logs; settles whose)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
