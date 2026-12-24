---
id: officialguardian-030f85f9-signer-key
format: 2
title: "Loopring guardian contract approves on one manager's ECDSA key"
status: candidate
severity: MEDIUM
justification: "A forged manager key signs as guardian for every wallet that chose it; there is no upgrade."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  name: "OfficialGuardian"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have wallets replace this guardian with one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  file: "OfficialGuardian.sol"
  line: 1224
  has: "address signer = hash.recoverECDSASigner(_signature);"
  says: "the signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  file: "OfficialGuardian.sol"
  line: 1225
  has: "if (isManager(signer)) {"
  says: "the recovered address is tested against the managers"
  for:
  - evidence-1
  - what
- id: "body"
  source: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  file: "OfficialGuardian.sol"
  lines: [1209, 1231]
  has: "address signer = hash.recoverECDSASigner(_signature);"
  says: "the whole isValidSignature body recovers the signer with ECDSA, tests it with isManager and returns the magic value or 0"
  for:
  - evidence-1
- id: "managers"
  call: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  fn: "managers()(address[])"
  is: ["0x4124109608be3d401edcd85e8947e8388b0a1257"]
  says: "the manager list read"
  for:
  - what
- id: "owner"
  call: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  fn: "owner()(address)"
  is: "0xfbbDEc9BD33324B960195d9Ff951377D41A35980"
  says: "the owner at the block"
  for:
  - justification
  - action
- id: "add"
  source: "0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5"
  file: "OfficialGuardian.sol"
  lines: [886, 888]
  has: "function addManager(address manager)"
  says: "addManager is guarded by onlyOwner"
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
- officialguardian-030f85f9-rotate-signer-before-migrating
---

## What happens

Loopring wallets can name this contract as a guardian. It approves whatever one of its managers has signed with ECDSA; it has one. A quantum attacker who derives that key can approve guardian actions on those wallets.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5#code) recovers the signer with ECDSA and checks it with isManager.

## Reviewer notes

### Mechanism

body: the whole function recovers the address, tests it with isManager and returns the magic value or 0. ecdsa and match: the recovery and test lines. magic: a match returns the magic value. add and remove: the manager list is changed by owner-only functions; owner reads the owner. Rated MEDIUM (exposure rubric, step 3): each wallet has to replace this guardian.

### Checks

- eth_getCode at block 26,700,000: 3,122 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xfbbdec9bd33324b960195d9ff951377d41a35980
- Sourcify for 0x030f85f9c80aa2ef4750f8768c146b66fd4ae2b5: verified, name OfficialGuardian
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
