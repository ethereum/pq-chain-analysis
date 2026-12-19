---
id: philgenesisaccountv1-c899f583-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: candidate
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code, signatures stop until the key is rotated."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc899f5831c419c5b720cc7961e851700359c9ada"
  name: "PhilGenesisAccountV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc899f5831c419c5b720cc7961e851700359c9ada#code
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x00586fc2e18a5b8d517f32f56e1ba9d6d84de1ee"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: "Rotate the owner with rotateOwner before the owner's account takes real code."
evidence_level: source
checks:
- id: owner-decl
  source: "0xc899f5831c419c5b720cc7961e851700359c9ada"
  file: "genesis/contracts/PhilGenesisAccountV1.sol"
  line: 31
  has: "address public owner;"
  says: "the account stores its owner address"
  for: [what, evidence-2, justification]
- id: recover
  source: "0xc899f5831c419c5b720cc7961e851700359c9ada"
  file: "genesis/contracts/PhilGenesisAccountV1.sol"
  line: 74
  has: "ECDSA.tryRecover(MessageHashUtils.toEthSignedMessageHash(hash),op.signature)"
  says: "validation recovers the signer with ECDSA"
  for: [what, evidence-1]
- id: signer-check
  source: "0xc899f5831c419c5b720cc7961e851700359c9ada"
  file: "genesis/contracts/PhilGenesisAccountV1.sol"
  line: 75
  has: "return err==ECDSA.RecoverError.NoError&&signer==owner?window:window|1;"
  says: "validation accepts only the owner key"
  for: [what, evidence-1, justification]
- id: rotate
  source: "0xc899f5831c419c5b720cc7961e851700359c9ada"
  file: "genesis/contracts/PhilGenesisAccountV1.sol"
  line: 124
  has: "function rotateOwner(address next) external"
  says: "the current owner can rotate the owner key"
  for: [action, justification, what]
- id: owner-getter
  call: "0xc899f5831c419c5b720cc7961e851700359c9ada"
  data: "0x8da5cb5b"
  is: "0x00000000000000000000000000586fc2e18a5b8d517f32f56e1ba9d6d84de1ee"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0x00586fc2e18a5b8d517f32f56e1ba9d6d84de1ee"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting until the owner replaces the key.

## Evidence

- [PhilGenesisAccountV1.sol](https://etherscan.io/address/0xc899f5831c419c5b720cc7961e851700359c9ada#code) recovers the signature with ECDSA and compares it with the owner key.
- owner() returns [0x0058…e1ee](https://etherscan.io/address/0x00586fc2e18a5b8d517f32f56e1ba9d6d84de1ee) at the block; the owner can replace it with rotateOwner.
- [The owner account](https://etherscan.io/address/0x00586fc2e18a5b8d517f32f56e1ba9d6d84de1ee) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

PhilGenesisAccountV1 stores owner (line 31); _signerValidation (lines 73-75) recovers the signer with ECDSA.tryRecover and accepts only signer == owner. rotateOwner (line 124) lets the current owner replace that key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails until the owner rotates the key. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value $1.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
