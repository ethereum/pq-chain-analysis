---
id: cometlivetest-1c141bec-signed-shortcut-lost
format: 2
title: CometLiveTest holders lose the signed allowance with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed allowance stops, and only for a holder whose account takes real code; allow keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c141bec22850e8d8d3b4993e1bbe4dbde2dc050'
  name: CometLiveTest
  code: verified
  code_url: https://etherscan.io/address/0x1c141bec22850e8d8d3b4993e1bbe4dbde2dc050#code
  copies: 7
  family: 88716fe06946ede87165311d7dc57035
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call allow directly before moving their accounts to real code; allowBySig stops working
  for them.
evidence_level: source
checks:
- id: allowbysig-live
  call: '0x1c141bec22850e8d8d3b4993e1bbe4dbde2dc050'
  fn: allowBySig(address,address,bool,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - true
  - 1
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x40622f2c'
  says: the signed allowance runs at the block and rejects a bad signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowbysig-selector
  selector: '0x8cf9815b402b2ccdc433e1bbc69c25e2ec25a031'
  fn: allowBySig(address,address,bool,uint256,uint256,uint8,bytes32,bytes32)
  says: the extension delegate carries the signed allowance
  for:
  - evidence-1
  - what
- id: allow-selector
  selector: '0x8cf9815b402b2ccdc433e1bbc69c25e2ec25a031'
  fn: allow(address,bool)
  says: the extension delegate carries the direct allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1c141bec22850e8d8d3b4993e1bbe4dbde2dc050'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c141bec-3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CometLiveTest reaches a signed allowance through its fallback to the extension delegate 0x8cf9815b,
    whose allowBySig recovers the owner and checks the stored userNonce; allow stays open. PQ-19 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. Correction: my first draft removed the row because no
    allowBySig was in the main contract''s source; the refuter showed the delegate''s code carries it and the call
    reverts BadSignatory at the block, so the row is a card again.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowBySig (0xbb24d994) runs through the extension delegate at the block and reverts BadSignatory on a bad signature; allow stays open through the same fallback."
  claims: "823b16d426abeea2bcb612092901e47c3b14554e1a0ade5de41443257fe36c0b"
related: []
---

## What happens

This Comet fork lets a holder allow a manager by an off-chain EIP-712 signature: allowBySig recovers the signer and requires it to equal the owner. A holder whose account takes real code recovers nothing, so the signed allowance stops; allow, a direct call, still works.

## Evidence

- [allowBySig](https://etherscan.io/address/0x1c141bec22850e8d8d3b4993e1bbe4dbde2dc050#code) runs at the block and rejects a bad signature with BadSignatory.
- [allow](https://etherscan.io/address/0x1c141bec22850e8d8d3b4993e1bbe4dbde2dc050#code) stays open through the same fallback, so the direct call remains.

## Reviewer notes

### Mechanism

CometLiveTest extends CometWithExtendedAssetList, whose fallback delegatecalls the immutable extensionDelegate (0x8cf9815b402b2ccdc433E1Bbc69C25E2ec25A031) for functions it does not implement. That delegate's code carries allowBySig (0xbb24d994), which recovers the owner with ECDSA and checks the stored userNonce, and allow (0x110496e5). At the block allowBySig reverts BadSignatory for a bad signature, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: no signed path: allowBySig is reachable through the fallback and rejects a bad signature at the block.
- Ruled out: a direct path for the same act: allow (0x110496e5) sets the same manager permission from the caller.
- Ruled out: an ERC-1271 path: no such selector is in the code that runs here.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
