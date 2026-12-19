---
id: contract-1899b652-rotate-signer-before-migrating
format: 2
title: Policy signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the policy signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  code: bytecode
  code_url: https://etherscan.io/address/0x1899b652313def67a54dc4bbc67252efe55a7fe5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x776babc8e89093e3766e051462231e5287ad937e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the policy signer with setPolicySigner before the account holding that key moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  has: 60015afa
  says: the code calls the ECDSA precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  has: 6000516001600160a01b031690811561092a576001600160a01b03160361092a57
  says: the recovered address must be non-zero and equal to the stored signer, else the code jumps to the InvalidSignature
    revert
  for:
  - evidence-1
  - justification
  - what
- id: invalidsig
  bytecode: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  has: 5b604051638baa579f60e01b8152600490fd
  says: the revert target raises InvalidSignature()
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  fn: policySigner()(address)
  is: '0xe8b9ea3fbf652a41996ec6c97c20bc81ff097f8c'
  says: the stored policy signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xe8b9ea3fbf652a41996ec6c97c20bc81ff097f8c'
  is: empty
  says: the policy signer has no code at the block
  for:
  - evidence-1
- id: gate
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  data: '0xda5776c0000000000000000000000000000000000000000000000000000000000000028000000000000000000000000091583f8e4c65bf68e41aad02b7708f6d32053ffa000000000000000000000000ca11bde05977b3631167028862be2a173976ca1182ad56cb00000000000000000000000000000000000000000000000000000000d5c15df687b16f2ff992fc8d767b4216323184a2bbc6ee2f9c398c318e77089148ea4e4ad481f7c1c0dad0a4ae74da057b4a13aa69c4136ad43673f794d8a8ba000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d79883d200000000000000000000000000000000000000000000000000000000000000026ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000091583f8e4c65bf68e41aad02b7708f6d32053ffa00000000000000000000000091583f8e4c65bf68e41aad02b7708f6d32053ffa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006af2264b000000000000000000000000000000000000000000000000000000006af2265f7d94f61df657a45677c786f391d75cca171d82c6f4dfa255e5ff33808bc660cd0000000000000000000000000000000000000000000000000000000000000980000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000232dc334df22500000000000000000000000091583f8e4c65bf68e41aad02b7708f6d32053ffa00000000000000000000000091583f8e4c65bf68e41aad02b7708f6d32053ffa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008241aeeeec62d00000000000000000000000000000000000000000000000000000000000005c482ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004a00000000000000000000000005824850d8a6e46a473445a5af214c7ebd46c5ecb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000047a259dba0000000000000000000000000000000000000000000000000000000000000000000000000000000064aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000e592427a0aece92de3edee1f18e0157c0586156400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000e592427a0aece92de3edee1f18e0157c058615640000000000000000000000000000000000000000000000000000000015dae3aa00000000000000000000000000000000000000000000000000000000000000000000000000000000e592427a0aece92de3edee1f18e0157c05861564000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000104414bf38900000000000000000000000064aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d5000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000e592427a0aece92de3edee1f18e0157c05861564000000000000000000000000000000000000000000000000000000006af2264b0000000000000000000000000000000000000000000000000000000015dae3aa000000000000000000000000000000000000000000000000000a49bb04a041a3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e592427a0aece92de3edee1f18e0157c0586156400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004449404b7c000000000000000000000000000000000000000000000000000a49bb04a041a30000000000000000000000001899b652313def67a54dc4bbc67252efe55a7fe500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f80a748782c35db4db66dfacb47d6e5ac25ef5a391eefa218bb74566fa6828d3303e91346c8cf252c49943a2976da87a788ee63202b19fac21545355d4a527291c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: a caller that is neither owner nor executor is refused with Unauthorized() on the signed entry point
  for:
  - what
- id: exec
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  fn: authorizedExecutors(address)(bool)
  args:
  - '0x91583f8e4c65bf68e41aad02b7708f6d32053ffa'
  is: true
  says: the sender of the cited transaction is an authorized executor
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x21f8b878015be8f5f584e5b28a14f937b88293e9182c10bd8afbe3f5a55bd37d'
  to: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  ok: true
  says: a recent signed request to this contract succeeded
  for:
  - evidence-2
