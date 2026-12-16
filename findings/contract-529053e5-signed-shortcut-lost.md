---
id: contract-529053e5-signed-shortcut-lost
format: 2
title: Staked Ethane permit stops for holders whose accounts take real code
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
  address: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  code: bytecode
  code_url: https://etherscan.io/address/0x529053e5e639c545ccca485a744213cd979cc9d1#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code-main
  code: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  is: contract
  bytes: 7489
  says: the runtime code at this address is the 7,489-byte contract the card describes
  for:
  - notes
- id: sel-permit
  selector: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime dispatches the EIP-2612 permit selector
  for:
  - what
- id: sel-approve
  selector: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  fn: approve(address,uint256)(bool)
  says: the runtime dispatches approve
  for:
  - what
- id: typehash
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 Permit typehash is in the runtime code, so the recovery belongs to the permit path
  for:
  - what
- id: ec-addr
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 60006001610d85610b8156
  says: permit pushes address 1, the ecrecover precompile, which stays on the stack as the target of the recovery
    staticcall
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 602081039080840390855afa158015610e9157
  says: the recovery staticcall's gas operand is the GAS opcode, not a fixed amount, and a failed call reverts
  for:
  - what
- id: signer-check
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 6001600160a01b03811615801590610ec75750876001600160a01b0316816001600160a01b0316145b610f04
  says: permit continues only if the recovered address is nonzero and equals the owner argument; otherwise it reverts
    INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the revert reason INVALID_SIGNER is in the runtime code
  for:
  - evidence-1
  - what
- id: approve-fn
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 5b60003361081b8185856112ae565b506001939250505056
  says: approve calls the shared allowance writer with the caller as owner and no signature, then returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 1626ba7e
  absent: true
  says: 'the final ERC-1271 selector is absent from the runtime code: no contract-signature path'
  for:
  - what
- id: underlying-permit
  bytecode: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  has: 63d505accf60e01b
  says: a second function builds a permit call for the underlying token, whose recovery runs there
  for:
  - notes
- id: name
  call: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  fn: name()(string)
  is: Staked Ethane
  says: the token's name on chain
  for:
  - what
- id: supply
  call: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  fn: totalSupply()(uint256)
  is: '30000000000'
  says: the token has a nonzero supply at the block, held by its holders
  for:
  - whose
- id: approve-direct
  call: '0x529053e5e639c545ccca485a744213cd979cc9d1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 1000
  from: '0x138a2bfa9D1D157E6Ff302be39c5326996ade57d'
  is: true
  says: approve called directly by the holder sets the allowance without a signature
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
reviews:
- who: r-529053e5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: signing a permit before the migration does not help, because the signature is recovered
    when permit is submitted; the card should say to submit pending permits (or approve) before the account takes
    code, then approve directly; action: the advice is for holders, not the team; the card should say the team has
    nothing to change (or what it could) and put the holder steps as holder steps (the card was edited after this
    answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified token (Staked Ethane, by name()) read from bytecode (candidate); supply nonzero. Refuter objection
    resolved: the action now addresses the team (tell holders), dropping the advice to sign permits before migrating;
    card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNER unless ecrecover returns the owner, approve direct and returns true; supply nonzero"
  claims: "b6cd560acedc58dd413feb0e5c3989c34ef567f791cccabc1d26edecba0c6f9f"
related: []
---

## What happens

Staked Ethane holders set a spender allowance by signing a permit or by calling approve. The permit recovers the signature with ecrecover and reverts unless it is the owner named in the call. If a holder's account takes real code, permit stops; approve and an EIP-7702 delegation keep working.

## Evidence

- The permit reverts unless the address the [ecrecover precompile call](https://etherscan.io/address/0x529053e5e639c545ccca485a744213cd979cc9d1#code) returns equals the owner named in the call.
- [approve](https://etherscan.io/address/0x529053e5e639c545ccca485a744213cd979cc9d1#code) sets the same allowance for the caller with no signature, and returns true when a holder calls it at the block.

## Reviewer notes

### Mechanism

Unverified 7,489-byte runtime, judged from a full disassembly (no decompiler). The dispatch (0x0000-0x0184) selects 26 functions: the ERC-20 set with increase/decreaseAllowance, DOMAIN_SEPARATOR, nonces, permit (0xd505accf at 0x0508), underlying, totalStaked, claim, backupWithdraw and staking views; no owner, pause or upgrade selector. permit (body 0x0d29) reverts PERMIT_DEADLINE_EXPIRED once the timestamp passes the deadline, increments the owner's nonce (mapping keccak256(owner, 6)), hashes the EIP-2612 Permit struct (typehash 0x6e71edae...) under keccak256(0x1901, DOMAIN_SEPARATOR, structHash), and staticcalls the precompile at address 1 with the GAS opcode as gas (0x0e7f-0x0e80). It reverts INVALID_SIGNER unless the recovered address is nonzero and equals the owner argument (0x0e9f-0x0ec6), then writes allowance[owner][spender] (mapping slot 2) and emits Approval. approve (0x095ea7b3 -> 0x080d) calls the shared allowance writer (0x12ae -> 0x169d, same slot-2 mapping) with CALLER as owner and no signature. The comparison target is a calldata argument, recovered and spent in the same call. The domain uses name Staked Ethane and version 1 (constructor hashes 0x8b73c3c6... and keccak256("1") 0xc89efdaa...).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: the precompile staticcall's gas operand is the GAS opcode (bytecode 855afa15 at 0x0e7e), so nothing fails at activation with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: the final selector 0x1626ba7e is absent from the runtime.
- Ruled out: a signature another party holds and acts on later: permit recovers and spends the signature in the same call.
- Ruled out: selector 0x0daf9eb8 (body 0x08c5) passes v, r, s to permit on the underlying token 0x6ad9a31f02f1e790ff85584ea3c3d0001e45cd64 with msg.sender as owner (0x08d6-0x0970); that recovery runs in the underlying token, not here, and belongs to that token's own row.
- Ruled out: a fault usable today in permit: the recovered address must be nonzero and equal to the owner, the nonce is incremented and the deadline checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
