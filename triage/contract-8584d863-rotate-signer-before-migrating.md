---
id: contract-8584d863-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only its stored signer's signature"
status: candidate
severity: INFORMATIONAL
justification: "A stored signer key validates sponsorship; if that account takes real code, sponsorship stops until it is rotated."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8584d863e0764c01b44ef504bf2436d21a6ad6f7"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/1702d149c4b4ff16afe3e886fb5e635c44e6bad2e7cf8391589d815e54102a96.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x6974b7f66594617db65801ec1cb29119e0167fc2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Rotate quoteSigner with the owner's setter before the signer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x8584d863e0764c01b44ef504bf2436d21a6ad6f7"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-getter
  call: "0x8584d863e0764c01b44ef504bf2436d21a6ad6f7"
  data: "0xf413bdb3"
  is: "0x000000000000000000000000730e455d5cf1df0a051e409944fef1588f47ecca"
  says: "quoteSigner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x730e455d5cf1df0a051e409944fef1588f47ecca"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the quote signer it stores. If that signer's account takes real code, sponsorship stops until the owner replaces the signer.

## Evidence

- [validatePaymasterUserOp](code/1702d149c4b4ff16afe3e886fb5e635c44e6bad2e7cf8391589d815e54102a96.sol) recovers the signature with ecrecover and compares it with the stored quoteSigner.
- quoteSigner() returns [0x730e…ecca](https://etherscan.io/address/0x730e455d5cf1df0a051e409944fef1588f47ecca) at the block; the owner-only setter 0xcb7e8feb replaces it.
- [The signer account](https://etherscan.io/address/0x730e455d5cf1df0a051e409944fef1588f47ecca) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0x52b7512c reaches the ecrecover precompile and compares the recovered address with the stored quoteSigner at the packed storage slot; quoteSigner() returns 0x730e455d5cf1df0a051e409944fef1588f47ecca. The owner-only function at selector 0xcb7e8feb lets the owner replace that key. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops until the owner replaces the signer. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the signer slot or getter and the setter were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
