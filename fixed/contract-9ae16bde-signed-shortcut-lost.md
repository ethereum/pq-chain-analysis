---
id: contract-9ae16bde-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code; approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops accepting their signatures.
evidence_level: bytecode
checks:
- id: code
  code: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  is: contract
  bytes: 3500
  says: the address runs 3,500 bytes of contract code, the runtime the bytecode checks search
  for:
  - notes
- id: permit-sel
  selector: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token exposes an EIP-2612 permit
  for:
  - what
- id: approve-sel
  selector: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  fn: approve(address,uint256)
  says: the token exposes approve
  for:
  - evidence-2
  - justification
  - what
- id: permit-body
  bytecode: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  has: 5b428410156108405760405162461bcd60e51b81526020600482015260076024820152661156141254915160ca1b6044820152606401610628565b6008546001600160a01b038881165f8181526005602090815260408083208054600180820190925582517f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c98186015280840196909652958d166060860152608085018c905260a085019590955260c08085018b90528151808603909101815260e08501825280519083012061190160f01b6101008601526101028501969096526101228085019690965280518085039096018652610142840180825286519683019690962095839052610162840180825286905260ff89166101828501526101a284018890526101c28401879052519193926101e280820193601f1981019281900390910190855afa158015610958573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b0381161580159061098e5750886001600160a01b0316816001600160a01b0316145b6109ce5760405162461bcd60e51b8152602060048201526011602482015270494e56414c49445f5349474e415455524560781b6044820152606401610628565b6001600160a01b039081165f9081526004602090815260408083208b8516808552908352928190208a905551898152919350918a16917f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925910160405180910390a35050505050505056
  says: 'the whole permit body, from its entry to the Approval log: its only reverts are EXPIRED and INVALID_SIGNATURE,
    with no flag or pause read'
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  has: 5b428410156108405760405162461bcd60e51b81526020600482015260076024820152661156141254915160ca1b6044820152606401610628
  says: permit reverts EXPIRED when the deadline is before the block time
  for:
  - evidence-1
- id: recover
  bytecode: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  has: fa158015610958573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b0381161580159061098e5750886001600160a01b0316816001600160a01b0316145b6109ce5760405162461bcd60e51b8152602060048201526011602482015270494e56414c49445f5349474e415455524560781b
  says: after the precompile call, permit reverts INVALID_SIGNATURE unless the recovered address is nonzero and
    equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  has: 5b335f8181526004602090815260408083206001600160a01b038716808552925280832085905551919290917f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: approve writes allowance[caller][spender] (slot 4 mapping) and logs Approval, with no signature or guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  has: 1626ba7e
  absent: true
  says: the runtime holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: no1271-shifted
  bytecode: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted left one bit, as newer compilers emit it
  for:
  - evidence-3
  - what
- id: supply
  call: '0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000000'
  says: the token has its own supply at this address, so the address is in use and not an idle implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ae16bde, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose signed permit approvals. The refuter agreed and the card check accepted. Two unbacked reviewer-note
    lines were dropped after the first card check; the refuter answered before that edit.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks all pass: permit body (EXPIRED, nonce slot 5, ecrecover == owner, INVALID_SIGNATURE), direct approve on slot 4, and no ERC-1271 selector; no other card for this address."
  claims: "5b926eb30caab66f9f7d361d3c578756260cc59b61f75bad98328dd6838e57a2"
related: []
---

## What happens

This ERC-20 token lets a holder approve a spender by calling approve, or by an ECDSA-signed permit. Permit is live: no pause or flag guards it, and it never asks the holder's account code. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34#code) checks its deadline and the holder's nonce, then requires the recovered address to equal the holder.
- [approve](https://etherscan.io/address/0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34#code) sets the caller's allowance for a spender directly, with no signature.
- [The runtime code](https://etherscan.io/address/0x9ae16bde09595a5a13e30eea1e48f73b07d7fc34#code) holds no ERC-1271 selector, plain or shifted one bit.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) reverts EXPIRED when the deadline is before the block time, reads DOMAIN_SEPARATOR from storage and increments the owner's nonce, builds the EIP-2612 digest, and static-calls the ecrecover precompile with all remaining gas. It reverts INVALID_SIGNATURE unless the result is nonzero and equals the owner argument, then writes the allowance and emits Approval. approve (0x095ea7b3) writes allowance[caller][spender] with no other check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime holds neither 0x1626ba7e nor its 1-bit-shifted form 0x0b135d3f.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas.
- Ruled out: a stored signer (PQ-17): the recovered address is compared with the owner named in the call, and approve does the same act directly (PQ-19).
- Ruled out: an unused implementation: the address is a token with its own supply, read through its own state, with no proxy in front of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
