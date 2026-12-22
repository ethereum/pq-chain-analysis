---
id: contract-16c4d5d5-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign links stop working if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the campaign master can add another signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  code: bytecode
  code_url: https://etherscan.io/address/0x16c4d5d593511805ed4d4c607d405c3a0d61505c#code
  proxy_of: '0xc3213f9b6860dc4e5b2ad9c169a8f6aee30da420'
  copies: 16
  family: f829a43a413805efd95fe32ff52de2d6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addSigner and reissue open links before the master account takes real code.
evidence_level: bytecode
checks:
- id: sig-recover
  bytecode: '0xc3213f9b6860dc4e5b2ad9c169a8f6aee30da420'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code uses OpenZeppelin ECDSA recovery (its revert text is in the bytecode)
  for:
  - evidence-1
  - justification
  - what
- id: sel-verify
  selector: '0xc3213f9b6860dc4e5b2ad9c169a8f6aee30da420'
  fn: verifyLinkdropSignerSignature(uint256,address,uint256,uint256,address,bytes)
  says: the signer check function is in the code
  for:
  - evidence-1
  - what
- id: sel-add
  selector: '0xc3213f9b6860dc4e5b2ad9c169a8f6aee30da420'
  fn: addSigner(address)
  says: addSigner is in the code
  for:
  - action
- id: sel-remove
  selector: '0xc3213f9b6860dc4e5b2ad9c169a8f6aee30da420'
  fn: removeSigner(address)
  says: removeSigner is in the code
  for:
  - action
- id: master
  call: '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  fn: linkdropMaster()(address)
  is: '0xbb3d568d557857ca77772476ad6edee88a9bb430'
  says: the campaign master
  for:
  - what
- id: signer-master
  call: '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0xbb3d568d557857ca77772476ad6edee88a9bb430'
  is: 'true'
  says: the master is a stored signer
  for:
  - what
- id: master-code
  code: '0xbb3d568d557857ca77772476ad6edee88a9bb430'
  is: empty
  says: the master account has no code
  for:
  - what
- id: add-master
  call: '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  fn: addSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xbb3d568d557857ca77772476ad6edee88a9bb430'
  is: 'true'
  says: the master can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: add-other
  call: '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  fn: addSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: ONLY_LINKDROP_MASTER_OR_FACTORY
  says: other callers are refused
  for:
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  is: '0'
  says: the campaign holds no ETH
  for:
  - what
- id: paused
  call: '0x16c4d5d593511805ed4d4c607d405c3a0d61505c'
  fn: paused()(bool)
  is: 'false'
  says: the campaign is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-16c4d5d5-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of 0xc3213f9b. Decompiled: the signer check (verifyLinkdropSignerSignature and
    siblings) recovers the link signature with ecrecover (OpenZeppelin ECDSA, revert ''ECDSA: invalid signature'')
    and returns the stored isLinkdropSigner flag of the recovered address; claim functions require it. initialize
    marks the master (slot 1) as signer. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) change the set; addSigner
    accepts the master or the factory (slot 0). INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence,
    as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: ECDSA recovery against the stored signer set, the master is a codeless signer, the master can add a signer and others are refused, no ETH, not paused. PQ-17 migration-notice INFORMATIONAL with an addSigner rotation is right, and the open question about whose funds keeps it a candidate."
  claims: "c4d3e196dde11900b648aaaf54b764f574c1c9ea29403d5bb79ed2b834639561"
related: []
---

## What happens

This Linkdrop campaign pays claim links only when a stored signer key signed the link with ECDSA. The signer is the campaign master, an account without code. If that account takes real code, links it signed stop paying; an EIP-7702 delegation keeps working. It holds no ETH and is not paused.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc3213f9b6860dc4e5b2ad9c169a8f6aee30da420#code) recovers the link signature with ECDSA and accepts it if the signer is in the stored set.
- [Campaign](https://etherscan.io/address/0x16c4d5d593511805ed4d4c607d405c3a0d61505c#readContract): the master can add a signer; others are refused.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0xc3213f9b. Decompiled: the signer check (verifyLinkdropSignerSignature and siblings) recovers the link signature with ecrecover (OpenZeppelin ECDSA, revert 'ECDSA: invalid signature') and returns the stored isLinkdropSigner flag of the recovered address; claim functions require it. initialize marks the master (slot 1) as signer. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) change the set; addSigner accepts the master or the factory (slot 0). A simulated addSigner from the master at the block returns true; from another address it reverts ONLY_LINKDROP_MASTER_OR_FACTORY.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path: the decompiled signer check compares only the stored flag of the recovered address.
- Ruled out: a closed path: paused() is false and the master is an account without code that can still call addSigner.

### Questions

- Whose funds the links pay (the master's tokens by allowance or ETH sent to the campaign) is not shown by a check; the contract holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
