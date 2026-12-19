---
id: contract-397d35dc-signed-shortcut-lost
format: 2
title: Share token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals of holders that move to real code stop; approve still works by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  code: bytecode
  code_url: https://etherscan.io/address/0x397d35dce5fc59613fa329f2505cb270a817c20f#code
  copies: 2
  family: 793fc26f3f1094a45340274267e2a00b
  upgradeable: 'no'
value:
  usd: 100
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: sig
  bytecode: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  has: 7065726d69743a207369676e6174757265
  says: 'the code holds the ''permit: signature'' revert for a failed recovery'
  for:
  - what
- id: approve
  selector: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks ERC-1271
  for:
  - what
- id: unauth
  call: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b155a65803e9a098d160f493d4ddf979cdc30649d8d4d9e4f61ccc0c82ed2cbd774a809b176a82f10a101cddbe5645c7a03fb4b7e3f7fc2fa2086b681d314892f'
  reverts_with: 'permit: unauthorized'
  says: a valid signature by another key, naming a different owner, is refused as unauthorized
  for:
  - evidence-1
  - justification
  - what
- id: signedok
  call: '0x397d35dce5fc59613fa329f2505cb270a817c20f'
  data: '0xd505accf0000000000000000000000008fd379246834eac74b8419ffda202cf8051f7a03000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b155a65803e9a098d160f493d4ddf979cdc30649d8d4d9e4f61ccc0c82ed2cbd774a809b176a82f10a101cddbe5645c7a03fb4b7e3f7fc2fa2086b681d314892f'
  is: 0x
  says: a permit signed by the named owner's key is accepted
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
- who: r-397d35dc-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from bytecode, a decompile and read-only calls. permit(owner, spender,
    value, deadline, v, r, s) (selector 0xd505accf) recovers the signer of an EIP-712 digest, reverts ''permit:
    signature'' on a zero result and ''permit: unauthorized'' unless it equals owner, then sets the allowance. A
    call signed by a test key for its own address succeeds; the same signature naming another owner reverts unauthorized.
    approve (0x095ea7b3) sets the caller''s allowance directly. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit accepts only an ECDSA signer equal to the named owner (checks unauth and signedok, no ERC-1271), and approve stays open by a direct call, so PQ-19 at INFORMATIONAL with liveness impact follows the rules. The facts and checks re-run correctly at the block."
  claims: "5e62417306b46e152185c7c689944a3b5ad62f40684b1d785fa939b3bdf51531"
related: []
---

## What happens

This token's permit sets an allowance when the recovered signer equals the named owner. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working, and approve stays open by a direct call.

## Evidence

- The [code](https://etherscan.io/address/0x397d35dce5fc59613fa329f2505cb270a817c20f#code) has permit, which refuses a signer other than the owner, and approve.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode, a decompile and read-only calls. permit(owner, spender, value, deadline, v, r, s) (selector 0xd505accf) recovers the signer of an EIP-712 digest, reverts 'permit: signature' on a zero result and 'permit: unauthorized' unless it equals owner, then sets the allowance. A call signed by a test key for its own address succeeds; the same signature naming another owner reverts unauthorized. approve (0x095ea7b3) sets the caller's allowance directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
