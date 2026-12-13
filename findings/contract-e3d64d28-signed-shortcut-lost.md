---
id: contract-e3d64d28-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3d64d28cb22b988a46565e77485a1fbbc66de94'
  code: bytecode
  code_url: https://etherscan.io/address/0xe3d64d28cb22b988a46565e77485a1fbbc66de94#code
  copies: 21
  family: 654b383c6cc0a23850a5842029df7fe4
  upgradeable: 'no'
  admin: '0x78b2d65dd1d3d9fb2972d7ef467261ca101ec2b9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Holders should approve spenders by a direct approve call, not by permit, before moving their account to
  real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xe3d64d28cb22b988a46565e77485a1fbbc66de94'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - justification
  - what
- id: approve
  selector: '0xe3d64d28cb22b988a46565e77485a1fbbc66de94'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: noerc1271
  selector: '0xe3d64d28cb22b988a46565e77485a1fbbc66de94'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xe3d64d28cb22b988a46565e77485a1fbbc66de94'
  has: a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0xe3d64d28cb22b988a46565e77485a1fbbc66de94'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit with a bad signature is rejected by a signature check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3d64d28, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-20 whose permit recovers an ECDSA signer; direct approve stays open: PQ-19 INFORMATIONAL,
    was LOW (candidate, bytecode evidence). Corrected after the first reviewer''s rejection: the token''s symbol
    (no check read it) was removed from the title and text. Refuter agreed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show permit 0xd505accf, ecrecover call forwarding gas, bad-sig revert, no 1626ba7e, and direct approve 0x095ea7b3; this fits PQ-19, with 7702 exempt per rules.md."
  claims: "9449804f2a1b0c5aa56b2409d36eaa6909a31839f7189f93f3697ed4e2b6754c"
related: []
---

## What happens

This unverified ERC-20 token's permit recovers an ECDSA signer and rejects a bad signature. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Direct approve calls stay open.

## Evidence

- [Runtime code](https://etherscan.io/address/0xe3d64d28cb22b988a46565e77485a1fbbc66de94#code) calls the ecrecover precompile with the remaining gas and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

The code is unverified. It has permit (0xd505accf), nonces and DOMAIN_SEPARATOR, one STATICCALL to precompile 1 forwarding GAS, and the revert string 'ERC20Permit: invalid signature' on a bad signature. It has approve (0x095ea7b3), so the same act stays open by a direct call. No isValidSignature selector exists, so a signer with real code is never asked.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: fixed gas for ecrecover: the call forwards GAS, not a constant.
- Ruled out: locked funds: approve and transfer stay open; holdings, owner functions and the 20 copies were not read for this card.
- Ruled out: source and project name are unknown: the code is unverified, so the card stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
