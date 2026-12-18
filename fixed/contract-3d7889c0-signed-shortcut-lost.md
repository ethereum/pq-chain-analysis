---
id: contract-3d7889c0-signed-shortcut-lost
format: 2
title: Liquidity token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d7889c00db0169f502d43addf7aee1d4dd7ff08#code
  copies: 3
  family: 6aab9d0c91032a615de32d44e38b2ed0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit before your account takes real code.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - justification
  - what
- id: approve-fn
  selector: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: swap-fn
  selector: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: swap(uint256,uint256,address,bytes)
  says: the code has a Uniswap V2-style pair's swap
  for:
  - what
- id: typehash
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - evidence-1
- id: recover
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 855afa15
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 811615801590611af25750886001600160a01b0316816001600160a01b0316145b611b4357
  says: the recovered address must be non-zero and equal the owner before the internal approve runs
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a failed match reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve-body
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 5b6000610c2733848461214156
  says: approve passes the caller as owner to the same internal approve that permit uses
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: token0
  call: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: token0()(address)
  is: '0x7f39C581F595B53c5cb19bD0b3f8dA6c935E2Ca0'
  says: 'the pair''s first token is wstETH: the pair was initialized'
  for:
  - what
- id: token1
  call: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's second token is WETH
  for:
  - what
- id: supply
  call: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the liquidity token's whole supply is 1,000 base units, the minimum a Uniswap V2-style pair locks on its
    first mint
  for:
  - what
- id: burnt
  call: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 'all 1,000 units sit at the zero address: no account holds a balance that permit could approve'
  for:
  - what
- id: approve-direct
  call: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
- id: code-here-notes
  code: '0x3d7889c00db0169f502d43addf7aee1d4dd7ff08'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d7889c0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. Refuter agreed. Reader added a code check so the reviewer notes are backed; card check ran on the final
    text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "5d46cd4ee0181a40470b21fca191cc18619eeb7cb525c2736b98bd8651a0cbbd"
related: []
---

## What happens

This wstETH/WETH pool's liquidity token lets a holder approve a spender by signed permit or by direct approve. Its only LP supply is the 1,000-unit minimum locked at the zero address, so permit is dormant. A holder whose account takes real code would lose permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x3d7889c00db0169f502d43addf7aee1d4dd7ff08#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3d7889c00db0169f502d43addf7aee1d4dd7ff08#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode: a Uniswap V2-style pair with extra blacklist functions. permit (0xd505accf) checks the deadline (UniswapV2: EXPIRED), increments nonces[owner] (mapping at slot 4), hashes the standard permit typehash 0x6e71edae..., prefixes 0x1901 and the domain separator (slot 3), and STATICCALLs address 1 with all remaining gas (pc 0x1aab). It requires the result to be non-zero and equal to the owner argument (pc 0x1ad2-0x1af6), else reverts UniswapV2: INVALID_SIGNATURE, then jumps to the internal approve at 0x2141, which writes allowance (mapping at slot 2) and logs Approval. approve (0x095ea7b3, body at 0x0c1a) calls the same 0x2141 with CALLER as owner. Neither ERC-1271 selector is in the code. mint (0x6a627842, body 0x10c9) has only the reentrancy lock (slot 16) and no caller check, so new liquidity would create holders again. setSenderBlacklist, setOriginBlacklist and setReentrancyGuard require CALLER == factory().feeToSetter() (STATICCALL at 0x0c88, revert UniswapV2: FORBIDDEN); the blacklists (slots 10 and 11, keyed by tx.origin and caller) gate the pair's outgoing token transfers (0x1ced), not approve or permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: another signed function: the only recovery is the one in permit; the other STATICCALLs read the factory's feeToSetter and the pair tokens' balances.
- Ruled out: a fixed gas amount for the recovery: permit passes GAS to the precompile (pc 0x1aaa), so the EIP-8151 price rise breaks nothing by itself.
- Ruled out: a rated issue from the extra functions: the blacklist and reentrancy setters are gated on the factory's feeToSetter and recover no signature; they touch the pair's token transfers, not approvals.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL; the scaffold reads it as not upgradeable.
- Ruled out: a path closed for good: mint has no caller check in the bytecode, so new liquidity would reopen permit for its holders.
- Ruled out: that this is Uniswap's own pair: not checked against Uniswap's factory, so the card does not call it Uniswap's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