- id: setter-store
  bytecode: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  has: 600254826001600160601b0360a01b821617600255167ff1384e4ba30c963802bfcf7ea702ec1a788a96664683f14ac9596603f9f52ccb
  says: setPolicySigner writes the new address into the signer's slot 2 and emits its event
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-owner
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  data: '0xd5ee2fbe0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x776babc8e89093e3766e051462231e5287ad937e'
  is: ''
  says: the owner can call setPolicySigner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-other
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  data: '0xd5ee2fbe0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xe8b9ea3fbf652a41996ec6c97c20bc81ff097f8c'
  reverts_with: '0x82b42900'
  says: any other caller, the signer included, is refused
  for:
  - evidence-3
- id: owner
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  fn: owner()(address)
  is: '0x776babc8e89093e3766e051462231e5287ad937e'
  says: the owner at the block
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x776babc8e89093e3766e051462231e5287ad937e'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x776babc8e89093e3766e051462231e5287ad937e'
  min: 3882
  says: the owner account is in use
  for:
  - notes
- id: paused
  call: '0x1899b652313def67a54dc4bbc67252efe55a7fe5'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1899b652, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract whose signed entry points accept a request only when ECDSA recovers its stored
    policy signer, with no ERC-1271 path; the owner, a plain account, can replace the signer with setPolicySigner
    first. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Candidate
    on bytecode evidence; whose and the signer''s holder are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4b6cff7cd1576d2e5736a6f6d81d1270f2e2c228b18459896fed1a78326b5652"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed entry selectors recover ECDSA against the slot-2 policy signer 0xe8b9ea... (no code) and refuse others with 0x82b42900; the owner's setPolicySigner call succeeds and writes slot 2."
  claims: "4b6cff7cd1576d2e5736a6f6d81d1270f2e2c228b18459896fed1a78326b5652"
related: []
---

## What happens

This contract runs requests from its owner and authorized executors only when the stored policy signer has signed them with ECDSA. If the signer's account moves to real code, every signed request is refused; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [The code](https://etherscan.io/address/0x1899b652313def67a54dc4bbc67252efe55a7fe5#code) recovers the signer with ECDSA and reverts unless it equals the stored policy signer, an account without code.
- [A transaction](https://etherscan.io/tx/0x21f8b878015be8f5f584e5b28a14f937b88293e9182c10bd8afbe3f5a55bd37d) from an authorized executor runs a signed request through this contract.
- [The owner](https://etherscan.io/address/0x776babc8e89093e3766e051462231e5287ad937e), an account without code, can set a new policy signer; other callers are refused.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The two signed entry points (selectors 0xda5776c0 and 0x2c90e491) first require the caller to be the owner (slot 0) or an authorized executor (mapping at slot 3), else Unauthorized(). They load slot 2, whose low 160 bits are the policy signer (policySigner() returns them) and whose byte at bit 224 is the pause flag. After the deadline, epoch and target checks they build an EIP-712 digest, refuse a used digest (mapping at slot 4), require a 65-byte signature with low s and v of 27 or 28, and call the precompile at 0x01 with all remaining gas. A zero result or a result different from the policy signer jumps to the InvalidSignature() revert. There is no ERC-1271 branch. setPolicySigner (0xd5ee2fbe) is owner-only, refuses zero, the owner, the pending owner and authorized executors, writes the new signer into slot 2, emits an event and bumps the policy epoch, which voids requests signed for the old epoch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only EXTCODESIZE and EXTCODEHASH in the code read the request's target, not the signer.
- Ruled out: a fixed gas amount: both recoveries pass all remaining gas (PUSH1 0x01 GAS STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a path without the signature: the owner and executors pass the caller check but the same signature check follows; owner-only sweepToken and sweepNative move tokens and ETH out without a signature.
- Ruled out: a replay showing a revert: the dossier lists none for this code, so the card rests on the bytecode; the old row's claim of an executed revert was not reproduced.
- Ruled out: a paused contract: paused() is false at the block.

### Questions

- Who holds the policy signer key, the owner's team or a separate service? The chain does not show it, so the action is addressed to the owner, who alone can rotate it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
