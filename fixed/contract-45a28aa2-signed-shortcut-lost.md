---
id: contract-45a28aa2-signed-shortcut-lost
format: 2
title: SSF V1 pool share permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the gasless permit is lost for holders with real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45a28aa2b531785add1dbb9ce530922f641c1436'
  code: bytecode
  code_url: https://etherscan.io/address/0x45a28aa2b531785add1dbb9ce530922f641c1436#code
  copies: 9
  family: 73c81448599b423a7f69cfaf21344f3a
  upgradeable: 'no'
value:
  usd: 115
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell pool share holders to use approve, not permit signatures, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x45a28aa2b531785add1dbb9ce530922f641c1436'
  fn: name()(string)
  is: SSF V1
  says: the pool share token is named SSF V1
  for:
  - what
- id: token1
  call: '0x45a28aa2b531785add1dbb9ce530922f641c1436'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: permit-sel
  selector: '0x45a28aa2b531785add1dbb9ce530922f641c1436'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x45a28aa2b531785add1dbb9ce530922f641c1436'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x45a28aa2b531785add1dbb9ce530922f641c1436'
  has: 5353462d56313a20494e56414c49445f5349474e4154555245
  says: 'the code reverts a permit with SSF-V1: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45a28aa2-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code of a Uniswap V2 style pair (name SSF V1, token1 WETH). permit (0xd505accf) checks
    the deadline, recovers the signer from the EIP-712 digest and reverts with ''SSF-V1: INVALID_SIGNATURE'' unless
    the recovered address is non-zero and equals the owner argument, then sets the allowance. approve (0x095ea7b3)
    sets the same allowance for msg.sender without a signature. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass at the block: permit and approve selectors present and permit's INVALID_SIGNATURE revert (recovered == owner, no ERC-1271, per the row's decompiled reading); a lost signed shortcut with a direct approve fits PQ-19, an INFORMATIONAL migration notice with liveness impact."
  claims: "df97c1428c934e2aaeaea3d23cc89f590c7bb4fdacd9c4f3949628074d963323"
related: []
---

## What happens

This SSF V1 pool lets a holder of its pool shares approve a spender by a signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [contract code](https://etherscan.io/address/0x45a28aa2b531785add1dbb9ce530922f641c1436#code) holds both permit and approve, and rejects a permit whose recovered signer is not the owner.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name SSF V1, token1 WETH). permit (0xd505accf) checks the deadline, recovers the signer from the EIP-712 digest and reverts with 'SSF-V1: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner argument, then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: the decompiled permit has none, only the recovered-address comparison.
- Ruled out: a rated issue: the recovery forwards available gas in the decompiled reading (no constant gas), and nothing is locked since approve stays open.
- Ruled out: a dormant address: the dossier shows calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
