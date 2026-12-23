---
id: contract-a47f02fb-rotate-signer-before-migrating
format: 2
title: Investment pool's payout signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  code: bytecode
  code_url: https://etherscan.io/address/0xa47f02fbe22d541b70be1799416d30cd987540ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe180e70605acf349cf8fac2be475272688578e68'
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with verifySign before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsastr
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: 'the code carries the OpenZeppelin ECDSA error ''ECDSA: invalid signature length'''
  for:
  - what
- id: ethmsg
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the certificate hash is prefixed with the Ethereum signed-message header before recovery
  for:
  - what
- id: compare
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 5b600a549091506001600160a01b03808316911614
  says: after recovery the code loads slot 10 and requires the recovered address to equal it
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  slot: 10
  is: '0x00000000000000000000000028fef008d6f9d3695a920de9c59f8e3439602f0d'
  says: the stored signing key is 0x28fe…2f0d
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x28fef008d6f9d3695a920de9c59f8e3439602f0d'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x28fef008d6f9d3695a920de9c59f8e3439602f0d'
  is: 0
  says: the signing key's account has a nonce of 0
  for:
  - notes
- id: no1271
  selector: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 5b600a80546001600160a01b0319166001600160a01b0383169081179091556040519081527fc643e3dd0b9cc0e4f9ef334314dd6547a501c2b55ab40d2acf5709831dbd4d94
  says: verifySign writes the new key into slot 10 and emits VerifyUpdate(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 611490612105565b61149981613a1d56
  says: verifySign first runs the owner check before writing the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercheck
  bytecode: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  has: 5b6000546001600160a01b03163314
  says: the owner check requires the caller to equal the address in slot 0
  for:
  - notes
- id: owner
  call: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  fn: owner()(address)
  is: '0xe180e70605acf349cf8fac2be475272688578e68'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xe180e70605acf349cf8fac2be475272688578e68'
  is: 23
  says: the owner account has a nonce of 23
  for:
  - notes
- id: pool7
  storage: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  slot: '0xdae089abd7155aa13ce498edb0d7a7156b783d015031f10c9a3d4f5fcb518976'
  is: '0x0000000000000000000000000000000000000000000000000000000000000101'
  says: pool 7's flags are set, its payout flag (second byte) included
  for:
  - evidence-2
- id: invest
  logs: '0xa47f02fbe22d541b70be1799416d30cd987540ab'
  topic: '0xd66f0e6dc83d841761085742b77f03135f0f8b45c502c500e90f16af6b333474'
  from: 17335885
  to: 17335885
  count: 1
  has: 6f9a0256f03389d27078b5f4210a849c7900cffc
  says: an investor other than the owner put funds into pool 7
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a47f02fb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified investment pool: Extract pays investors only on an ECDSA certificate from the key
    in slot 10, no ERC-1271; only the owner, a live plain account, replaces it with verifySign; pool 7 payouts open.
    LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payouts recover the certificate signer and require the slot-10 key, no ERC-1271 (recover, compare, signer); only the owner can verifySign (setter, onlyowner)"
  claims: "3ea21842d2342ae1d9cb65799ec566c2d2e7b8368696caf19adccd852e8060e1"
related: []
---

## What happens

Investors take payouts from its pools with a certificate signed with ECDSA by one stored key; it never asks a contract wallet. If that key's account takes real code, payouts stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa47f02fbe22d541b70be1799416d30cd987540ab#code) recovers the certificate's signer with ECDSA and requires it to equal the stored key.
- The [owner](https://etherscan.io/address/0xe180e70605acf349cf8fac2be475272688578e68) can replace the key with verifySign; pool 7 has payouts open.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly and a decompilation. Extract (selector 0x36d31107) checks that the pool's payout flag is set (mapping at slot 12, field 5, second byte, else 'extract closed'), that the deadline is in the future, and that the certificate was not used before (mapping at slot 11). It hashes the pool, the caller, the chain id and the amounts, prefixes the Ethereum signed-message header, recovers the signer with an OpenZeppelin-style ECDSA.recover (the precompile gets all remaining gas), and requires it to equal the address in slot 10, else 'Staked::invalid certificate'. It then marks the certificate used and transfers the token or ETH to the caller. verifySign (0x6f151a38) is behind the owner check of slot 0 and writes slot 10, emitting VerifyUpdate. The owner is an EOA with a nonce of 23; the signing key is an EOA with a nonce of 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is pushed in the code; the only recovery is in Extract.
- Ruled out: a failure with nobody migrating: the recovery call forwards all remaining gas (GAS before STATICCALL), so no gas amount is fixed in the code.
- Ruled out: a user's own signature (the shortcut or own-exit patterns): the recovered address is compared with the stored key in slot 10, not with the caller or a named user.
- Ruled out: a direct payout without the key: the owner can move tokens and ETH out with tokenExtract, but investors have no unsigned exit.
- Ruled out: a closed path: pool 7's payout flag is set at the block, and the owner can open other pools.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
