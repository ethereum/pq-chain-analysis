---
id: contract-7342f2ec-signed-shortcut-lost
format: 2
title: 'Dormant pair: LP holders whose accounts take real code would lose permit'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  code: bytecode
  code_url: https://etherscan.io/address/0x7342f2eca03a976cb7be56e6685d372f2938fd5e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct call, not by a signed permit, from any LP holder account that takes real code.
evidence_level: bytecode
checks:
- id: name-const
  bytecode: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  has: 556e6973776170205632
  says: the code returns the constant name Uniswap V2, a Uniswap V2 pair fork
  for:
  - what
- id: permit-sel
  selector: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair's LP token has permit
  for:
  - what
- id: approve-sel
  selector: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: approve(address,uint256)
  says: the pair's LP token has a direct approve
  for:
  - action
  - what
- id: ecdsa
  bytecode: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  has: 60015afa15610df857
  says: permit calls the ecrecover precompile with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  has: 73ffffffffffffffffffffffffffffffffffffffff83161438
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a signature that does not recover to the owner reverts UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  selector: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is the 1,000-unit minimum liquidity
  for:
  - evidence-2
  - what
- id: burned
  call: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000-unit minimum sits at the zero address
  for:
  - evidence-2
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  is: '4'
  says: the pair holds 4 wei of WETH
  for:
  - notes
- id: code-here-notes
  code: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
- id: mint-sel
  selector: '0x7342f2eca03a976cb7be56e6685d372f2938fd5e'
  fn: mint(address)
  says: the pair keeps a mint function, through which liquidity can be added again
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7342f2ec, the row's refuter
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
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Reader added a selector check behind the reopening note; Refuter agreed;
    card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit requires ecrecover==owner with no 1271 and a direct approve works; supply 1000 at 0x0 shows dormant; mint-sel 0x6a627842 backs reopening"
  claims: "a82713563a86b4584b3f4dd67408b2692d3c3c74426ca39d0962e061e87cb261"
related: []
---

## What happens

This unverified Uniswap V2-style pair lets LP holders approve by an ECDSA permit or by approve. A holder whose account takes real code loses permit; approve and EIP-7702 delegations keep working. It is dormant: its only LP supply is the 1,000-unit minimum at the zero address, so no holder exists.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7342f2eca03a976cb7be56e6685d372f2938fd5e#code) reverts permit with UniswapV2: INVALID_SIGNATURE unless the ECDSA signer is the owner; no ERC-1271 selector.
- [The pair](https://etherscan.io/address/0x7342f2eca03a976cb7be56e6685d372f2938fd5e) has no LP supply beyond the 1,000-unit minimum, which sits at the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 pair fork (name() returns the constant 'Uniswap V2', revert texts 'UniswapV2: ...', symbol UNI-V2), with extra pure helpers getAmountOut(uint256,uint256,uint256) 0x054d50d4, getAmountIn 0x85f8c259 and 0x27ca0afc. permit (0xd505accf) checks the deadline (UniswapV2: EXPIRED), builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae..., STATICCALLs the ecrecover precompile with all remaining gas (pc 0x187c-0x1884: PUSH1 0x01 GAS STATICCALL), then requires recovered != 0 and recovered == owner (pc 0x18a4-0x18d3), else reverts UniswapV2: INVALID_SIGNATURE, then sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature (a call from 0x...dead returns true at the block). State at the block: totalSupply is 1,000 units and the zero address holds all 1,000 (the minimum liquidity), so no LP holder exists; the pair holds 4 wei of WETH. Anyone can still add liquidity through mint, so the notice applies again to whoever later holds LP tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and after the recovery permit only compares with the owner argument.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x187e), so the price change breaks nothing by itself.
- Ruled out: Uniswap's own pair: the runtime has helper selectors Uniswap's pair lacks (0x054d50d4, 0x85f8c259, 0x27ca0afc), so the card says Uniswap V2-style only.
- Ruled out: setting the row aside unreviewed: the pair holds 4 wei of WETH at the block, so it does not meet the 'nothing held' condition.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
