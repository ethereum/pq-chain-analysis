---
id: contract-a8313cdd-rotate-signer-before-migrating
format: 2
title: Authority's signed subject changes stop if its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: The authority account moving to real code stops its signed claims; the key is replaceable first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  code: bytecode
  code_url: https://etherscan.io/address/0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Replace the stored authority key before its account takes real code: the authority stages a new one and
  that address accepts it.'
evidence_level: executed
checks:
- id: code-here
  code: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  is: contract
  bytes: 116
  says: this address holds the family's 116-byte forwarder code
  for:
  - notes
- id: target-here
  bytecode: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  has: 4ef190de1c6b0e9eee97faaed0a49de197c484bc
  says: its code delegates every call to the fixed code at 0x4ef190de
  for:
  - notes
- id: auth
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  fn: authority()(address)
  is: '0x63739dc41ea51fbc36f909203341d222b44db636'
  says: the stored authority is 0x63739dc4
  for:
  - what
- id: slot-auth
  storage: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  slot: '0x02'
  is: '0x00000000000000000000000063739dc41ea51fbc36f909203341d222b44db636'
  says: the authority sits in storage slot 2
  for:
  - notes
- id: slot-pending
  storage: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  slot: '0x03'
  is: '0x00000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b'
  says: a pending authority (0x16586b7a) is staged in slot 3
  for:
  - what
- id: auth-key
  code: '0x63739dc41ea51fbc36f909203341d222b44db636'
  is: empty
  says: the authority account has no code at the block
  for:
  - what
- id: auth-nonce
  nonce: '0x63739dc41ea51fbc36f909203341d222b44db636'
  is: 0
  says: the authority key has never sent a transaction
  for:
  - notes
- id: pending-key
  code: '0x16586b7ab63f353cfa18bb73ec00eb98d07fc68b'
  is: empty
  says: the staged pending authority has no code at the block
  for:
  - notes
- id: pending-nonce
  nonce: '0x16586b7ab63f353cfa18bb73ec00eb98d07fc68b'
  is: 0
  says: the staged pending authority has never sent a transaction
  for:
  - notes
- id: sig-tail
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 6002546001600160a01b03169150610c48905056
  says: the signed paths read the authority (slot 2) and hand that address to the signature checker
  for:
  - evidence-1
  - justification
  - what
- id: sig-errors
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 556e617574686f72697a65643a20496e76616c6964207369676e6174757265
  says: the checker carries invalid-signature revert text
  for:
  - evidence-1
- id: ecdsa-const
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: it carries the secp256k1 half-order constant of an ECDSA recover
  for:
  - notes
- id: nonauth-text
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 43616c6c6564206279206e6f6e2d617574686f72697479
  says: it carries the called-by-non-authority revert text
  for:
  - notes
- id: recover-gas
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 6020604051602081039080840390855afa
  says: the recovery is a staticcall that forwards all remaining gas
  for:
  - notes
- id: claim-real
  call: '0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2'
  data: '0x4f338a20000000000000000000000000e7fe18a7f2d999526513e4a6bc2a109cd652fce800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009963739dc41ea51fbc36f909203341d222b44db636000000000000000000000079000000006afebffd000000000000000285a0cb7d96eee62864afdea44cd782dc29b2372f0000000000000000000000000000000000000000cf8a379dbbb6bf3907ca5cc59036d68247f5ee7a2595f21412494b84ce6f75e04e6e11e4dbb14ca37da22bf01d866976f8351579013db4b76b15e012a29abebf0100000000000000'
  from: '0x764a08952b03246cd43ee181c5f84b52bd3fe7e1'
  at: 26433852
  is: 0x
  says: the real signed claim of 2026-11-17 succeeds one block before it was mined
  for:
  - notes
