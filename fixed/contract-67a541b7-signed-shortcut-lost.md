---
id: contract-67a541b7-signed-shortcut-lost
format: 2
title: MortgageFi earn token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still calls approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  code: bytecode
  code_url: https://etherscan.io/address/0x67a541b71bcf413071cfa62820593dd26bd22084#code
  copies: 1
value:
  usd: 102
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to approve directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  fn: name()(string)
  is: mortgagefi-earn-usdc-wbtc
  says: the token's name
  for:
  - what
- id: supply
  call: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  fn: totalSupply()(uint256)
  is: '100196534'
  says: the token has a supply at the block
  for:
  - notes
- id: permit
  selector: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - justification
  - what
- id: approve
  selector: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks ERC-1271
  for:
  - what
- id: recover
  bytecode: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  has: 60a0016020604051602081039080840390855afa
  says: the ecrecover call gets its 128-byte input and all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  has: 876001600160a01b0316816001600160a01b031614
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x67a541b71bcf413071cfa62820593dd26bd22084'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: a mismatch reverts with INVALID_SIGNER
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67a541b7-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code. permit (0xd505accf) builds the EIP-712 digest (0x1901 prefix), calls the ecrecover
    precompile with all remaining gas (GAS before STATICCALL at 0x2fb7), requires the recovered address to be nonzero
    and equal to the owner argument (0x2fd7-0x2ffe), else reverts INVALID_SIGNER. approve (0x095ea7b3) sets the
    caller''s allowance directly. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author
    found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the bytecode near 0x2fb7 shows ecrecover with all gas, a nonzero check, an owner comparison and the INVALID_SIGNER revert, next to a direct approve with no ERC-1271 path. PQ-19 migration-notice at INFORMATIONAL with liveness impact follows the rules."
  claims: "105fcdb1629fc8d793723efae1361b9f0d24c48d1ca258e04e7722bff0824b9c"
related: []
---

## What happens

The mortgagefi-earn-usdc-wbtc token takes approvals by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0x67a541b71bcf413071cfa62820593dd26bd22084#code) recovers the permit signer with ecrecover and reverts INVALID_SIGNER unless it equals the owner.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) builds the EIP-712 digest (0x1901 prefix), calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x2fb7), requires the recovered address to be nonzero and equal to the owner argument (0x2fd7-0x2ffe), else reverts INVALID_SIGNER. approve (0x095ea7b3) sets the caller's allowance directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (GAS opcode before STATICCALL).
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: an unused token: totalSupply is nonzero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
