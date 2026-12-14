---
id: contract-4d7564f1-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed permits here
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  code: bytecode
  code_url: https://etherscan.io/address/0x4d7564f1272e24111280918b8ae4df9953a6253f#code
  copies: 2
  family: 1c16d51f120ddcadb60f28d15f354567
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: false
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-approve
  selector: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: approve(address,uint256)
  absent: false
  says: the code has a direct approve function
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer contract through the legacy ERC-1271
  for:
  - evidence-1
  - what
- id: permit-bad-sig
  call: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signa'
  says: a permit whose signature is not the owner's is refused
  for:
  - justification
  - what
- id: approve-direct
  call: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a holder approves a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: permit-signed
  call: '0x4d7564f1272e24111280918b8ae4df9953a6253f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x13acc3beafb5cf2832be52a6b16de38cccc8e57a'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 28
  - '0xac09cac354dd2e3f070da4bbec0e911d5d18b1c5b2338d4d3f5270d98e8e9aab'
  - '0x41ce4f3cf7cc8c35940a6847bc548861dad5f7e7bad44eb27391789ef43556a9'
  is: ''
  says: a permit signed with ECDSA by the owner's own key is accepted
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d7564f1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: a forged permit reverts and an owner-signed permit passes,
    beside approve for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    a candidate at bytecode level. The refuter agreed after two reads; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a forged permit reverts and an owner-signed one passes (permit-bad-sig, permit-signed), no ERC-1271 (no-1271); a direct approve returns true (approve-direct)"
  claims: "04a735ab65390a4791d239206b53199857f49784f8f4970bf3713496524cc8e7"
related: []
---

## What happens

A holder can let a spender use its balance by a signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [The contract's code](https://etherscan.io/address/0x4d7564f1272e24111280918b8ae4df9953a6253f#code) has permit and approve, and never asks a signer contract through isValidSignature.

## Reviewer notes

### Mechanism

The code is unverified and no decompiled reading exists, so the path is judged from the runtime code and read-only calls. permit (EIP-2612 selector 0xd505accf) is in the code; a permit for a holder with a signature that is not the holder's reverts with an ERC20Permit invalid-signature reason, while a permit signed with ECDSA by a throwaway key for its own address is accepted, so the signer is recovered with ECDSA and compared with the owner. approve (0x095ea7b3) is in the code and returns true from any address with no signature. Neither ERC-1271 selector is in the code, so a holder whose account takes real code has no signed path left, while approve stays open to it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code; neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: verified source; Sourcify and Etherscan both answer that this address has none (asked 2026-12-14).
- Ruled out: a set-aside as unreviewed; the address had 2 calls in the 90 days to the block, so it shows use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