- id: claim-tampered
  call: '0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2'
  data: '0x4f338a20000000000000000000000000e7fe18a7f2d999526513e4a6bc2a109cd652fce800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009963739dc41ea51fbc36f909203341d222b44db636000000000000000000000079000000006afebffd000000000000000285a0cb7d96eee62864afdea44cd782dc29b2372f0000000000000000000000000000000000000000cf8a379dbbb6bf3907ca5cc59036d68247f5ee7a2595f21412494b84ce6f75e04e6e11e4dbb14ca37da22bf01d866970f8351579013db4b76b15e012a29abebf0100000000000000'
  from: '0x764a08952b03246cd43ee181c5f84b52bd3fe7e1'
  at: 26433852
  reverts_with: SigningAuthority claims are disabled
  says: the same call with one signature byte changed is refused
  for:
  - what
- id: claim-override
  call: '0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2'
  data: '0x4f338a20000000000000000000000000e7fe18a7f2d999526513e4a6bc2a109cd652fce800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009963739dc41ea51fbc36f909203341d222b44db636000000000000000000000079000000006afebffd000000000000000285a0cb7d96eee62864afdea44cd782dc29b2372f0000000000000000000000000000000000000000cf8a379dbbb6bf3907ca5cc59036d68247f5ee7a2595f21412494b84ce6f75e04e6e11e4dbb14ca37da22bf01d866976f8351579013db4b76b15e012a29abebf0100000000000000'
  from: '0x764a08952b03246cd43ee181c5f84b52bd3fe7e1'
  at: 26433852
  override:
    '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: No issuer confirmation for modifyApproverArray
  says: with the stored authority replaced by another address in storage, the same real call is refused
  for:
  - justification
  - what
- id: addsub-other
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0xd3455fbb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000c0ffee01'
  reverts_with: Called by non-authority
  says: a direct subject change from another caller is refused
  for:
  - what
- id: direct-call
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0xd3455fbb00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x63739dc41ea51fbc36f909203341d222b44db636'
  is: 0x
  says: the authority's own direct subject change succeeds
  for:
  - what
- id: setter-auth
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0xe7796f3300000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x63739dc41ea51fbc36f909203341d222b44db636'
  is: 0x
  says: the authority can stage a pending authority by a direct call
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0xe7796f3300000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Called by non-authority
  says: no other caller can name a pending authority
  for:
  - what
- id: accept-pending
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0x1580798f'
  from: '0x16586b7ab63f353cfa18bb73ec00eb98d07fc68b'
  is: 0x
  says: the staged pending authority can complete the rotation by calling acceptAuthority
  for:
  - action
  - justification
  - what
- id: accept-other
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0x1580798f'
  reverts_with: Invalid sender to accept authority
  says: no other caller can complete the rotation
  for:
  - what
- id: init-auth
  call: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  data: '0x19ab453c00000000000000000000000016586b7ab63f353cfa18bb73ec00eb98d07fc68b'
  reverts: true
  says: the only other authority writer reverts while an authority is set
  for:
  - notes
- id: no-1271
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - notes
- id: no-1271-oz
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 630b135d3f60e10b
  absent: true
  says: no OpenZeppelin 5.6 shifted ERC-1271 check in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4ef190de1c6b0e9eee97faaed0a49de197c484bc'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under the change ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: tx-used
  tx: '0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762'
  to: '0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2'
  ok: true
  says: the real call of 2026-11-17 succeeded, sent to the system's forwarder
  for:
  - evidence-2
  - what
- id: event-used
  logs: '0xa8313cdd022a126b1cb93aa1b45fcbeeb5758863'
  topic: '0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01'
  from: 26433853
  to: 26433853
  count: 1
  has: 63739dc41ea51fbc36f909203341d222b44db636
  says: in that call this contract emitted its add event, which names the stored authority
  for:
  - evidence-2
  - what
- id: router-code
  code: '0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2'
  is: contract
  bytes: 116
  says: the call's entry point is a forwarder with the same 116-byte code
  for:
  - notes
