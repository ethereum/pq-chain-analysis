---
id: contract-77139753-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  code: bytecode
  code_url: https://etherscan.io/address/0x77139753f94ba7d8e4efd34361f5e6571ae2b177#code
  copies: 4
  family: f64e7e1bbc6ae9246a9d2c19637330f4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  is: contract
  bytes: 2580
  says: the address runs its own 2,580 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8F3d320bde908Ac4826b8C9723A741B874BE9042'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x9bc57d92923ad68d1cb37544ac547ec1e864c56d4b0dd844c2fd19124f6e8649'
  - '0x1d3274d4183189f0e38c5c173d6f2a9cc883e20ee5980feba98cb40a04684161'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x9bc57d92923ad68d1cb37544ac547ec1e864c56d4b0dd844c2fd19124f6e8649'
  - '0x1d3274d4183189f0e38c5c173d6f2a9cc883e20ee5980feba98cb40a04684161'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: INVALID_SIGNER
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x77139753f94ba7d8e4efd34361f5e6571ae2b177'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's supply at this block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77139753, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A solmate-style ERC-20 with an EIP-2612 permit: the permit recovers the signer with the precompile
    and requires it to be the owner, then writes the allowance; approve writes the caller''s own allowance. PQ-19,
    INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working, so nothing is locked.
    The refuter agreed with no objection and executed a permit (accepted from a third party, refused under another
    owner, and refused when the recovery returns nothing) and an approve.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "b520dae056a72c81114be10abc361d617aef158d660c4c4fa6535c77748e208c"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x77139753f94ba7d8e4efd34361f5e6571ae2b177#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0x77139753f94ba7d8e4efd34361f5e6571ae2b177#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with INVALID_SIGNER; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
