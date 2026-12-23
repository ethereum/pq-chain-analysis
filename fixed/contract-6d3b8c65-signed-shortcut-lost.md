---
id: contract-6d3b8c65-signed-shortcut-lost
format: 2
title: Celswap pool token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for holders with real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  code: bytecode
  code_url: https://etherscan.io/address/0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe#code
  copies: 2
  family: eb13069eab018d499047a7af2bffd11b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  has: '60006001828686866040'
  says: permit sets up a call to the ecrecover precompile (address 1)
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  has: 508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127de57
  says: the recovered address must be non-zero and equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: revert-str
  bytecode: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  has: 7f43656c737761703a20494e56414c49445f5349474e4154555245000000000000
  says: 'a mismatch reverts with Celswap: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-sel
  selector: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - notes
- id: approve-body
  bytecode: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  has: 6112d733848461317c
  says: approve calls the internal approve with the caller as owner, the same one permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x00000000000000000000000000000000000000a1'
  is: true
  says: any account can approve by a direct call without a signature
  for:
  - action
  - evidence-2
- id: name
  call: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: name()(string)
  is: Celswap
  says: the pool token is named Celswap
  for:
  - what
- id: token0
  call: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: one side of the pool is USDC
  for:
  - what
- id: token1
  call: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: token1()(address)
  is: '0xaaaebe6fe48e54f431b0c390cfaf0b017d09d42d'
  says: the other side of the pool is CEL
  for:
  - what
- id: supply
  call: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 pool tokens exist
  for:
  - evidence-3
  - what
- id: burnt
  call: '0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000, so no account holds pool tokens
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d3b8c65, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Celswap USDC/CEL pair (unverified): permit accepts only a signature recovering to the named owner,
    no ERC-1271 path; approve by direct call works: migration notice, INFORMATIONAL (PQ-19), down from the study''s
    LOW. All 1,000 pool tokens sit at the zero address at the block, but anyone adding liquidity becomes a holder,
    so the path is not closed. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-eq and revert-str show permit requires the recovered signer to equal owner; approve-body and approve-call show approve reaches the same internal approve with CALLER"
  claims: "2224497ecee0b5872a4d0bb6f71742ac5f8b005bc8d8003024dd7f8902833b42"
related: []
---

## What happens

This Celswap USDC/CEL pool token lets a holder approve a spender by a signed permit or by calling approve. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation still signs. No account holds its pool tokens today.

## Evidence

- [permit](https://etherscan.io/address/0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe#code) recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the named owner.
- [approve](https://etherscan.io/address/0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0x6d3b8c6521066dc18d18a5bf071f9949b4e34cfe#code) is 1,000, all held by the zero address.

## Reviewer notes

### Mechanism

The code is unverified; read from its bytecode. permit (selector 0xd505accf) checks the deadline (Celswap: EXPIRED), builds the EIP-712 digest, calls the ecrecover precompile (PUSH1 0x01 at 0x269c) with all remaining gas (GAS STATICCALL at 0x26e6), then requires the result to be non-zero and equal to the owner argument (0x2705-0x2770), else reverts with Celswap: INVALID_SIGNATURE. On success it jumps to the internal approve at 0x317c with (owner, spender, value). approve (selector 0x095ea7b3) jumps to the same internal approve at 0x12cb-0x12d6 with CALLER as the owner. So a holder with real code loses permit and keeps approve. The pool is a UniswapV2-style pair of USDC and CEL; totalSupply is 1,000 and the zero address holds all 1,000 (the locked minimum liquidity), so no holder can use permit today; anyone who adds liquidity through mint becomes a holder again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the permit path compares the recovered address with the owner and calls no other contract (0x2705-0x2770).
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL at 0x26e6).
- Ruled out: a path closed for good: mint (selector 0x6a627842) is present, so new liquidity makes new holders who can use permit.
- Ruled out: the other copy of this code (0xa4703870306f50601223ef28d680528e1ab24ac9) is a separate address and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
