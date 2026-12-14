---
id: bridgeback-3e830688-rotate-signer-before-migrating
format: 2
title: BridgeBack signed paths are dormant; keys need rotating if reopened
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: both signed functions revert today (no code at their targets); the owner can replace the
  keys first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  name: BridgeBack
  code: verified
  code_url: https://etherscan.io/address/0x3e8306883c82f05eb451e8bd701649fecc8e65ae#code
  copies: 2
  family: c52d102fa4b50765f31e48eb185e6f9b
  upgradeable: 'no'
  admin: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the targets are ever deployed, replace each signer key with setSignerCubs or setSignerOGs before its
  holder moves to real code.
evidence_level: source
checks:
- id: cubs
  source: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  file: contracts/BridgeBack.sol
  lines:
  - 51
  - 58
  has: signerCubs !=
  says: bridgeBackCubs reverts unless the ECDSA-recovered signer equals the stored signerCubs
  for:
  - evidence-1
  - what
- id: ogs
  source: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  file: contracts/BridgeBack.sol
  lines:
  - 69
  - 76
  has: signerOGs !=
  says: bridgeBackOGs reverts unless the ECDSA-recovered signer equals the stored signerOGs
  for:
  - evidence-2
  - what
- id: setc
  source: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  file: contracts/BridgeBack.sol
  line: 103
  has: function setSignerCubs(address _signer) external onlyOwner
  says: the owner can replace signerCubs
  for:
  - action
  - justification
  - what
- id: seto
  source: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  file: contracts/BridgeBack.sol
  line: 107
  has: function setSignerOGs(address _signer) external onlyOwner
  says: the owner can replace signerOGs
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  fn: owner()(address)
  is: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: cubs-addr
  call: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  fn: cubs()(address)
  is: '0x23b44454ff26909f388c160a8001957af9c486f3'
  says: the contract's Cubs target is 0x23b4...86f3
  for:
  - what
- id: cubs-empty
  code: '0x23b44454ff26909f388c160a8001957af9c486f3'
  is: empty
  says: the Cubs target has no code at the block, so bridgeBackCubs reverts at its final call
  for:
  - justification
  - what
- id: og-addr
  call: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  fn: ogBridge()(address)
  is: '0x551c146c400aff31c8dc0721432eb88b9259212c'
  says: the contract's OG bridge target is 0x551c...212c
  for:
  - what
- id: og-empty
  code: '0x551c146c400aff31c8dc0721432eb88b9259212c'
  is: empty
  says: the OG bridge target has no code at the block, so bridgeBackOGs reverts at its final call
  for:
  - justification
  - what
- id: cubs-call
  source: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  file: contracts/BridgeBack.sol
  line: 60
  has: cubs.bridgeBack(tokens, msg.sender);
  says: bridgeBackCubs ends in a high-level call to that target
  for:
  - what
- id: og-call
  source: '0x3e8306883c82f05eb451e8bd701649fecc8e65ae'
  file: contracts/BridgeBack.sol
  line: 78
  has: ogBridge.bridgeBack(tokens, msg.sender);
  says: bridgeBackOGs ends in a high-level call to that target
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e830688, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: path-closed: cubs 0x23b4…86f3 and ogBridge 0x551c…212c have no code at block 26438999 and cannot
    be changed, so bridgeBackCubs/OGs always revert; the card''s claims what-1, what-2, justification and action
    are false; remove or re-state as a dead contract (the card was edited after this answer)'
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeBack (verified): bridgeBackCubs and bridgeBackOGs need a signature from a stored signer
    key (ECDSA, owner-replaceable by setSignerCubs/setSignerOGs), then end in a high-level call to a contract (0x23b44454...,
    0x551c146c...) that has no code at the block, so both revert for everyone: PQ-17 INFORMATIONAL, was LOW, and
    the card says the signed paths are dormant (checks cubs-empty, og-empty). The refuter disagreed with the first
    form (the path was called live); I restated it with the two empty-target checks and a reviewer accepted.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 45-79 end in high-level calls to cubs/ogBridge, whose targets have no code (cubs-empty, og-empty), so both signed paths are dormant; owner setters at 103-109 replace the keys."
  claims: "006488868e17abff324b44e5272b6062ff1930df788c805a3e293829c94eb9c1"
related: []
---

## What happens

Both signed functions need a signature from a stored signer key (ECDSA), then call a contract that has no code at the block, so both revert for everyone. If code is deployed at those targets and a signer's account takes real code, its signatures stop counting; the owner can replace either key.

## Evidence

- [bridgeBackCubs](https://etherscan.io/address/0x3e8306883c82f05eb451e8bd701649fecc8e65ae#code) compares the ECDSA-recovered signer with the stored signerCubs.
- [bridgeBackOGs](https://etherscan.io/address/0x3e8306883c82f05eb451e8bd701649fecc8e65ae#code) does the same with signerOGs.

## Reviewer notes

### Mechanism

bridgeBackCubs (BridgeBack.sol lines 45-61) and bridgeBackOGs (63-79) recover the signer of a message over tokens, nonce and msg.sender with ECDSA and revert unless it equals signerCubs or signerOGs. Both are stored; setSignerCubs and setSignerOGs (103-109) are onlyOwner. The owner is an EOA with nonce 1359 at the block; both signers are EOAs that have never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no ERC-1271 path: both functions only call ECDSA recover (lines 51-58, 69-76).
- Ruled out: no fixed gas to ecrecover: the library call passes no gas amount.
- Ruled out: holdings and what the downstream calls release were not read, so the card makes no claim about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
