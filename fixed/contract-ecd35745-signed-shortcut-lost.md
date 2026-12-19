---
id: contract-ecd35745-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still does the same
  act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  code: bytecode
  code_url: https://etherscan.io/address/0xecd3574569ca08167888fb7b11603258a1276ae7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct approve call once your account has real code; a signed permit stops counting
  then.
evidence_level: bytecode
checks:
- id: code
  code: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  is: contract
  bytes: 6805
  says: the address holds the 6,805-byte token code read here
  for:
  - what
- id: selector-permit
  selector: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
- id: permit-path
  bytecode: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  has: 5b50346101805760e03660031901126101805761060f611493565b906106186114a9565b604435906064359360843560ff811681036107405785421161072c576106ec6106f59160018060a01b03841697888852600760205260408820908154916001830190556040519060208201927f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c984528b604084015260018060a01b038916606084015289608084015260a083015260c082015260c081526106ba60e0826114ef565b5190206106c5611625565b906040519161190160f01b83526002830152602282015260c43591604260a4359220611972565b909291926119f4565b6001600160a01b03169480860361071557506107129394506118d1565b80f35b
  says: permit checks the deadline, bumps the owner's nonce, recovers the signer, requires it to be the owner, then
    calls _approve; no other guard
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector is absent in its shifted form too
  for:
  - evidence-2
  - what
- id: approve-twin
  bytecode: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  has: 60243590336118d156
  says: approve passes the caller and the amount to the same _approve that permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  bytecode: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  has: 5b6001600160a01b03169081156112a0576001600160a01b031691821561128d5760207f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92591835f526001825260405f20855f5282528060405f2055604051908152a356
  says: _approve rejects only zero addresses, writes the allowance and logs Approval
  for:
  - evidence-2
  - what
- id: supply
  call: '0xecd3574569ca08167888fb7b11603258a1276ae7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token was set up at this address with a supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ecd35745, the row's refuter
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
    code lose permit; approve still works. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-path bytecode shows deadline, nonce (slot 7), ecrecover with all gas, signer == owner, then _approve 0x18d1; approve-twin passes CALLER to the same 0x18d1; no ERC-1271 selector; no other card"
  claims: "94d79e8b6029093f7d36e3524af63507901821565c9a633031960d3181039274"
related: []
---

## What happens

This token lets a holder set a spender's allowance by a signed permit, checked with ECDSA only, or by calling approve. A holder whose account moves to real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit has no pause or other switch; holders can use it now.

## Evidence

- permit in the [contract's code](https://etherscan.io/address/0xecd3574569ca08167888fb7b11603258a1276ae7#code) recovers the signer with ECDSA, requires it to equal the owner, then sets the allowance.
- approve in the [same code](https://etherscan.io/address/0xecd3574569ca08167888fb7b11603258a1276ae7#code) sets the caller's allowance with no signature; the code has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from its runtime bytecode. permit (0xd505accf, entry 0x05f5) checks deadline >= block.timestamp (else ERC2612ExpiredSignature), increments nonces[owner] (mapping at slot 7), builds the EIP-712 Permit digest, recovers it through the precompile with all remaining gas (OpenZeppelin-style tryRecover with the low-s check), requires the result to equal owner (else ERC2612InvalidSigner) and calls _approve(owner, spender, value) at 0x18d1. approve (0x095ea7b3, entry 0x133b) calls the same _approve with msg.sender. _approve only rejects zero addresses, writes allowance slot 1 and logs Approval. No pause flag, owner switch or other guard sits on the permit path; the only per-holder state is the nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the ERC-1271 selector is absent from the code in both its plain and its shifted form.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: an implementation used only through proxies: the code is constructor-built, with immutables, no initializer and no DELEGATECALL, and it holds a supply at its own address.
- Ruled out: a signed act without a direct twin: approve sets the same allowance for the caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
