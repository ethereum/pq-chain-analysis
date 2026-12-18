---
id: contract-bb49b456-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb49b45624226f194d6f8a4b55e7e04ba0124c15#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set allowances with approve from the account itself, not permit, before that account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  is: contract
  bytes: 10346
  says: the address holds 10,346 bytes of contract code
  for:
  - evidence-2
- id: supply
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply reads 0
  for:
  - what
- id: nonce
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: nonces(address)(uint256)
  args:
  - '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  is: 0
  says: the permit nonce of the throwaway owner reads 0, the value its signature commits to
  for:
  - notes
- id: permit-ok
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x879dd6bf8fddfdf641c10ada02d86563fe0fceeb0f786cb56c70a50a489636e9'
  - '0x22c27a69509584e9b74eebb4ac46d0b25fdc9420032a6f94f7643f166f5525f8'
  says: a permit signed by the owner's own key (nonce 0, largest deadline) runs without reverting for an owner with
    no code
  is: ''
  for:
  - evidence-1
  - what
- id: permit-ok-stub
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x879dd6bf8fddfdf641c10ada02d86563fe0fceeb0f786cb56c70a50a489636e9'
  - '0x22c27a69509584e9b74eebb4ac46d0b25fdc9420032a6f94f7643f166f5525f8'
  says: 'the same call runs without reverting when the owner''s address holds code that answers ERC-1271 (changed:
    code at the owner)'
  is: ''
  override:
    '0xc94f1102ed587859b82d748d0aed5f9174cf9882':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xec5a43d4e7b76f50f2fe7c6d5bf3ddc0e9a40539946c05161cc971d8b2ff0fe8'
  - '0x3b0844ffb454e03ca1b41589bde31b0a413ca0f7f123878e69b567f4734ffc28'
  says: the same permit signed by a different key reverts for an owner with no code
  reverts_with: '0x4b800e46'
  for:
  - what
- id: permit-bad-stub
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xec5a43d4e7b76f50f2fe7c6d5bf3ddc0e9a40539946c05161cc971d8b2ff0fe8'
  - '0x3b0844ffb454e03ca1b41589bde31b0a413ca0f7f123878e69b567f4734ffc28'
  says: 'the same call signed by a different key still reverts when the owner''s address holds code that answers
    ERC-1271 (changed: code at the owner)'
  reverts_with: '0x4b800e46'
  override:
    '0xc94f1102ed587859b82d748d0aed5f9174cf9882':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - justification
  - what
- id: stub1271
  call: '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1234'
  is: '0x1626ba7e'
  override:
    '0xc94f1102ed587859b82d748d0aed5f9174cf9882':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the code placed at the owner answers any ERC-1271 request with the magic value
  for:
  - evidence-1
  - what
- id: approve
  call: '0xbb49b45624226f194d6f8a4b55e7e04ba0124c15'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 5
  from: '0xc94f1102ed587859b82d748d0aed5f9174cf9882'
  is: true
  override:
    '0xc94f1102ed587859b82d748d0aed5f9174cf9882':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner's own approve call, sent from an address holding that code, succeeds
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
- who: r-0xbb49b456, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-ok-stub and permit-bad/permit-bad-stub (one variable changed: owner code) show ecrecover-only permit, live at the block; approve with code succeeds."
  claims: "4ef72ab56adc5e96b190a72ff868e5e976ab149ec9b7a19f5bce486be4518949"
related: []
---

## What happens

Total supply reads 0. A permit with a valid signature is accepted, even for an owner address holding code; one signed by another key is refused even if that code answers ERC-1271. Once an owner's account takes real code, EIP-8151 stops its permit; its own approve call still works.

## Evidence

- [The contract](https://etherscan.io/address/0xbb49b45624226f194d6f8a4b55e7e04ba0124c15#code) accepts a valid permit signature and refuses another key's, also for an owner address holding ERC-1271 code.
- [The same address](https://etherscan.io/address/0xbb49b45624226f194d6f8a4b55e7e04ba0124c15) answers approve from an owner address holding code with success.

## Reviewer notes

### Mechanism

permit-ok and permit-ok-stub: the same valid permit runs with and without code at the owner. permit-bad and permit-bad-stub: a signature by another key reverts in both, so an owner address holding code that answers the magic value (stub1271) is not asked. approve: the direct call from such an address succeeds. supply: reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-bad-stub with stub1271: the owner's code that answers the magic value does not make a bad signature pass, so no ERC-1271 branch is asked for owners with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
