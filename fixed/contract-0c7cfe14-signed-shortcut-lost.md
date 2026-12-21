---
id: contract-0c7cfe14-signed-shortcut-lost
format: 2
title: Tavittswap pool share permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62#code
  copies: 3
  family: 12a786a6fd85ed10c346f17cf43b0a4a
  upgradeable: 'no'
value:
  usd: 119
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell share holders to approve directly with approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  fn: name()(string)
  is: Tavittswap V1
  says: the pool names itself Tavittswap V1
  for:
  - what
- id: token0
  call: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: one side of the pool is WETH
  for:
  - what
- id: permit
  selector: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  has: 5461766974747377617056313a20494e56414c49445f5349474e4154555245
  says: 'the code rejects a signature that does not recover the owner with TavittswapV1: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62'
  absent: true
  says: the code has no ERC-1271 isValidSignature
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c7cfe14-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code of a Uniswap V2 style pair (name Tavittswap V1, token0 WETH). permit (0xd505accf)
    recovers the signer of the EIP-712 permit hash (PERMIT_TYPEHASH is the standard one) and reverts with TavittswapV1:
    INVALID_SIGNATURE unless it is the owner named in the call. approve (0x095ea7b3) sets the same allowance by
    a direct call from the holder. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author
    found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks back the claims: a Tavittswap V1 WETH pair with permit, approve, the INVALID_SIGNATURE revert and no ERC-1271. A signed path lost only by migrating, with a direct approve beside it, is PQ-19, an INFORMATIONAL migration notice with liveness impact."
  claims: "9aba1c5a523da9a055b4d19408be2259552de8859542555f98761474f15c0ef2"
related: []
---

## What happens

This Tavittswap V1 pool pairs WETH with another token and issues pool shares with a signed permit approval. A holder whose account takes real code can no longer approve by signature; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- The [pool's code](https://etherscan.io/address/0x0c7cfe149f2807f8a4d56ca50f6f1b3e94521a62#code) has permit, which rejects a bad signature with "TavittswapV1: INVALID_SIGNATURE", beside approve.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name Tavittswap V1, token0 WETH). permit (0xd505accf) recovers the signer of the EIP-712 permit hash (PERMIT_TYPEHASH is the standard one) and reverts with TavittswapV1: INVALID_SIGNATURE unless it is the owner named in the call. approve (0x095ea7b3) sets the same allowance by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas for the recovery: the scan records no constant gas for its one recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
