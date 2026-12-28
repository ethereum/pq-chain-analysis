---
id: contract-cbac92a7-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates sponsorship; if that account takes real code, sponsorship stops."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/177e515f4c4e2b2b18f5fef4afdf5cfa4833715c2cc68dc06abda3a7fb93ee1c.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x5b419e1a55e24e91d7016d4313bc5b284382faf6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Deploy a new paymaster with a new signer key before the signer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  has: "5a365123e67938a8c1403ecea8f818b384532006"
  says: "the runtime code carries the signer address 5a365123e67938a8c1403ecea8f818b384532006"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  data: "0x23d9ac9b"
  is: "0x0000000000000000000000005a365123e67938a8c1403ecea8f818b384532006"
  says: "verifyingSigner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x5a365123e67938a8c1403ecea8f818b384532006"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: dispatch
  bytecode: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  has: "6352b7512c146109f357"
  says: "the dispatcher sends selector 0x52b7512c (validatePaymasterUserOp) to offset 0x9f3"
  for: [notes]
- id: ecrecover-call
  bytecode: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  has: "830152606082015282805260015afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0x145b"
  for: [notes]
- id: no-signer-setter
  selector: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  fn: "setVerifyingSigner(address)"
  absent: true
  says: "the paymaster has no setVerifyingSigner function"
  for: [notes, action]
- id: no-signer-setter-2
  bytecode: "0xcbac92a70fb50ab97990774566d50949ada0bb3d"
  has: "6305b1737e"
  absent: true
  says: "nor the owner-only signer setter 0x05b1737e of the stored-signer paymasters"
  for: [notes]
- id: no-set-verifying-signer
  selector: '0xcbac92a70fb50ab97990774566d50949ada0bb3d'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function in the code
  for:
  - notes
- id: no-set-signer
  selector: '0xcbac92a70fb50ab97990774566d50949ada0bb3d'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the code
  for:
  - notes
- id: owner-now
  call: '0xcbac92a70fb50ab97990774566d50949ada0bb3d'
  fn: owner()(address)
  is: '0x5b419e1a55e24e91d7016d4313bc5b284382faf6'
  says: the owner at the block, who manages only deposit and stake
  for:
  - notes
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x52b7512c dispatches to 0x9f3; recovery STATICCALL to address 1 at 0x145b; key fixed in code, no setter among owner functions; paymaster signer is not the sender: no-vouch"
  claims: "a544d851bd56c1149932037b998b8434a91762b6499981c51440cf4b50c1d982"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer embedded in runtime code, no setter: no-set-verifying-signer and no-set-signer absent, owner-now ok; only a new deployment replaces it; validation runs in the bundler, so no-vouch holds"
  claims: "fd79d2ca483cf67deac9697570be9129ec3af1a8f01260efdf40e6fdf20059c3"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/177e515f4c4e2b2b18f5fef4afdf5cfa4833715c2cc68dc06abda3a7fb93ee1c.sol) recovers the signature with ecrecover and compares it with the signer key fixed in the code.
- verifyingSigner() returns the fixed key [0x5a36…2006](https://etherscan.io/address/0x5a365123e67938a8c1403ecea8f818b384532006) at the block.
- [The signer account](https://etherscan.io/address/0x5a365123e67938a8c1403ecea8f818b384532006) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0x52b7512c reaches the ecrecover precompile and compares the recovered address with the signer key 0x5a365123e67938a8c1403ecea8f818b384532006 embedded in the runtime code; verifyingSigner() returns the same address. No function replaces the key; the owner only manages the paymaster's deposit and stake. Under EIP-8151 the recovery returns no address once the signer's account has real code, so every operation is refused. The signer is not the sender of the user operation, so a vouch from its account does not cover the check. In the bytecode, the dispatcher sends 0x52b7512c to offset 0x9f3, and the recovery is the STATICCALL to address 1 at offset 0x145b. Its owner-only functions are the standard stake, deposit and ownership ones; none sets the signer.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that no function sets the signer.
- 2026-12-27: stays no-vouch under the census ruling of #5704: key fixed in code, no direct-call setter behind an owner check.
