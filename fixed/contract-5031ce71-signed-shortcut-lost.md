---
id: contract-5031ce71-signed-shortcut-lost
format: 2
title: AGF pool's LP token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost for holders with real code; approve by a direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  code: bytecode
  code_url: https://etherscan.io/address/0x5031ce71d8a7f69293a6f4853944c311aecb3965#code
  copies: 2
  family: 95962787aae98913171042a81e941731
  upgradeable: 'no'
value:
  usd: 27
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  fn: approve(address,uint256)
  says: the LP token has approve by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nobyte1271
  selector: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  absent: true
  says: no ERC-1271 call in the code
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
- id: sigerr
  bytecode: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  has: 4147463a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with AGF: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 permit type hash
  for:
  - evidence-1
  - what
- id: t0
  call: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x5031ce71d8a7f69293a6f4853944c311aecb3965'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5031ce71-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style pair (name AGF-LP, symbol AGF LPs) of WETH and USDT. Its LP token
    has permit (selector 0xd505accf) with the EIP-2612 permit type hash; the bytecode reverts with AGF: INVALID_SIGNATURE
    when the recovered address does not match, as in the Uniswap V2 pair it copies. approve (0x095ea7b3) gives the
    same allowance by a direct call from the holder. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence,
    as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check (permit, approve, EIP-2612 typehash, AGF: INVALID_SIGNATURE, WETH/USDT pair); PQ-19 INFORMATIONAL migration-notice with a direct approve beside the permit fits the rules, and the 7702-keeps-working sentence matches them."
  claims: "7f294f673ca61499c66e2b0742fe789fceedbd8b1b1aca40b45549e9e6f45bb3"
related: []
---

## What happens

This WETH/USDT pool's LP token lets a holder approve a spender with a signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x5031ce71d8a7f69293a6f4853944c311aecb3965#code) has the permit function, its type hash and the error AGF: INVALID_SIGNATURE beside approve.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (name AGF-LP, symbol AGF LPs) of WETH and USDT. Its LP token has permit (selector 0xd505accf) with the EIP-2612 permit type hash; the bytecode reverts with AGF: INVALID_SIGNATURE when the recovered address does not match, as in the Uniswap V2 pair it copies. approve (0x095ea7b3) gives the same allowance by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a proxy or upgrade: the tool read no proxy and no admin.
- Ruled out: a fixed gas amount for the recovery: the scan found none (ec_gas_const empty).

### Questions

- Whether the recovery follows Uniswap V2's code exactly is read from bytecode and its error text, not verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
