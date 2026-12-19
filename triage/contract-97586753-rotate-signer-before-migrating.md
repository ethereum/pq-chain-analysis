---
id: contract-97586753-rotate-signer-before-migrating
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
  address: "0x97586753e7b45ca80677035855998450b92fcae1"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/55b9a33d1ed3a71d0f36572615bcae424aa979ec23b0318b6050023e46ba04a6.sol
  proxy_of: 
  copies: 2
  family: 7565b34e4db102b542587fbaeaa57d67
  upgradeable: "no"
  admin: "0xe4dcc465bd12ebcf90c22619fc337cfa73550b92"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Rotate the owner with transferOwnership before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x97586753e7b45ca80677035855998450b92fcae1"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x97586753e7b45ca80677035855998450b92fcae1"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000004"
  is: "0x000000000000000000000000e4dcc465bd12ebcf90c22619fc337cfa73550b92"
  says: "the owner stored at slot 4 is 0xe4dcc465bd12ebcf90c22619fc337cfa73550b92 at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x97586753e7b45ca80677035855998450b92fcae1"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000e4dcc465bd12ebcf90c22619fc337cfa73550b92"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0xe4dcc465bd12ebcf90c22619fc337cfa73550b92"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: rotate
  selector: "0x97586753e7b45ca80677035855998450b92fcae1"
  fn: "transferOwnership(address)"
  says: "the code has transferOwnership, which the owner uses to replace the owner key"
  for: [action, justification]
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

- [validateUserOp](code/55b9a33d1ed3a71d0f36572615bcae424aa979ec23b0318b6050023e46ba04a6.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 4.
- owner() returns [0xe4dc…0b92](https://etherscan.io/address/0xe4dcc465bd12ebcf90c22619fc337cfa73550b92) at the block; the owner can replace it with transferOwnership.
- [The owner account](https://etherscan.io/address/0xe4dcc465bd12ebcf90c22619fc337cfa73550b92) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 4; owner() returns 0xe4dcc465bd12ebcf90c22619fc337cfa73550b92. The transferOwnership function lets the current owner replace that key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails until the owner rotates the key. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block.

### Questions

- Called directly by the owner, withdraw() succeeds at the block and pays the ETH balance to the owner; another address is refused ("not owner"). The function at selector 0xecd8dc3a also succeeds from the owner and is refused for another address; what the flag it writes controls is not established. The selector list of the decompiled code shows no transferOwnership, which the `rotate` check names. Whether the owner can rotate its key or move tokens with a direct call, which would make the card covered, is not established here.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: checked by a second reader; kept a candidate with the question above.
