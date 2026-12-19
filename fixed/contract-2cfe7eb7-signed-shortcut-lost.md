---
id: contract-2cfe7eb7-signed-shortcut-lost
format: 2
title: GUILTY token holders lose permit when their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only permit; approve still sets an allowance by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cfe7eb76b1e4cd32ea4dda238af3dddba839a56'
  code: bytecode
  code_url: https://etherscan.io/address/0x2cfe7eb76b1e4cd32ea4dda238af3dddba839a56#code
  proxy_of: '0xbc0e23622961846d9111ebe6c26724e632538fbd'
  copies: 2
  family: 97cde16861ee550c7de3e4cdbba1cdb6
  upgradeable: 'yes'
  admin: '0xc1beec7da01c7c0996dbee729140d899d461d329'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xbc0e23622961846d9111ebe6c26724e632538fbd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has a permit function
  for:
  - evidence-1
  - what
- id: permit-str
  bytecode: '0xbc0e23622961846d9111ebe6c26724e632538fbd'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the implementation code holds the text ''ERC20Permit: invalid signature'''
  for:
  - evidence-1
  - what
- id: ecdsa-str
  bytecode: '0xbc0e23622961846d9111ebe6c26724e632538fbd'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation code holds the ECDSA library''s text ''ECDSA: invalid signature'''
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xbc0e23622961846d9111ebe6c26724e632538fbd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xbc0e23622961846d9111ebe6c26724e632538fbd'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x2cfe7eb76b1e4cd32ea4dda238af3dddba839a56'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: permit-tx
  tx: '0x3d02f8df16431edf571cdb524f9678dd3e9e67b7f3099e4dbbf7923396484396'
  to: '0x2cfe7eb76b1e4cd32ea4dda238af3dddba839a56'
  ok: true
  says: a permit call to this token succeeded
  for:
  - evidence-2
  - what
- id: approve-tx
  tx: '0x626e9e0165aecd0a802eb6b83afc640b6a71c1ee9cd6d34e4f0efe30a8d0d157'
  to: '0x2cfe7eb76b1e4cd32ea4dda238af3dddba839a56'
  ok: true
  says: a direct approve call to this token succeeded
  for:
  - action
  - evidence-3
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cfe7eb7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: GUILTY permit is ECDSA-only, direct approve open, not paused; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2fd881b261666e0a675b090c8612a7fd9d8eb23d4b29676f65395460072ba1ea"
related: []
---

## What happens

GUILTY is an upgradeable token whose permit sets an allowance from the holder's ECDSA signature; approve does the same by a direct call. Permit stops working for holders whose accounts take real code; an EIP-7702 delegation keeps working. The token is not paused; permit was used in December 2023.

## Evidence

- The [implementation code](https://etherscan.io/address/0xbc0e23622961846d9111ebe6c26724e632538fbd#code) has permit with ECDSA error strings and no ERC-1271 selector.
- A [permit call](https://etherscan.io/tx/0x3d02f8df16431edf571cdb524f9678dd3e9e67b7f3099e4dbbf7923396484396) succeeded in December 2023.
- A [direct approve call](https://etherscan.io/tx/0x626e9e0165aecd0a802eb6b83afc640b6a71c1ee9cd6d34e4f0efe30a8d0d157) succeeded in September 2026.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code (17,260 bytes, hash matching the dossier). That code is an OpenZeppelin-style upgradeable ERC-20 with Pausable, Ownable, UUPS upgrade and a swap tax. permit (0xd505accf) checks the deadline, recovers the signer with ECDSA (strings 'ERC20Permit: invalid signature', 'ECDSA: invalid signature' in the code; ecrecover in the decompiled reading) and compares it with the owner argument, then sets the allowance. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder. approve (0x095ea7b3) sets the same allowance from msg.sender with no signature. Judged from bytecode and a decompiler's reading.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the implementation code.
- Ruled out: a closed path: paused() is false at the block, and a permit transaction to this address succeeded in December 2023.
- Ruled out: a direct path missing: approve exists and a direct approve transaction succeeded in September 2026.
- Ruled out: an effect with nobody migrating: the recovery is the compiler's ecrecover, which forwards all gas; the dossier lists no replay and no fixed gas constant.
- Ruled out: a signature rechecked later: a permit is used once when submitted and only sets an allowance.

### Questions

- Whose are the GUILTY tokens the address holds on itself (449,877,921,042 GUILTY at the block): tax collected for the owner's treasury, or users'? The code is unverified, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
