---
id: contract-de9220f2-drand-bls-work-log
format: 2
title: An unwired work-log game stores rounds of the drand BLS beacon
status: candidate
severity: MEDIUM
justification: Its rounds rest on drand's BLS12-381 key; the fix is an upgrade through the proxy's fixed admin contract.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64#code
  proxy_of: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: 600f5afa
  says: the implementation calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: map
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: 60105afa
  says: the implementation calls the BLS12-381 map-to-curve precompile (address 0x10)
  for:
  - what
  - evidence-1
- id: pubkey
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the proxy holds the same 256-byte BLS12-381 public key as the work-log game at 0x656b9c47
  for:
  - what
  - evidence-2
- id: drand-constants
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  fn: roundAt(uint256)(uint256)
  args:
  - 1796760000
  is: 34652212
  says: the contract's round math matches drand's quicknet genesis (1,692,803,367) and 3-second period
  for:
  - what
  - evidence-2
- id: unwired
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  fn: runs()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no game is wired to it
  for:
  - what
  - evidence-2
- id: setup
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  fn: setup()(address)
  is: "0x14F63914aaC39EeFC8184ecC62A2431CdC676b8a"
  says: its setup contract is 0x14f63914, which alone may wire it
  for:
  - notes
- id: no-beacons
  logs: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  topic: "0x66cbca5256d1a4b55a9aea77bf362184558355c1d6c6ff9a0aa0ebae163b9962"
  from: 26576388
  count: 0
  says: no round was ever posted to the proxy before the block
  for:
  - what
  - evidence-2
  - notes
- id: admin-fixed
  bytecode: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  has: 7f0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f
  says: the proxy's code fixes its admin contract 0x4841eb2b, the only address it lets upgrade it
  for:
  - justification
  - notes
- id: upgrade-only
  bytecode: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  has: 63278f794360e11b
  says: the admin path accepts upgradeToAndCall
  for:
  - justification
- id: repair-owner
  storage: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
  slot: "0x0"
  is: "0x000000000000000000000000594aa03b18762051377f78cdb173b3fc3f95caac"
  says: the admin contract's owner is 0x594aa03b
  for:
  - notes
- id: same-getter
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: 576f726b4c6f673a206e6f20726f756e6420
  says: "the code carries the same 'WorkLog: no round' getter revert as the live work log 0x656b9c47's"
  for:
  - notes
sources:
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing, map, pubkey and drand-constants show the drand check; unwired and no-beacons show no game or round yet; payout question stays open"
  claims: "1223fd4b732f2b07a4776ffb522b2b1c5aeb73f070c0241be9c55f542976398d"
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing, map, pubkey and drand-constants show the drand check; unwired and no-beacons show no game or round yet; payout question stays open"
  claims: "9ea53230eb3e5abd7adfd51b6e0d5d795566711fe38328f14f6285b6ab2bf7f5"
- who: "skylenet:T-01a2615d-1d3d-75a3-b7a2-a89f9d953dae, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the narrowed question is a future intent nothing on chain settles: runs() is zero, no round was ever posted (re-read in 1,000-block windows: 0 logs, creation to the block), and the same-getter check holds"
  claims: "01d9a58dcd7e310e12eaef76ad22fdfa650ba107133aa49a379ac4b66e03dedc"
related:
- contract-de9220f2-signed-shortcut-lost
- contract-656b9c47-drand-bls-randomness
---

## What happens

This proxy runs a "work log" that stores rounds of drand's quicknet BLS12-381 randomness beacon once their signature checks. No game is wired to it yet. A drand round has one valid signature, so a quantum computer that recovers drand's key cannot change a round; it can only post future rounds early.

## Evidence

- [The implementation](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code) calls the BLS12-381 map-to-curve and pairing-check precompiles.
- [The proxy](https://etherscan.io/address/0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64#readProxyContract) holds drand's quicknet public key and round arithmetic, has no game wired to it and has had no round posted.

## Reviewer notes

### Mechanism

Decompiled (no verified source). EIP-1967 proxy created by the admin contract 0x4841eb2b (a "Repair" contract) for the first Dine deployment; its implementation 0x826dd08a is the same WorkLog code as the live game 0x656b9c47's (the constants differ: its own setup 0x14f63914 and domain hash). postBeacon(uint64,bytes) checks no caller or round time: it requires an unposted round and a valid BLS signature against the stored key, then stores sha256(signature). The contract makes no value-moving call; games read its rounds through tickets, plan and runs, which wire() sets and only the setup 0x14f63914 may call. That setup was never locked and its owner 0xcf1959eb added six parts, not this one. The randomness getter for a time reverts "WorkLog: no round" unless the round was posted within 300 seconds of it, and a posted round cannot be posted again, so a round posted early blocks the deal that reads it.

### Checks

- eth_getCode at block 26,590,000: 794 bytes; EIP-1967 implementation slot 0x826dd08a, admin slot 0x4841eb2b.
- Not verified on Sourcify or Blockscout; holds 0.00 ETH and no priced token.
- XATU traces to block 26,600,041: no call reaches the proxy after its creation.
- Upgrade: the proxy accepts upgradeToAndCall only from its fixed admin, whose owner 0x594aa03b announces a repair 12 hours ahead. No setter of the drand key was found.
- Who runs it: not established; "Dine" names its contracts and token, not a team.

### Questions

- Will its setup 0x14f63914, which was never locked, wire a game to this work log? If one is wired as in the live deployment, the exposure is that work log's: a drand key holder can post a future round early and the deal's randomness read then reverts for good. Nothing pays on its rounds today.

### History

- 2026-12-10: filed by casparschwa (#1217), the row moved from its implementation 0x826dd08a, which is not used on its own.
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: narrowed by skylenet:T-01a2615d-1d3d-75a3-b7a2-a89f9d953dae, Z.ai GLM (#1387): no payment depends on its rounds being unknown; the question is whether its setup will wire a game, which nothing on chain settles. Stays a candidate.
