---
id: contract-9e784913-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x9e784913c3ca76935b74c840948db1981283f7d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x211b476c5c9c4abca844a626ef138026f0a416dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to approve spenders by a direct call once their accounts take real code, since permit stops
  accepting them.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-typehash
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit(owner,spender,value,nonce,deadline) struct
  for:
  - what
- id: permit-deadline
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 5b42841015610b6157
  says: permit's first check compares the deadline with the block time (PERMIT_DEADLINE_EXPIRED otherwise)
  for:
  - evidence-3
- id: permit-nonce
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 5b60006001610b6d610a2b565b6001600160a01b038a8116600081815260066020908152604091829020805460018101909155
  says: permit pushes the ecrecover precompile address 0x01 and increments the owner's nonce in mapping slot 6
  for:
  - evidence-3
- id: permit-cmp
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 6001600160a01b03811615801590610caf5750876001600160a01b0316816001600160a01b0316145b610cec57
  says: after the recovery, permit continues only if the recovered address is nonzero and equals the owner argument
    (INVALID_SIGNER otherwise)
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: permit-store
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 815260408083208a851680855290835292819020899055
  says: permit then writes allowance[owner][spender] in mapping slot 5
  for:
  - evidence-3
  - what
- id: approve
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 3360008181526005602090815260408083206001600160a01b0387168085529252808320859055
  says: approve writes allowance[msg.sender][spender] in the same mapping slot 5 with no other check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
  - justification
  - what
- id: domain
  call: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x6453765406ac4738d30a0046aa42a60aef2655e8e13c5a998ef1ebcff6e67919'
  says: permit's signing domain is set for this chain at the block
  for:
  - evidence-3
- id: code
  code: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  is: contract
  bytes: 6242
  says: the address holds the 6,242-byte runtime code the bytecode checks read
  for:
  - notes
- id: supply
  call: '0x9e784913c3ca76935b74c840948db1981283f7d4'
  fn: totalSupply()(uint256)
  is: 100000000000000000
  says: tokens exist at the block (total supply 100000000000000000 base units), so holders can use permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9e784913, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp, no-1271 and approve bytecode checks pass; deadline jump to 0x0b61 lands on the nonce code, so permit runs unguarded; 7702 delegations keep signing per rules.md; no other card"
  claims: "02f201e0521be275c7e1ed2aeaf34c344edac8ddd8c2b49ec17cf95639d1ff00"
related: []
---

## What happens

This token lets a holder approve a spender by a signed permit or by calling approve. Permit recovers an ECDSA signature and requires it to match the holder; it asks no contract wallet. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9e784913c3ca76935b74c840948db1981283f7d4#code) requires the recovered ECDSA signer to equal the holder; the code holds no ERC-1271 call.
- [approve](https://etherscan.io/address/0x9e784913c3ca76935b74c840948db1981283f7d4#code) sets the caller's allowance by a direct call.
- [permit](https://etherscan.io/address/0x9e784913c3ca76935b74c840948db1981283f7d4#code) has no pause or switch: it checks only the deadline, nonce and signature, so it is live.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, entry 0x04f0, body 0x0b11) reverts PERMIT_DEADLINE_EXPIRED when the deadline has passed, increments nonces[owner] (mapping slot 6), hashes the EIP-2612 Permit struct under the domain separator (cached for chain 1), calls the ecrecover precompile (0x01) and reverts INVALID_SIGNER unless the result is nonzero and equals the owner argument (0x0c87-0x0cb3). It then writes allowance[owner][spender] (mapping slot 5) and emits Approval. approve (0x095ea7b3, body 0x0739) writes allowance[msg.sender][spender] in the same slot-5 mapping. No storage flag is read on the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor its one-bit-shifted form 0x2c4d74fc, nor the legacy 0x20c13b0b, appears in the runtime code.
- Ruled out: a guard that could make the path dormant: the permit body from 0x0b11 to 0x0d4c reads only the nonce mapping and the domain separator; no pause, phase or owner flag.
- Ruled out: a fixed gas amount to the precompile: the call forwards GAS (0x0c67), so no gas budget breaks under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