- id: router-target
  bytecode: '0xe780ea0f8ff99d4d3c86f0e2b392de67f45106c2'
  has: 2aec653485e221704a4cd0d6edff0f14a03c66a3
  says: it delegates to a sibling implementation, not the code this card reads
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a8313cdd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice on the copy shown in use of the 116-byte
    proxy family. Subject changes take only the stored authority key''s signature (slot 2, keyless at the block,
    never sent a transaction), so that key''s holder should rotate before its account takes real code; a 7702 delegation
    keeps the checks passing. The signed path was still armed on 2026-11-18 (a rerun of the real 2026-11-17 call
    reverts only on its own claim state), and the two-step replacement (setAuthority from the authority, then acceptAuthority
    by the staged pending authority) works at the pinned block; after a migration the authority''s direct calls
    still work, so the rotation is advice, not a deadline. Card stays a candidate on open questions (key holders,
    which service relies on the authority, other copies'' use).'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and the tx trace settle every claim: the checker recovers the slot-2 authority (replacing it refuses the call), direct calls are authority-only, rotation works, and the signed path is live."
  claims: "09c126e1e6e815b3ec9436e4dbd7c76ab121e7accfede4af03300a1e66e16b6c"
related: []
---

## What happens

Subject changes need the stored authority: its call or signed claim; a 2026-11-17 call added one. If that account takes real code, its signature stops counting; a 7702 delegation still recovers. The key is replaceable first: the authority stages a pending one, which accepts it; one is staged.

## Evidence

- The [code this address runs](https://etherscan.io/address/0x4ef190de1c6b0e9eee97faaed0a49de197c484bc#code) checks signed changes against the authority it stores.
- [A signed claim call](https://etherscan.io/tx/0x2cc159025f4f3171636e19cf09c1bb45026e931fada22a164bc265803c0b3762) succeeded, and this contract's event names the stored authority.

## Reviewer notes

### Mechanism

A 116-byte forwarder delegating every call to fixed code at 0x4ef190de (unverified; read from bytecode). Slot 2 holds the authority (0x63739dc4…), slot 3 a pending authority. The two signed subject functions hash an action tag with this address and the subject, then read slot 2 and hand that address to one claim checker. The checker parses the claim (a nonce, the subject, a signature and more) and recovers it with ecrecover - the code's only cross-contract call, forwarding all remaining gas - refusing a signature that does not recover to the expected key. Replayed one block before it was mined, the real call of 2026-11-17 succeeds as sent, is refused with one signature byte changed, and is refused with the stored authority replaced in storage. Direct addSubject and removeSubject require the authority as caller. setAuthority(address,address), authority-only, writes the pending slot (and the authority slot when its second word is non-zero); acceptAuthority lets only the pending address take over; acceptAuthorityWithSignature(bytes) does the same from the pending's signature; newAuthority() returns the pending. One further setter writes the authority only while slot 2 is empty. The real call entered through 0xe780ea0f, a forwarder with the same 116-byte code pointing at a sibling implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the code, plain or shifted, and the only cross-contract call is the recovery's staticcall.
- Ruled out: No fixed gas amount (the recovery forwards all remaining gas) and no sender-gas-limit failure (the real call succeeded as sent).
- Ruled out: The key is set, keyless and has never sent a transaction, so it is presumed live.
- Ruled out: The only other authority writer sets it only while none is set; it reverts while one is set.
- Ruled out: The authority keeps direct calls (its own subject changes and the setter); the notice covers only its signed claims.
- Ruled out: The claim is checked and applied in the same call; no party is shown to rely on a later on-chain check, so this stays a notice.
- Ruled out: This card is this address alone: its sibling copy was removed as not in use, and the real call's entry point is a forwarder to a sibling implementation.

### Questions

- Who holds the authority key and the staged pending key is not established: both accounts have never sent a transaction.
- Which service relies on this authority's decisions is not established.
- Whether any other address running this code is in use is not established here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
