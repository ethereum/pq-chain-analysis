---
id: tokenv2-b5a2f378-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; the holder's direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5a2f3787fcfb8caf19d84b27fef91f91e451111'
  name: TokenV2
  code: verified
  code_url: https://etherscan.io/address/0x035e01f2b7f3d1205fd4128399f240eef4afbf6c#code
  proxy_of: '0x035e01f2b7f3d1205fd4128399f240eef4afbf6c'
  copies: 223
  family: 52cf00c3cf81e691447b5efacbd432b2
  upgradeable: 'no'
  admin: '0x295f1c1f486e74f98e3be18f02a530135cc2c8ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve directly instead of signing permits before moving the account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x035e01f2b7f3d1205fd4128399f240eef4afbf6c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x035e01f2b7f3d1205fd4128399f240eef4afbf6c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - what
- id: valid
  call: '0xb5a2f3787fcfb8caf19d84b27fef91f91e451111'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x741c18206c8573c49b7ee6645ed2b30829887bd8a22610edc5439b5aef427327'
  - '0x5b46ba784bbdccf996b9d919329e237fe34128b8e35ca4d26f4abfdc5a4e5dd8'
  is: []
  says: a valid permit signature by a throwaway owner is accepted
  for:
  - what
- id: bad
  call: '0xb5a2f3787fcfb8caf19d84b27fef91f91e451111'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0ef8606910fa46e1a7654028abfd6ccc5d73ad4bcb46862cdb5eac76f9a8ffc1'
  - '0x32be8c9a741e9d61c8807e03c3f4553ba536bdfcaff082f408267e30b9efcf8b'
  reverts_with: '0x4b800e4600000000000000000000000015bc3e4f8b9df7564badbbb2f38d2fc228c6cc36000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7'
  says: a signature by another key is refused with the invalid-signer error
  for:
  - what
- id: badstub
  call: '0xb5a2f3787fcfb8caf19d84b27fef91f91e451111'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0ef8606910fa46e1a7654028abfd6ccc5d73ad4bcb46862cdb5eac76f9a8ffc1'
  - '0x32be8c9a741e9d61c8807e03c3f4553ba536bdfcaff082f408267e30b9efcf8b'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000015bc3e4f8b9df7564badbbb2f38d2fc228c6cc36000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7'
  says: the same call is still refused when the owner address holds code that answers ERC-1271
  for:
  - what
- id: approve
  call: '0xb5a2f3787fcfb8caf19d84b27fef91f91e451111'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: 'true'
  says: the owner's direct approve call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb5a2f378, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:64-65); valid accepted, badstub refused despite ERC-1271 stub, direct approve ok"
  claims: "a1bdd9b69bb6800ccb9bfffe85af9483caec3f92cbaddd6d39c141f06d702a83"
related: []
---

## What happens

Permit accepts a signature only when it recovers to the owner's own address; an owner address that holds code is not asked through ERC-1271. A valid signature is accepted at the pinned block. A holder whose account takes real code can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x035e01f2b7f3d1205fd4128399f240eef4afbf6c#code) recovers the signer with ECDSA and compares it to the owner.

## Reviewer notes

### Mechanism

recover and cmp show the signer is recovered by ECDSA and compared to the owner; bad and badstub show an owner address holding code is refused the same way; valid shows a good signature passes; approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 223 addresses run this code.
- Ruled out: an ERC-1271 branch: badstub refuses a bad signature even when the owner address answers ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
