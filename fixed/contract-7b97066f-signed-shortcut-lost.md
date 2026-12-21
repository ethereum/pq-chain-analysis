---
id: contract-7b97066f-signed-shortcut-lost
format: 2
title: Sphynx LP token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b97066f9a251ce985b9321bdb62d39012bcff33'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b97066f9a251ce985b9321bdb62d39012bcff33#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 116
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit once your account takes real code.
evidence_level: bytecode
checks:
- id: sym
  call: '0x7b97066f9a251ce985b9321bdb62d39012bcff33'
  fn: symbol()(string)
  is: Sphynx-LP
  says: the token is a Sphynx LP token
  for:
  - what
- id: permit
  selector: '0x7b97066f9a251ce985b9321bdb62d39012bcff33'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x7b97066f9a251ce985b9321bdb62d39012bcff33'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: invalid
  bytecode: '0x7b97066f9a251ce985b9321bdb62d39012bcff33'
  has: 537068796e783a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with Sphynx: INVALID_SIGNATURE when the recovered address does not match'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x7b97066f9a251ce985b9321bdb62d39012bcff33'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call selector in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b97066f-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniswapV2-style pair (name Sphynx LPs, symbol Sphynx-LP). permit (0xd505accf) checks
    the deadline, bumps the owner''s nonce, ecrecovers the EIP-712 digest and requires the result to be non-zero
    and equal to the owner argument (revert Sphynx: INVALID_SIGNATURE), then sets the allowance. No ERC-1271 fallback.
    approve (0x095ea7b3) sets the caller''s allowance directly. Read from decompiled bytecode. INFORMATIONAL PQ-19
    (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block back every claim (Sphynx-LP symbol, permit and direct approve selectors, INVALID_SIGNATURE revert, no ERC-1271); a lost permit with approve still open is PQ-19, a migration notice rated INFORMATIONAL with liveness impact, and the action fits."
  claims: "d0a64e4050d1d00258e94393eee4f44ccce4dc24138f70b44a593a2c0e2478d6"
related: []
---

## What happens

This Sphynx LP token lets a holder approve a spender by an ECDSA-signed permit, and the recovered address must be the owner named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- The [code](https://etherscan.io/address/0x7b97066f9a251ce985b9321bdb62d39012bcff33#code) has the permit function and the revert text Sphynx: INVALID_SIGNATURE for a signer that does not match.

## Reviewer notes

### Mechanism

Unverified UniswapV2-style pair (name Sphynx LPs, symbol Sphynx-LP). permit (0xd505accf) checks the deadline, bumps the owner's nonce, ecrecovers the EIP-712 digest and requires the result to be non-zero and equal to the owner argument (revert Sphynx: INVALID_SIGNATURE), then sets the allowance. No ERC-1271 fallback. approve (0x095ea7b3) sets the caller's allowance directly. Read from decompiled bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the decompiled permit has none and isValidSignature (0x1626ba7e) is not in the code.
- Ruled out: fixed gas: the scanner found no constant gas for the recovery.
- Ruled out: no transaction called the address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
