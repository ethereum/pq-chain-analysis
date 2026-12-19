---
id: contract-f8db0132-signed-shortcut-lost
format: 2
title: "Account operations stop for the owner key once its account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "The account validates its owner's operations by signature; the owner's direct call rotates or recovers."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf8db0132c8f5ee43b782579264f14b127abc4172"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf8db0132c8f5ee43b782579264f14b127abc4172#code
  proxy_of: "0x8ff9d87283e07ac7c940c1bb1ef9c2ae732e9e3b"
  copies: 1
  family: "0xf261fc7be02a8ae9f76340e6c22052c14b043d819754842f3ae7bbd1c95d9f63"
  upgradeable: "yes"
  admin: "0xec520fa3b14ff85fafb0852832df80979e719f0a"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the owner key by changeOwner from the owner account before it takes real code; guardians can recover."
evidence_level: "bytecode"
checks:
- id: owner
  call: "0xf8db0132c8f5ee43b782579264f14b127abc4172"
  fn: owner()(address)
  is: "0x000000000000000000000000ec520fa3b14ff85fafb0852832df80979e719f0a"
  says: the account trusts one owner key
  for: [what, justification]
- id: execute-direct
  call: "0xf8db0132c8f5ee43b782579264f14b127abc4172"
  data: "0xb61d27f6000000000000000000000000f8db0132c8f5ee43b782579264f14b127abc4172000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xec520fa3b14ff85fafb0852832df80979e719f0a"
  reverts: false
  says: the owner's direct execute runs without a signature
  for: [evidence-2, action, justification, evidence-1]
- id: change-owner
  call: "0xf8db0132c8f5ee43b782579264f14b127abc4172"
  data: "0xa6f9dae1000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Not owner or EntryPoint"
  says: changeOwner runs only from the owner or the entry point
  for: [action, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "0f87c810ec39e26a8cb472816552c1ecc5d6779a8ecaf0c3c6f099a94076ef66"
---

## What happens

This smart account validates its owner's operations by signature on the entry-point path, while the owner's direct calls need no signature; guardians can also run a delayed recovery. Once the owner key's account takes real code, the signed path stops and the owner rotates or the guardians recover.

## Evidence

- [The account](https://etherscan.io/address/0x8ff9d87283e07ac7c940c1bb1ef9c2ae732e9e3b#code) has owner(), execute, a guardian recovery suite and changeOwner.
- [A probe](https://etherscan.io/address/0xf8db0132c8f5ee43b782579264f14b127abc4172#code) at the block: the owner's direct execute runs; changeOwner from outside reverts Not owner or EntryPoint.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of a guardian-equipped smart account: owner(), a guardian and recovery suite (setGuardians, proposeRecovery, approveRecovery, executeRecovery), a daily limit, changeOwner, and a queued UUPS upgrade. changeOwner is refused to anyone but the owner or the entry point (a probe reverts Not owner or EntryPoint), so the owner signs operations through the entry point but can also call in directly; a probe of execute from the owner's address succeeds. Under EIP-8151 the owner key's account taking real code stops the signature validation on the entry-point path, while the owner's direct calls keep working: the owner rotates the key, or the configured guardians run the delayed recovery.

### Checks

- Header facts at block 26,590,000; row 229 of the post-snapshot proxy rows (#524, task #559), family `0xf261fc7b`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).