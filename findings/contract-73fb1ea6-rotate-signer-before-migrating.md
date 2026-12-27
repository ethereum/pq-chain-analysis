---
id: contract-73fb1ea6-rotate-signer-before-migrating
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
  address: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  name: "BaliolaPaymaster"
  project:
  label:
  code: decompiled
  code_url: code/4928c52f392200a57d4a0c11622161cc10e73e573619b71890f373f017b6f966.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x4e59b44847b379578588920ca78fbf26c0b4956c"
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
  selector: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1, name]
- id: key-code
  bytecode: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  has: "a2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf"
  says: "the runtime code carries the signer address a2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  data: "0x23d9ac9b"
  is: "0x000000000000000000000000a2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf"
  says: "verifyingSigner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xa2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: dispatch
  bytecode: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  has: "6352b7512c1461086957"
  says: "the dispatcher sends selector 0x52b7512c (validatePaymasterUserOp) to offset 0x869"
  for: [notes]
- id: ecrecover-call
  bytecode: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  has: "820152600092839182805260015afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0x12f4"
  for: [notes]
- id: no-signer-setter
  selector: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  fn: "setVerifyingSigner(address)"
  absent: true
  says: "the paymaster has no setVerifyingSigner function"
  for: [notes, action]
- id: no-signer-setter-2
  bytecode: "0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9"
  has: "6305b1737e"
  absent: true
  says: "nor the owner-only signer setter 0x05b1737e of the stored-signer paymasters"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: 0x52b7512c dispatches to 0x869; recovery STATICCALL to address 1 at 0x12f4; key fixed in code, no setter among owner functions; paymaster signer is not the sender: no-vouch"
  claims: "efda13bcae9be84f3d93f27aad9b87438285cea372d46c0f46b721394e3ac95b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read at the block: the signer can't be replaced by a direct call, so no-vouch stays under the ruling on #5704"
  claims: "6d3f9bcf412c3ad0c094ae7c5bda2a463ca21dfeb0cf96ba7e0f6784b0a82138"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/4928c52f392200a57d4a0c11622161cc10e73e573619b71890f373f017b6f966.sol) recovers the signature with ecrecover and compares it with the signer key fixed in the code.
- verifyingSigner() returns the fixed key [0xa2e8…eecf](https://etherscan.io/address/0xa2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf) at the block.
- [The signer account](https://etherscan.io/address/0xa2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0x52b7512c reaches the ecrecover precompile and compares the recovered address with the signer key 0xa2e8b0ae8b5a51d494ecf7e35f3734a6ced7eecf embedded in the runtime code; verifyingSigner() returns the same address. No function replaces the key; the owner only manages the paymaster's deposit and stake. Under EIP-8151 the recovery returns no address once the signer's account has real code, so every operation is refused. The signer is not the sender of the user operation, so a vouch from its account does not cover the check. In the bytecode, the dispatcher sends 0x52b7512c to offset 0x869, and the recovery is the STATICCALL to address 1 at offset 0x12f4. Its owner-only functions are the standard stake, deposit and ownership ones; none sets the signer.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.
- Stays `no-vouch`: the signer is fixed in the code (`key-code`), and the owner has no setter for it (`no-signer-setter`).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that no function sets the signer.
- 2026-12-27: read again under the ruling on #5704; `no-vouch` stays.
