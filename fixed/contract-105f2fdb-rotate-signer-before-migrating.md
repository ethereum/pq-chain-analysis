---
id: contract-105f2fdb-rotate-signer-before-migrating
format: 2
title: "Signed operations stop for allowed signers whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Operations verify against a stored allowed-signer map; only the owner grants or revokes it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x105f2fdb5bf29842fb96c34593716bedddc7b5ef#code
  proxy_of: "0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e"
  copies: 6
  family: "0xe4092722ff051393fecd466f71c0b7f3d7f5d8fcb8032b9eb5723ddc17213a61"
  upgradeable: "yes"
  admin: "0x477ecb7b245d45f904a15e6d4263b177bf2806d0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Re-grant a signer whose account will take real code, or replace it, before the account migrates."
evidence_level: "bytecode"
checks:
- id: owner
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  fn: owner()(address)
  is: "0x477ecb7b245d45f904a15e6d4263b177bf2806d0"
  says: one owner manages the account
  for: [justification, action]
- id: allowed
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  data: "0x114a8819000000000000000000000000477ecb7b245d45f904a15e6d4263b177bf2806d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the owner is an allowed signer at the block
  for: [what, evidence-2]
- id: grant-owner
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  data: "0xe62b7743000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x477ecb7b245d45f904a15e6d4263b177bf2806d0"
  is: "0x"
  says: the owner grants an allowed signer by a direct call, with no signature
  for: [action, justification]
- id: grant-foreign
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  data: "0xe62b7743000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an outside caller cannot change the allowed-signer map
  for: [justification]
- id: bytecode
  bytecode: "0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e"
  has: 82805260015afa
  says: the runtime calls the ecrecover precompile on operation signatures
  for: [what, evidence-1]
- id: foreign
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  data: "0xa1964390000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an operation from an outside caller is refused
  for: [what]
- id: chain-id-branch
  bytecode: "0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e"
  has: 61a4b14614
  says: the only chain-id branch compares chainid with 0xa4b1 (Arbitrum One)
  for: [notes]
- id: arbsys
  bytecode: "0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e"
  has: 60645afa
  says: that branch reads the block number from ArbSys at 0x64
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: each operation's signature is recovered and looked up in a stored map only the owner writes: the owner's grant returns 0x, a stranger's reverts, and the chain-id branch touches only block numbers."
  claims: "d5cb1e21ffb5ea8bcb7720efa07a08e32a2d04e0f489af1f8ff00180d56b7cfa"
---

## What happens

This operation account executes signed operations only from addresses in its stored allowed-signer map, which the owner manages. An allowed signer whose account takes real code stops verifying; the owner can re-grant or replace the entry.

## Evidence

- [The account](https://etherscan.io/address/0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e#code) recovers operation signatures and looks the signer up in a storage map.
- [getSignerAllowed](https://etherscan.io/address/0x105f2fdb5bf29842fb96c34593716bedddc7b5ef#readContract) reports the owner as allowed at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of an operation account. Executed operations (selector 0xa1964390) carry a signature that the runtime recovers with the ecrecover precompile and accepts from an address in the stored allowed-signer map, which getSignerAllowed reports; the owner manages the map and the custom entry point. The only chain-id branch in the runtime (chainid 0xa4b1 or 0x066eee) selects the block number, ArbSys at 0x64 on Arbitrum and block.number elsewhere, for a stored per-key value; the operation signature check itself is chain-agnostic. Under EIP-8151 an allowed signer whose account has real code stops verifying; the owner can re-grant or replace the entry, so the account's signed operations pause until then.

### Checks

- Header facts at block 26,590,000; row 208 of the post-snapshot proxy rows (#524, task #559), family `0xe4092722`, 6 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
- 2026-12-10: confirmed; the open question about the Arbitrum chain id was answered from the disassembly: that branch only selects the block number (ArbSys 0x64 or block.number), and the signature check is not chain-gated.