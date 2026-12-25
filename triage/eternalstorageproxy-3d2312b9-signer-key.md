---
id: eternalstorageproxy-3d2312b9-signer-key
format: 2
title: "USDS bridge releases transfers on one validator's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged validator key releases the USDS; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  name: "EternalStorageProxy"
  project:
  label:
  code: decompiled
  code_url: code/7188bb1d1c0ea074b373b83d23035e662c3044086e89c15a48bad966f2b2376f.sol
  proxy_of: "0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "vc"
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  fn: "validatorContract()(address)"
  is: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  says: "the bridge's validator contract is 0x48a31b5a"
  for: [evidence-2]
- id: "req"
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature releases a transfer"
  for: [what, evidence-2, justification]
- id: "list"
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: "validatorList()(address[])"
  is: ["0xc18516ce413cb899bc3f8bba4c204bf97be990e6"]
  says: "the validator contract lists one validator"
  for: [what, evidence-2]
- id: "v-owner"
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: "owner()(address)"
  is: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
  says: "the validator contract's owner"
  for: [evidence-3]
- id: "add-owner"
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
  is: ""
  says: "the owner's addValidator goes through at the block"
  for: [evidence-3]
- id: "add-stranger"
  call: "0x48a31b5af89730786415e33123fe52f9f59e0258"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "anyone else is refused"
  for: [evidence-3]
- id: "dai"
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3d2312b94046792ebe00eb77cacf8bd058f3b312"]
  is: "7019999998000000000"
  says: "the bridge holds about 7.02 USDS"
  for: [what]
- id: "upgrade"
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
  is: "0x"
  says: "an upgrade passes when 0xb426…9455 calls it"
  for: [justification, action, notes, upgradeable]
- id: "upgrade-other"
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "impl"
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  fn: "implementation()(address)"
  is: "0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed"
  says: "the proxy runs implementation 0xf1e85f14"
  for: [proxy_of, notes]
- id: "forge"
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  data: "0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a764000077777777777777777777777777777777777777777777777777777777777777773d2312b94046792ebe00eb77cacf8bd058f3b3120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011ca1374b713ff164066efb6d34ce50a416f1c6cdb8582a856feef1bf01a4d50e286150ad6862fc354332164fb50e24a9f1a609d7f69b73736724ff7f4db2093a8c000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x48a31b5af89730786415e33123fe52f9f59e0258": {"stateDiff": {"0xa42a263f0b29ad12dd5bda051c1ed33fec5e06b6592c291c0bd5f1ceb877f77e": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}}
  is: "0x"
  says: "with a test key as validator, its one signature releases 1 USDS to an account it names"
  for: [what, evidence-1, justification, action, notes]
- id: "forge-refused"
  call: "0x3d2312b94046792ebe00eb77cacf8bd058f3b312"
  data: "0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a764000077777777777777777777777777777777777777777777777777777777777777773d2312b94046792ebe00eb77cacf8bd058f3b3120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011ca1374b713ff164066efb6d34ce50a416f1c6cdb8582a856feef1bf01a4d50e286150ad6862fc354332164fb50e24a9f1a609d7f69b73736724ff7f4db2093a8c000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "without that change of the validator list the same signature is refused"
  for: [what, evidence-1, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eternalstorageproxy-3d2312b9-rotate-signer-before-migrating
---

## What happens

This bridge holds USDS and releases it when its one listed validator signs the transfer with ECDSA. A quantum attacker who derives that key can sign releases of all of it to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed#code) releases USDS on a message that a listed validator signed, and refuses the same message signed by another key.
- The [validator contract](https://etherscan.io/address/0x48a31b5af89730786415e33123fe52f9f59e0258) lists one validator and asks for one signature.
- Its [owner](https://etherscan.io/address/0xb4265633387dae42a822c5daf2f90c8d799c9455) can add validators, who still sign with ECDSA.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy. executeSignatures(bytes,bytes) recovers requiredSignatures signatures (1) with ecrecover, asks the validator contract isValidator, then transfers the bridge's token. The validator list belongs to that contract's owner; the bridge's code to its proxy owner. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 941 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xb4265633387dae42a822c5daf2f90c8d799c9455
- Sourcify for 0x3d2312b94046792ebe00eb77cacf8bd058f3b312: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 1 priced token = $7
- Ruled out: a second validator's signature being needed: one is required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: the entry was held because only Blockscout shows this source, and it refuses our requests; its source checks are now a simulation with a test key and decompiled code.
