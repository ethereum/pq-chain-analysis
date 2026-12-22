---
id: contract-0dfa3856-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  code: bytecode
  code_url: https://etherscan.io/address/0x0dfa38568bbaefa87cac4f5ef7376786870da036#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: valid
  call: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  says: a permit signed by the owner's key is accepted
  data: '0xd505accf000000000000000000000000f58d28f91ec8d09361c198f74ee7c2647111c23e000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc4d47378885744e7c7e1a6608c15146699adfe31121454e050b0a7f7f2d7ce8c1709816d0fd7e7742134cc561d2874c744e7bb75c429e0d21c2aaed02d6831f9'
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: nostub
  call: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc4d47378885744e7c7e1a6608c15146699adfe31121454e050b0a7f7f2d7ce8c'
  - '0x1709816d0fd7e7742134cc561d2874c744e7bb75c429e0d21c2aaed02d6831f9'
  reverts: true
  says: the same signature naming another owner is refused
  for:
  - justification
  - what
- id: stub
  call: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc4d47378885744e7c7e1a6608c15146699adfe31121454e050b0a7f7f2d7ce8c'
  - '0x1709816d0fd7e7742134cc561d2874c744e7bb75c429e0d21c2aaed02d6831f9'
  reverts: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the identical call is still refused when that owner's code answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: noerc1271
  selector: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - what
- id: approve
  call: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0xf58D28f91ec8d09361C198f74eE7C2647111c23E'
  is: true
  says: approve from the holder itself is accepted
  for:
  - justification
  - what
- id: supply
  call: '0x0dfa38568bbaefa87cac4f5ef7376786870da036'
  fn: totalSupply()(uint256)
  says: tokens exist
  is: '1393796574908163946356000838784596303675393'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0dfa3856, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit has no ERC-1271 branch,
    approve works; refuter agreed (the card leaves what the team can do empty).'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid/nostub/stub show owner-key permit accepted and an ERC-1271 owner's code is not asked; approve from holder works; supply and accepted permit state the path is live."
  claims: "de2e6ac633149df2265ac3f9cf2b2ce6bbcf4469d57bb39dc8938340ab04a0ce"
related: []
---

## What happens

The token accepts a permit signed by the owner's own key, and asks no ERC-1271 contract for any owner. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. The path is live: tokens exist and a valid signature is accepted.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0dfa38568bbaefa87cac4f5ef7376786870da036#code): a valid permit passes, and the same signature for an owner answering the ERC-1271 magic value is refused.

## Reviewer notes

### Mechanism

valid: a permit signed by a throwaway key passes. nostub: the same signature naming another owner reverts. stub: the identical call with that owner holding code that answers the ERC-1271 magic value still reverts. noerc1271: the ERC-1271 selector is absent from the code. approve: the direct call from a holder is accepted. supply: totalSupply is nonzero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub and noerc1271 show an owner with code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
