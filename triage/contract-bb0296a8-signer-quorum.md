---
id: contract-bb0296a8-signer-quorum
format: 2
title: "LayerZero verifier signs off messages on two of three ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged signer keys verify a fake message; each app that uses this verifier can choose another."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbb0296a89221ba6d370414f064f5924e3c3a7956#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a verifier that checks post-quantum signatures, and have the apps that use this one switch."
evidence_level: onchain
checks:
- id: "real"
  call: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  data: "0xed516d5190324536a4420d5fb0fb39bea7c910457c01b2beec276558f1a4a3c4b04a6a2a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000082577d9f3448ff710e62d4d8fab4844f22ef4e8cb8696974d92e453705ab8456ac515fb2f1c6fa0554204f641cd67d9ddae5a358d2afcdd1f8eca7240f90f25fa61ccf2bb0b613bb830da3aabb0674de8cf0b89bf7997cc84cf0ff5b49944bf96ba450cecf0f17a2c0752a30817b02c8b74ffb55aef5700d46f4063098cfb3f7660d1b000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the signatures of a real verification pass the contract's check"
  for:
  - what
  - evidence-1
- id: "altered"
  call: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  data: "0xed516d5190324536a4420d5fb0fb39bea7c910457c01b2beec276558f1a4a3c4b04a6a2a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000082577d9f34480f710e62d4d8fab4844f22ef4e8cb8696974d92e453705ab8456ac515fb2f1c6fa0554204f641cd67d9ddae5a358d2afcdd1f8eca7240f90f25fa61ccf2bb0b613bb830da3aabb0674de8cf0b89bf7997cc84cf0ff5b49944bf96ba450cecf0f17a2c0752a30817b02c8b74ffb55aef5700d46f4063098cfb3f7660d1b000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "with one digit changed, they do not"
  for:
  - what
  - evidence-1
- id: "real-tx"
  tx: "0xa473d164f5304ffd3b5be1ca2328c677ebcbfc5e2ed921f254ac8e2a18ce89c4"
  to: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  ok: true
  says: "the verification succeeded on chain"
  for:
  - evidence-1
- id: "need"
  call: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  fn: "quorum()(uint256)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-2
- id: "signers"
  call: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  data: "0x46f0975a"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002efc30b8b9ba49286edbb5913b534f7dc42c9127000000000000000000000000b4c61d8baeff9dfb7354f160aef98dd9d62846af000000000000000000000000d32cbf50f47d45ee52bad6525a3ebabb1b9439c6"
  says: "three signers are set"
  for:
  - evidence-2
- id: "admin"
  call: "0xbb0296a89221ba6d370414f064f5924e3c3a7956"
  fn: "admins(address)(bool)"
  args: ["0xbe9eff3bb14c139d85312e480ce39608861346dd"]
  is: true
  says: "one account is an admin"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is a message verifier for LayerZero. It marks a message as genuine when two of its three signers have signed it with ECDSA. A quantum attacker who derives two keys can have a fake message verified for any app that relies on this verifier.

## Evidence

- The signatures of [a real verification](https://etherscan.io/tx/0xa473d164f5304ffd3b5be1ca2328c677ebcbfc5e2ed921f254ac8e2a18ce89c4) pass its check; with one digit changed they don't.
- The verifier has [three signers](https://etherscan.io/address/0xbb0296a89221ba6d370414f064f5924e3c3a7956) and needs two.

## Reviewer notes

### Mechanism

Unverified code; read from a decompilation and calls. 0x2d80eb36 takes calls, each with an expiry and a blob of 65-byte signatures, recovers each signer, needs quorum() of them and then calls LayerZero's receive library. An admin can change signers and the quorum. The contract holds nothing. Rated MEDIUM (exposure rubric, step 3): each app that uses it switches its verifier.

### Checks

- eth_getCode at block 26,700,000: 7,523 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xbb0296a89221ba6d370414f064f5924e3c3a7956: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
