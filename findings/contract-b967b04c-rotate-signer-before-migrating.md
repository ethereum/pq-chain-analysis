---
id: contract-b967b04c-rotate-signer-before-migrating
format: 2
title: Authority's signed approvals stop if its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only the authority moving to real code ends its signed approvals; its direct calls stay and nothing
  is locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  code: bytecode
  code_url: https://etherscan.io/address/0xb967b04c26d83e7f082190c84a789c30aeaf49da#code
  copies: 48
  family: 334f3bcb521ca4d2365b4216132c99cb
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand the authority role to a key that keeps signing before the authority's account takes real code.
evidence_level: bytecode
checks:
- id: delegate
  bytecode: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  has: 73e9134b9086c1a3a18543d590506e5d391aeff5109036600082376000803683855af4
  says: the address delegates every call to the fixed code at 0xe9134b90
  for:
  - evidence-1
  - what
- id: authority
  call: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  fn: authority()(address)
  is: '0xbd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd'
  says: the stored authority is 0xbd045c5f
  for:
  - what
- id: auth-eoa
  code: '0xbd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd'
  is: empty
  says: the authority account has no code at the block
  for:
  - what
- id: auth-nonce
  nonce: '0xbd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd'
  is: 6
  says: the authority key has sent transactions, so it is live
  for:
  - notes
- id: pending
  storage: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  slot: 3
  is: 0
  says: no pending authority is set
  for:
  - notes
- id: recover
  bytecode: '0xe9134b9086c1a3a18543d590506e5d391aeff510'
  has: 6020604051602081039080840390855afa
  says: the recovery is a staticcall that forwards all remaining gas
  for:
  - what
- id: sig-root
  bytecode: '0xe9134b9086c1a3a18543d590506e5d391aeff510'
  has: 506002546001600160a01b03169150610eb99050
  says: the signed functions pass the stored authority (slot 2) to the signature check
  for:
  - evidence-1
  - justification
  - what
- id: accept-signed
  call: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  data: '0x1a5382970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000099bd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd00000000000000000000007900000000689de6a800000000000000026d48e130f980b749f94e2df1f0ef312565053f320000000000000000000000000000000000000000b82648b1d22088645ccb42c395e37dc4fbcc200ef1aa81de6cb3efac7c24a5e76dd2ddec20c49f63636f4053559ee3bf49a059c2984ba1d06fa6263a31a0e6bc0100000000000000'
  is: 0x
  at: 23125390
  says: the real signed whitelist change succeeds one block before it was mined
  for:
  - what
- id: refuse-other
  call: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  data: '0x1a5382970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000099bd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd00000000000000000000007900000000689de6a800000000000000026d48e130f980b749f94e2df1f0ef312565053f320000000000000000000000000000000000000000b82648b1d22088645ccb42c395e37dc4fbcc200ef1aa81de6cb3efac7c24a5e700d2ddec20c49f63636f4053559ee3bf49a059c2984ba1d06fa6263a31a0e6bc0100000000000000'
  reverts_with: SigningAuthority claims are disabled
  at: 23125390
  says: the same change with a signature that recovers another key is refused
  for:
  - justification
  - what
- id: direct-call
  call: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  data: '0x8177ac3a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xbd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd'
  is: 0x
  says: the authority can change the receiver whitelist by a direct call
  for:
  - justification
  - what
- id: setter-auth
  call: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  data: '0xe7796f33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa'
  from: '0xbd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd'
  is: 0x
  says: the authority can name a new pending authority by a direct call
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  data: '0xe7796f33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: Called by non-authority
  says: no other caller can name a new authority
  for:
  - action
- id: setter-code
  bytecode: '0xe9134b9086c1a3a18543d590506e5d391aeff510'
  has: 6002546001600160a01b03163314610c1d5760405162461bcd60e51b815260040161053590611dbd565b600380546001600160a01b0319
  says: the setter requires the caller to be the authority, then writes the pending authority (slot 3)
  for:
  - action
  - evidence-1
  - what
