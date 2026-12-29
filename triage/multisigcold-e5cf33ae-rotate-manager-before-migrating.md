---
id: multisigcold-e5cf33ae-rotate-manager-before-migrating
format: 2
title: "Armed MultiSigCold clone: its manager keys must rotate before migrating"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if a manager moves its own account to code; the other managers can then replace it by multisig."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26734881
contract:
  address: "0xe5cf33ae48fbece92902c11959f59fe9dc14191f"
  name: "MultiSigCold"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5cf33ae48fbece92902c11959f59fe9dc14191f#code
  proxy_of: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  copies: 3
  family: 6bd9d641ffcdd4229c3db0eda7725aa5
  upgradeable: "no"
  admin: "0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Rotate each manager key by multisig before that account takes real code."
evidence_level: source
checks:
- id: code
  code: "0xe5cf33ae48fbece92902c11959f59fe9dc14191f"
  is: contract
  bytes: 45
  says: "the address is an EIP-1167 clone, not an empty account"
  for: [what, notes]
- id: managers
  call: "0xe5cf33ae48fbece92902c11959f59fe9dc14191f"
  fn: getManagerInfo()(uint,uint,address[])
  is: ["2", "86400", ["0x26aa344b716e129336e15468ebedcf7447de51ac", "0x35a454499c2e97d8ab17d27a5c3d52375e52d5c3", "0x70fa44b7fc682226a2ac5a1aec6c1c8b2eac2479"]]
  says: "the clone's manager list holds three accounts with a 2-of-3 threshold at the block"
  for: [what, evidence-2, justification]
- id: owner
  call: "0xe5cf33ae48fbece92902c11959f59fe9dc14191f"
  fn: owner()(address)
  is: "0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8"
  says: "the owner is the AgentFactory, which can only initialize the clone once"
  for: [notes]
- id: manager-1-code
  code: "0x26aa344b716e129336e15468ebedcf7447de51ac"
  is: empty
  says: "the first manager is a plain account"
  for: [what, evidence-2]
- id: manager-2-code
  code: "0x35a454499c2e97d8ab17d27a5c3d52375e52d5c3"
  is: empty
  says: "the second manager is a plain account"
  for: [what, evidence-2]
- id: manager-3-code
  code: "0x70fa44b7fc682226a2ac5a1aec6c1c8b2eac2479"
  is: empty
  says: "the third manager is a plain account"
  for: [what, evidence-2]
- id: recovery
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [227, 232]
  has: "if (currentOwner != managers[j]) revert InvalidSignature();"
  says: "each recovered signer must match a stored manager"
  for: [what, evidence-1]
- id: replace
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [134, 137]
  has: "_consumeMultisig(signatures"
  says: "addManager needs the current managers' signatures, so the set replaces a migrated key"
  for: [what, action, evidence-3]
- id: replace-rm
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [157, 159]
  has: "_consumeMultisig(signatures"
  says: "rmManager needs the current managers' signatures too"
  for: [action, evidence-3, notes]
sources:
- who: "skylenet:T-01a2c0e9-501b-722c-837f-76793daccede"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This clone runs MultiSigCold with three managers and a 2-of-3 threshold. Its checks recover each signer and compare it with the stored manager list. A manager whose account takes real code can no longer sign; the remaining managers must replace it by multisig.

## Evidence

- [MultiSigCold's check](https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code) recovers each signer and compares it with the stored manager list (MultiSig.sol 227-232).
- [The clone's state](https://etherscan.io/address/0xe5cf33ae48fbece92902c11959f59fe9dc14191f) has three managers with a 2-of-3 threshold at block 26,734,881; each manager account has no code.
- [addManager and rmManager](https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code) need the current managers' signatures, so the set replaces a migrated key (MultiSig.sol 134-159).

## Reviewer notes

### Mechanism

The 45-byte EIP-1167 clone delegatecalls MultiSigCold at 0x48182cd3 and keeps its own manager list in its own storage. `getManagerInfo()` returns 2, 86400 and three managers, all plain accounts. Both signature checks recover each signer and compare it with that list. `addManager` and `rmManager` call `_consumeMultisig`, so the current managers replace a key, not the owner. The owner is AgentFactory, which could only seed the list once through `initManagers` (status 10). A manager that moves its account to code stops the 2-of-3 check until the other two replace it.

### Checks

- eth_getCode at block 26,734,881: 45 bytes, an EIP-1167 clone of 0x48182cd3643849aef7ab12b13e92ebb8f002ed1c.
- getManagerInfo() at block 26,734,881: 2, 86400, and the three manager addresses in the header checks; each has empty code.
- owner() at block 26,734,881: 0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8 (AgentFactory, verified).
- Sourcify source of the implementation: MultiSig.sol 227-232 (recovery compare), 134-137 and 157-159 (manager replacement by multisig); MultiSigCold.sol 95 (initManagers is owner-only).
- Sibling clones of the same implementation: 0x82d891b7 has a review row in reader-88; 0xeb0b836d is filed separately in this task.
- Found by the #6383 code-hash search of #6305's multisigcold removal: the removal's "no key is set" reason fails at this armed clone.
- value at block 26,734,881: 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734881.
- 2026-12-29: found by the #6383 copy search of #6305's multisigcold removal; the clone is armed, so the removal's reason does not hold here.
