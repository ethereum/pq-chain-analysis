---
id: contract-11e81085-signed-shortcut-lost
format: 2
title: SMILE token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder that moves to real code loses permit only, and approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  name: "LimitedERC20"
  code: verified
  code_url: https://etherscan.io/address/0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4#code
  copies: 4
  family: 48d91745484bc3dcea9f21eb4113d473
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve by direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: typehash
  call: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the token's permit typehash is the EIP-2612 Permit typehash
  for:
  - what
- id: precompile
  bytecode: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  has: '60006001828686'
  says: permit pushes address 1 (the ecrecover precompile) as the call target with the digest and v, r, s
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  has: 5afa15801561086d573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906108a35750886001600160a01b0316816001600160a01b0316145b6108bf57
  says: permit calls the precompile with all remaining gas and continues only if the recovered address is non-zero
    and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  call: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNATURE
  says: a permit whose signature does not recover the named owner reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  has: 60006102ed3384846108f256
  says: approve passes the caller (CALLER) as the owner to the internal approve step at 0x8f2
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: permit-approve
  bytecode: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  has: 6108ca8989896108f256
  says: after the signature check permit calls the same internal approve step at 0x8f2 with the owner, spender and
    value
  for:
  - evidence-2
  - whose
- id: approve-call
  call: '0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve by any holder succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-11e81085, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SMILE token (unverified): its permit has one ecrecover that must return exactly the owner, no
    ERC-1271 path and no code-size branch; a direct approve still works, so a holder that moves to real code loses
    only permit: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. Bytecode evidence, a candidate;
    the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and invalid-sig show permit requires the named owner with no 1271 (no-1271); approve-call succeeds with no signature through the same step (approve-direct, permit-approve)."
  claims: "529dd9499326b0ae426ded479db4df8fe97397ed44ebade077ab40533e8cfcbd"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's all-gas precompile recovery bound to the owner argument, the INVALID_SIG revert, the absent ERC-1271 selector and the direct approve are all checked"
  claims: "3d512f029bd9297ca961a4c9ce41b1b1524d90fb51f5d2cb097d62a967bb3d10"
related: []
---

## What happens

The Smile enjoy (SMILE) token accepts EIP-2612 permits: an approval signed with ECDSA, valid only if the recovered address is the owner named in the call. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4#code) recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the named owner.
- [approve](https://etherscan.io/address/0x11e8108508bdf8bd6873fabed58d5d69f2ec87e4#code) sets the caller's own allowance with no signature, through the same step permit uses.

## Reviewer notes

### Mechanism

The code was read from the bytecode. permit (selector 0xd505accf, entry 0x766) reverts EXPIRED when the deadline has passed, hashes the EIP-2612 permit typehash 0x6e71edae... with the owner's nonce (slot 7 mapping, incremented) and the domain separator, then calls precompile 1 forwarding all gas (GAS before STATICCALL at 0x85b). It requires the recovered address to be non-zero and equal to the owner argument (0x87b-0x8a7), else reverts INVALID_SIGNATURE, then jumps to the internal approve step at 0x8f2, which writes allowance[owner][spender] (slot 5 mapping) and logs Approval. approve (0x095ea7b3, body 0x2e0) calls the same step with CALLER as the owner, so a holder sets the same allowance directly. There is no ERC-1271 call. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; its approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e does not appear in the bytecode.
- Ruled out: a fixed gas amount to the precompile: the call forwards all remaining gas (GAS immediately before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a proxy or unused implementation: the tool reads no proxy slots and no DELEGATECALL; the token is initialized here (totalSupply 1e27, a domain separator set).
- Ruled out: a guard closing permit: the only checks before the recovery are the deadline and the nonce; an expired-deadline call reverts EXPIRED and a live one reaches the signature check.
- Ruled out: copies: the old row says three more addresses run this code; the dossier lists none, so none is judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
