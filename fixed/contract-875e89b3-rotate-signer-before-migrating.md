---
id: contract-875e89b3-rotate-signer-before-migrating
format: 2
title: "Account accepts only an admin key's signature"
status: confirmed
severity: INFORMATIONAL
justification: "An admin key validates operations; the superuser adds another admin by calling addAdmin directly."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/66a5d644c7ee2410937f3a94e6724c331fddbf3f7c8b2e6ef31f1f98d7ca7718.sol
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
impact: liveness
action: "Add a new admin with addAdmin, a direct call from the superuser, before or after the admin's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  fn: "validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: super-slot
  storage: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000004fa97ef47bc9c502b6545deab01f6ec3fcbafb2c"
  says: "the superuser stored at slot 0 is 0x4fa97ef47bc9c502b6545deab01f6ec3fcbafb2c at the block"
  for: [what, evidence-2, justification]
- id: admin-entry
  call: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  data: "0x429b62e50000000000000000000000004fa97ef47bc9c502b6545deab01f6ec3fcbafb2c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "admins() returns true for the superuser address at the block"
  for: [what, evidence-2, justification]
- id: admin-code
  code: "0x4fa97ef47bc9c502b6545deab01f6ec3fcbafb2c"
  is: "empty"
  says: "the admin account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: add-admin
  selector: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  fn: "addAdmin(address)"
  says: "the code has addAdmin, which the superuser uses to add an admin"
  for: [action, justification]
- id: del-admin
  selector: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  fn: "deleteAdmin(address)"
  says: "the code has deleteAdmin, which the superuser uses to remove an admin"
  for: [action, justification]
- id: add-direct
  call: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  from: "0x4fa97ef47bc9c502b6545deab01f6ec3fcbafb2c"
  data: "0x70480275000000000000000000000000000000000000000000000000000000000000beef"
  is: "0x"
  says: "the superuser calling addAdmin directly succeeds at the block"
  for: [action, evidence-2, justification]
- id: add-other
  call: "0x875e89b3bb6492edad5640090a01fa39d1447d4e"
  from: "0x000000000000000000000000000000000000beef"
  data: "0x70480275000000000000000000000000000000000000000000000000000000000000beef"
  reverts_with: "Only the superuser can call this function"
  says: "addAdmin from another address is refused at the block"
  for: [evidence-2]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin's operations stop if its account migrates, and the superuser (the same address) restores them itself: addAdmin admits a direct call from the superuser (simulated at the block; another address is refused), a direct setter behind a plain caller check, which #3728 counts as coverage (#3805 ruling)."
related: []
---

## What happens

An ERC-4337 DEX account: validateUserOp recovers the signature with ECDSA and accepts it only when the recovered address is an admin stored in the contract. If the admin's account takes real code, its signatures stop counting until the superuser adds another admin.

## Evidence

- [validateUserOp](code/66a5d644c7ee2410937f3a94e6724c331fddbf3f7c8b2e6ef31f1f98d7ca7718.sol) recovers the signature with ecrecover and checks the recovered address against the admins mapping.
- [admins](https://etherscan.io/address/0x875e89b3bb6492edad5640090a01fa39d1447d4e) returns true for the superuser 0x4fa9…fb2c at the block; that address calls addAdmin directly, which another address cannot.
- [The admin account](https://etherscan.io/address/0x4fa97ef47bc9c502b6545deab01f6ec3fcbafb2c) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x3a871cdd reaches the ecrecover precompile and checks admins[recovered]; admins(0x4fa97ef47bc9c502b6545deab01f6ec3fcbafb2c) returns true and the superuser stored at slot 0 is the same address. addAdmin and deleteAdmin are restricted to the superuser and let it add or remove an admin. Under EIP-8151 the recovery returns no address once the admin's account has real code, so validation fails; the superuser, migrated or not, adds another admin with a direct call, which succeeds from it and is refused from another address at the block.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block; addAdmin was simulated at the block from the superuser and from another address.
- The runtime code was decompiled from bytecode at the block; the admin mapping, superuser slot and setters were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: covered by the amended EIP-8151, moved to fixed/.
