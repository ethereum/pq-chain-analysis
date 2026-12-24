---
id: contract-00000000008d-owner-ecdsa-keys
format: 2
title: "Shared vault acts on two of three ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Two forged signer keys move what the vault holds; the signers can replace keys, not the scheme."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00000000008dc0dd5448646392332af924e2aa14"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000008dc0dd5448646392332af924e2aa14#code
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
action: "Move to a wallet that checks post-quantum signatures before putting funds in this one."
evidence_level: bytecode
checks:
- id: "quorum"
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "the stored quorum of signatures is 2"
  for:
  - evidence-1
  - evidence-2
  - what
  - justification
  - action
- id: "create"
  tx: "0xb75a98ddd8840d9e17cd0d51f7252696fb2df82c78e657bcb08849fa1cc4fc52"
  ok: true
  says: "the creation transaction, whose constructor input names three signers and a quorum of 2"
  for:
  - evidence-1
- id: "auth-s1"
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0x8eb5ec27e028334dbe987686eb46d04031d07f028cb01145a68010b9b5ff2d02"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "signer 0x0000000000… is still authorized at the block"
  for:
  - evidence-1
  - what
- id: "auth-s2"
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0xc780a856026eb104399822bdab9bca31dbdf053b2910bb5394f6cf4994619fea"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "signer 0x0000000000… is still authorized at the block"
  for:
  - evidence-1
  - what
- id: "auth"
  bytecode: "0x00000000008dc0dd5448646392332af924e2aa14"
  has: "61646472657373206973206e6f7420617574686f72697a656420746f20626520"
  says: "signatures are checked against a stored set of authorized addresses"
  for:
  - evidence-2
  - what
- id: "ecdsa"
  bytecode: "0x00000000008dc0dd5448646392332af924e2aa14"
  has: "45434453413a20696e76616c6964207369676e6174757265"
  says: "signatures are recovered with ECDSA"
  for:
  - what
- id: "auth-s3"
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0x9bb984cc4dc4d52613ddc1e1d451f51349f12dbeea7c5ddcfab78ec48fd5a31b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "signer 0x0000000000… is still authorized at the block"
  for:
  - what
- id: "rotate"
  says: "a quorum-signed function sets an address's authorization"
  bytecode: "0x00000000008dc0dd5448646392332af924e2aa14"
  has: "63ecb12e90"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-00000000008d-rotate-signer-before-migrating
---

## What happens

This vault runs a call when two of its three authorized signers have signed it with ECDSA. A quantum attacker who derives two of those keys can move whatever the vault holds and change who is authorized. It holds nothing at the block.

## Evidence

- The [creation transaction](https://etherscan.io/tx/0xb75a98ddd8840d9e17cd0d51f7252696fb2df82c78e657bcb08849fa1cc4fc52) names the three signers and a quorum of two.
- The code checks each signer against its [stored list](https://etherscan.io/address/0x00000000008dc0dd5448646392332af924e2aa14) and needs a quorum of two.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompile. Function 0xecb12e90, itself quorum-signed, sets an address's authorization. Rated MEDIUM (exposure rubric, step 3): the signers have to move to a new wallet.

### Checks

- eth_getCode at block 26,700,000: 4,922 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x00000000008dc0dd5448646392332af924e2aa14: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
