---
id: contract-268f0ab2-signed-shortcut-lost
format: 2
title: FIST-LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec'
  code: bytecode
  code_url: https://etherscan.io/address/0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec#code
  copies: 6
  family: e935681897a495ee094817ed68fbeb7f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: permit-selector
  selector: '0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime carries the EIP-2612 permit entry point
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000003'
  says: the permit recovers the signer and rejects it when it is not the owner
  reverts: true
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-selector
  selector: '0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec'
  fn: approve(address,uint256)
  says: the runtime carries approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec'
  fn: totalSupply()(uint256)
  is: '999999999999999999999'
  says: the token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-268f0ab2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The code is unverified, so the card rests on selectors and calls at the block: permit (0xd505accf)
    is EIP-2612 (a signature over this token''s own domain is accepted and another owner is refused), approve (0x095ea7b3)
    writes the caller''s allowance, and no ERC-1271 selector exists. PQ-19 migration notice, severity moved from
    the study''s LOW to INFORMATIONAL. The refuter agreed and noted that all of the LP supply sits at 0xdEaD and
    0x0 with mint flag-disabled, so no holder can use permit today; the card''s claims still hold.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit selector 0xd505accf is EIP-2612 and refuses another owner, approve (0x095ea7b3) writes the caller's allowance, and no ERC-1271 selector exists."
  claims: "c873fad31168569687beff04d0e85de6a8c8bf8d3c2c8503a07ca2cf8e6fd3d0"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [This token](https://etherscan.io/address/0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec#code) runs the permit entry point, and a call with a bad signature is refused.
- [The same code](https://etherscan.io/address/0x268f0ab294f1f5a2ca5927ea2c2106d7fc3dbcec#code) carries approve, which grants the allowance from the caller with no signature.

## Reviewer notes

### Mechanism

The runtime carries the EIP-2612 permit selector 0xd505accf and no ERC-1271 selector. A permit call at the block with a well-formed signature from another key is refused, so the entry point checks the recovered signer against the owner. The runtime also carries approve (0x095ea7b3) and transferFrom (0x23b872dd). The token's supply is 999999999999999999999 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime has no isValidSignature selector, and the permit call is refused.
- Ruled out: a direct path for the same act: approve (0x095ea7b3) grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
