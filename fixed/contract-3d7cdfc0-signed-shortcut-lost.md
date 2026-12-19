---
id: contract-3d7cdfc0-signed-shortcut-lost
format: 2
title: Pool share holders lose signed approvals once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approval breaks after a holder moves to real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e#code
  copies: 5
  family: 226dca2baa2b0ad59d83df80ca8abf9d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving an account to real
  code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  has: 494343737761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''ICCswap: INVALID_SIGNATURE'' of the signature check'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: noupgrade
  selector: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - notes
- id: t0
  call: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: t1
  call: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the share supply is 1,000
  for:
  - what
- id: zero
  call: '0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 shares
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d7cdfc0-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 style pair (revert strings ''ICCswap: ...''). permit (0xd505accf) checks
    the deadline, bumps nonces[owner], recovers the EIP-712 digest with ecrecover and requires the recovered address
    to equal owner, then sets the allowance. approve (0x095ea7b3) sets the allowance for msg.sender with no signature.
    Read from the decompiled bytecode. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author
    found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified V2-style pair: permit recovers via ecrecover and requires owner, approve stays direct, no ERC-1271 or upgrade path; checks pass at the block, PQ-19 INFORMATIONAL fits, supply 1000 all at the zero address."
  claims: "8dc131342dd658a5d29c6bd304c25c7056232b45b4ea995cd20359bc27fe2ae2"
related: []
---

## What happens

This USDC/USDT pool share token takes approvals by ECDSA-signed permit or by direct call. A holder whose account takes real code loses permit; direct approve and EIP-7702 delegations keep working. All 1,000 shares sit at the zero address, so no holder uses it today.

## Evidence

- The [contract code](https://etherscan.io/address/0x3d7cdfc02a087f2d9e222b313d5ea6e75aae166e#code) has permit, approve and the INVALID_SIGNATURE check, and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (revert strings 'ICCswap: ...'). permit (0xd505accf) checks the deadline, bumps nonces[owner], recovers the EIP-712 digest with ecrecover and requires the recovered address to equal owner, then sets the allowance. approve (0x095ea7b3) sets the allowance for msg.sender with no signature. Read from the decompiled bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas for the recovery: the decompiled permit passes all gas to the precompile, so the gas rise is not a fixed-gas break.
- Ruled out: an upgrade path: no upgradeTo selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
