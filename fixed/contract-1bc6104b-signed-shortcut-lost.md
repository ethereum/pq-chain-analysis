---
id: contract-1bc6104b-signed-shortcut-lost
format: 2
title: Moxie pool token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approving directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc6104bf242ac7047d1d50f01bb02529a0c7250'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bc6104bf242ac7047d1d50f01bb02529a0c7250#code
  copies: 5
  family: ed8b9728017c188f5f09125aae4e1272
  upgradeable: 'no'
value:
  usd: 38
  basis: held
activity:
  txs_90d: 198
impact: liveness
action: Approve directly with approve instead of permit once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1bc6104bf242ac7047d1d50f01bb02529a0c7250'
  fn: name()(string)
  is: Moxie
  says: the token's name is Moxie
  for:
  - what
- id: permit
  selector: '0x1bc6104bf242ac7047d1d50f01bb02529a0c7250'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x1bc6104bf242ac7047d1d50f01bb02529a0c7250'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x1bc6104bf242ac7047d1d50f01bb02529a0c7250'
  has: 4d6f786965537761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text MoxieSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1bc6104bf242ac7047d1d50f01bb02529a0c7250'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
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
- who: r-1bc6104b-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from a decompilation: permit (0xd505accf) requires the deadline not passed,
    recovers the signer of the EIP-712 permit digest with ecrecover, and requires it to be non-zero and equal to
    the owner argument (revert MoxieSwap: INVALID_SIGNATURE); it then sets the allowance. approve (0x095ea7b3) sets
    the caller''s allowance directly. The pool is a Uniswap V2 style pair (name Moxie, symbol ML). INFORMATIONAL
    PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block confirm permit, approve, the MoxieSwap INVALID_SIGNATURE text, no ERC-1271 selector and the name Moxie; PQ-19 migration-notice at INFORMATIONAL with liveness impact and a direct-approve action follow the rules."
  claims: "672d0698ec8c5551709bd0ac7d19b03a879da91a46aaed9b551da44480a1045b"
related: []
---

## What happens

This Moxie liquidity pool token offers permit: an approval given by the holder's ECDSA signature. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and the direct approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1bc6104bf242ac7047d1d50f01bb02529a0c7250#code) has permit, approve and the error text MoxieSwap: INVALID_SIGNATURE, and no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation: permit (0xd505accf) requires the deadline not passed, recovers the signer of the EIP-712 permit digest with ecrecover, and requires it to be non-zero and equal to the owner argument (revert MoxieSwap: INVALID_SIGNATURE); it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly. The pool is a Uniswap V2 style pair (name Moxie, symbol ML).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas for the recovery: the scan records no constant gas for ecrecover in this code.
- Ruled out: 4 other addresses run the same code; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
