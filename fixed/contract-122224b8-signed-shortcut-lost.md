---
id: contract-122224b8-signed-shortcut-lost
format: 2
title: DimensionSwap pool permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  code: bytecode
  code_url: https://etherscan.io/address/0x122224b8b7d04e944d2c72d9e4b694838ec4e33b#code
  copies: 7
  family: 044719d62cb73b4b7e63c77cdd76a488
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers whose accounts take real code to approve with a direct call instead of permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: name()(string)
  is: DimensionSwap LP Token
  says: the liquidity token is named DimensionSwap LP Token
  for:
  - what
- id: t0
  call: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: token0()(address)
  is: '0x5b5a48d22Da47773716D750a91Bd7D53a91BD240'
  says: token0 is ODSC (OneDimensionSpaceCoin)
  for:
  - what
- id: t1
  call: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: token1()(address)
  is: '0xD398306cfA4540C83dcF4c6d1752a76504af00Cb'
  says: token1 is ZDSC (ZeroDimensionSpaceCoin)
  for:
  - what
- id: supply
  call: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: totalSupply()(uint256)
  is: '1630763098688788708'
  says: liquidity tokens are outstanding, held by liquidity providers
  for:
  - whose
- id: reserves
  call: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1904239015930806410'
  - '1453501834211498486'
  - '1608644239'
  says: the pool holds reserves of both tokens, last updated 2020-12-22
  for:
  - what
  - whose
- id: permit
  selector: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  has: 601f1981019281900390910190855afa
  says: the signature recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  has: 6001600160a01b0381161580159061169f5750886001600160a01b0316816001600160a01b031614
  says: permit requires the recovered address to be nonzero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through final ERC-1271
  for:
  - what
- id: no1271old
  bytecode: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - what
- id: badsig
  bytecode: '0x122224b8b7d04e944d2c72d9e4b694838ec4e33b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with UniswapV2: INVALID_SIGNATURE when the recovered address does not match'
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-122224b8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified DimensionSwap ODSC/ZDSC pair: permit accepts only a plain ECDSA signature equal to
    the owner; approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode; idle since
    2020-12-22. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has permit (0xd505accf) with all-gas ecrecover STATICCALL, nonzero/owner compare and INVALID_SIGNATURE revert, no ERC-1271, and a direct approve (0x095ea7b3)"
  claims: "293daad3092a62cb0d251e35cb95033b480697725104d270f2c6474bf072558e"
related: []
---

## What happens

This DimensionSwap pool of ODSC and ZDSC issues liquidity tokens that holders can approve with a signed permit; its reserves last changed in December 2020. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0x122224b8b7d04e944d2c72d9e4b694838ec4e33b#code) has permit, recovers the signer with all remaining gas, rejects a mismatch, and has approve.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2-style pair (name 'DimensionSwap LP Token', symbol ODSLP, factory 0x55da14f782445bdefc14c2ee5148a0102bbb92d4, token0 ODSC, token1 ZDSC). permit (0xd505accf) calls the ecrecover precompile by STATICCALL forwarding all remaining gas (GAS before STATICCALL), then requires the recovered address to be nonzero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the same allowance by a direct call from the holder. At the block, 1.63e18 liquidity tokens are outstanding and the reserves' last update is 2020-12-22 (blockTimestampLast 1608644239).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the code; the only revert on the signature is INVALID_SIGNATURE.
- Ruled out: fixed gas: the precompile call forwards all remaining gas, so the new price breaks nothing by itself.
- Ruled out: unused address: liquidity tokens are outstanding (totalSupply 1630763098688788708) and reserves are nonzero, though the pool has been idle since December 2020.
- Ruled out: the 6 other addresses running this code: not read; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