- id: accept-code
  bytecode: '0xe9134b9086c1a3a18543d590506e5d391aeff510'
  has: 5b60038054600280546001600160a01b03199081166001600160a01b03841617909155169055
  says: acceptAuthority moves the pending authority into the authority slot
  for:
  - action
  - evidence-1
- id: tx
  tx: '0xfcc54d009d28c1c91ff38bf0696b2483864b2cc1af3867017b7fc91c3a146362'
  to: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  ok: true
  says: a relayed signed whitelist change succeeded
  for:
  - evidence-2
- id: log-signer
  logs: '0xb967b04c26d83e7f082190c84a789c30aeaf49da'
  topic: '0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01'
  from: 23125391
  to: 23125391
  count: 1
  has: bd045c5fd227e2e1ef5e8df27e41a99e01fbe7cd
  says: the nonce-used event of that transaction names the authority as signer
  for:
  - evidence-2
- id: no-1271a
  selector: '0xe9134b9086c1a3a18543d590506e5d391aeff510'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - notes
- id: no-1271b
  selector: '0xe9134b9086c1a3a18543d590506e5d391aeff510'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b967b04c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Forwarder to unverified code 0xe9134b90: signed subject, whitelist and nonce changes need the stored
    authority''s ECDSA signature; the live authority keeps direct calls and can name a new authority, so INFORMATIONAL
    PQ-17, candidate on bytecode. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks signed changes against the stored authority (sig-root, refuse-other); the live authority can act and name a new authority by direct call (direct-call, setter-auth)"
  claims: "29746197eb75dba64786a8bfcf25e938774af23b80496ff9fa9d8ae99db6fda7"
related: []
---

## What happens

It applies changes to its subject list, receiver whitelist and nonces when its stored authority calls it or signs them; other signers are refused. If that account takes real code, its signatures stop counting, while its direct calls, including naming a new authority, keep working.

## Evidence

- The [code this address runs](https://etherscan.io/address/0xe9134b9086c1a3a18543d590506e5d391aeff510#code) checks each signed change against the stored authority, and lets the authority name a new one.
- [A signed whitelist change](https://etherscan.io/tx/0xfcc54d009d28c1c91ff38bf0696b2483864b2cc1af3867017b7fc91c3a146362) by the authority key succeeded, sent by another account.

## Reviewer notes

### Mechanism

The address is a 116-byte forwarder that delegates every call to fixed code at 0xe9134b90 (unverified). The signed functions (addSubjectWithSignature, removeSubjectWithSignature, modifyReceiverWhitelistWithSignature, revokeNonceWithSignature, acceptAuthorityWithSignature) hash an action tag with this address and pass the stored authority (slot 2) to one checker. The checker parses a claim, recovers it with ecrecover through a staticcall to address 1 that forwards all gas, and reverts 'SigningAuthority claims are disabled' when the recovered key is not the expected one, so delegated claims are off; it then marks the claim's nonce used. The authority (slot 2, 0xbd045c5f, an EOA) can also call addSubject, removeSubject, modifyReceiverWhitelist and revokeNonce directly. Selector 0xe7796f33(address,address), callable only by the authority, writes the pending authority (slot 3) and, when its first argument is non-zero, the authority itself; acceptAuthority lets the pending address take over by a direct call, acceptAuthorityWithSignature by its signature. Under EIP-8151 an authority account with real code no longer recovers, so the signed functions and the claims callers in the subject set check through this contract stop; direct calls stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 48 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code, and the disassembly has no EXTCODESIZE, so a signer with code is never asked.
- Ruled out: Fixed gas: the only staticcall (the recovery) forwards all remaining gas, so nothing breaks at activation by itself.
- Ruled out: Key unset or already code: authority() returns 0xbd045c5f, an account with no code and nonce 6.
- Ruled out: Delegated signing keys: a signature from another key reverts with 'SigningAuthority claims are disabled' (a tampered copy of the real transaction, read before it was mined).
- Ruled out: Copies: 47 other addresses run the same code with their own authority; each is its own row.
- Ruled out: No project named: the code is unverified and nothing on chain names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
