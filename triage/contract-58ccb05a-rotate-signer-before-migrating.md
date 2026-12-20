---
id: contract-58ccb05a-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: candidate
severity: INFORMATIONAL
justification: "A stored owner key validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x58ccb05aea29e62c821f49395865c1fce3f5a884"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/1632707e11331cdca58ae062529245d1dc613598e536233d917ed6ec7b751ec8.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xa0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Move any funds out before the owner's account takes real code; the code has no owner rotation."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x58ccb05aea29e62c821f49395865c1fce3f5a884"
  fn: "validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x58ccb05aea29e62c821f49395865c1fce3f5a884"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000a0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8"
  says: "the owner stored at slot 0 is 0xa0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8 at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x58ccb05aea29e62c821f49395865c1fce3f5a884"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000a0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0xa0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: no-rotate
  selector: "0x58ccb05aea29e62c821f49395865c1fce3f5a884"
  fn: "transferOwnership(address)"
  absent: true
  says: "the code has no transferOwnership function"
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

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/1632707e11331cdca58ae062529245d1dc613598e536233d917ed6ec7b751ec8.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0xa0ab…71b8](https://etherscan.io/address/0xa0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8) at the block, and the code has no function that replaces it.
- [The owner account](https://etherscan.io/address/0xa0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x3a871cdd reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0xa0ab3b0a9ebb1bf4dcce6d5e0b2e16bb1d4471b8. The code has no function that replaces the owner key (it offers no transferOwnership). Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the owner slot and getter were read at the block.

### Questions

- Called directly by the owner, the function at selector 0x584465f2 succeeds at the block and another address is refused ("Only contract account owner can call this function"); the decompiled code shows it writing the stored EntryPoint address, not the owner key. Whether the owner, once it names itself the EntryPoint, can move what the account holds through the EntryPoint-gated functions, and who may call the transfer at selector 0xf5537ede (it asks the contract at another address about the caller), is not established here, so neither the lock nor coverage is shown.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: checked by a second reader; kept a candidate with the question above.
