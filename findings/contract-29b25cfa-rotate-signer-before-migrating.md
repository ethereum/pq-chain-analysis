---
id: contract-29b25cfa-rotate-signer-before-migrating
format: 2
title: Zamkuro allowlist signer key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Allowlist mints stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  code: bytecode
  code_url: https://etherscan.io/address/0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code or the allowlist phases
  reopen.
evidence_level: bytecode
checks:
- id: name
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  fn: name()(string)
  is: Zamkuro
  says: the collection's name on chain
  for:
  - what
- id: gate
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 5b6003816003811115611b2557611b2561347e565b14611c65575f611bba304633
  says: mint skips the signature block when the phase is 3, else hashes address(this), chainid and the caller
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 600e546001600160a01b03838116911614155b80611c4357506001600160a01b038216155b15611c61576040516306fb10a9
  says: the recovered address is compared with slot 14; a mismatch or zero address reverts NotAllowlisted
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call in the code
  for:
  - what
- id: signer
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  fn: signer()(address)
  is: '0xe1c0602d1d450064229c3e1903fe88ee790e9300'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  slot: 14
  is: '0x000000000000000000000000e1c0602d1d450064229c3e1903fe88ee790e9300'
  says: slot 14 holds the signer
  for:
  - notes
- id: signer-code
  code: '0xe1c0602d1d450064229c3e1903fe88ee790e9300'
  is: empty
  says: the signer is an account without code
  for:
  - notes
- id: setter
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 5b6114cf611f9e565b600e80546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner runs the owner check and writes the new signer into slot 14
  for:
  - action
  - evidence-3
  - justification
  - what
- id: only-owner
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 5b6008546001600160a01b03163314
  says: the owner check compares slot 8 with the caller
  for:
  - action
  - what
- id: owner
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  fn: owner()(address)
  is: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  says: the owner at the block
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  is: 44
  says: the owner has sent 44 transactions
  for:
  - evidence-3
- id: setter-live
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-3
  - justification
- id: setter-refused
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for:
  - evidence-3
- id: schedule-code
  bytecode: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  has: 5b611655611f9e565b600b805467ffffffffffffffff86166bffffffffffffffffffffffff199091
  says: setSchedule runs the owner check and rewrites the schedule in slot 11
  for:
  - evidence-3
  - what
- id: schedule-live
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  data: '0x8e8431a2000000000000000000000000000000000000000000000000000000006afd1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b400000000000000000000000000000000000000000000000000000000000000b4'
  from: '0xa5f4101a75addd5ad622118604aaa09c5743e024'
  is: 0x
  says: the owner can set a new schedule at the block
  for:
  - evidence-3
  - what
- id: phase
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  fn: phase()(uint8)
  is: '3'
  says: the sale is in phase 3, the public phase, at the block
  for:
  - what
- id: paused
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  fn: paused()(bool)
  is: 'false'
  says: the mint is not paused
  for:
  - what
- id: public-tx
  tx: '0x973ac2a03036bed6c1cc7fd7723a66851bc732cb098a1c4cc3ac35314e7d0c75'
  to: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  ok: true
  says: a public-phase mint with an empty signature succeeded
  for:
  - what
- id: p1-tx
  tx: '0x11409de940c3f2d78a9ce3183dcda1f2087b0ef6bc6de0246302bad5242e69f6'
  to: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  ok: true
  says: a phase-one mint with a signature succeeded
  for:
  - evidence-2
- id: p2-tx
  tx: '0x0cabb23455caaf661e66e7107412c2ecc55a7d70606618161ac65e52a1e20f5a'
  to: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  ok: true
  says: a phase-two mint with a signature succeeded
  for:
  - evidence-2
- id: p1-ok
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  at: 26191172
  from: '0x8a29a54807aff729c347b22f4917325622510e7e'
  data: '0xdb7fd4080000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416115b90b248f32d8c47b2fe9e378999d4a23b2355172763eab24f308d6cf7db07607ca920ebed17c505c43ff550fae6a406961fc10e0193bdfa0f758af8f5f511c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: in phase one the signed minter's signature is accepted
  for:
  - evidence-2
- id: p1-other
  call: '0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92'
  at: 26191172
  from: '0x1111111111111111111111111111111111111111'
  data: '0xdb7fd4080000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416115b90b248f32d8c47b2fe9e378999d4a23b2355172763eab24f308d6cf7db07607ca920ebed17c505c43ff550fae6a406961fc10e0193bdfa0f758af8f5f511c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x06fb10a9'
  says: the same signature from another wallet reverts NotAllowlisted in phase one
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-29b25cfa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Zamkuro allowlist phases accept only signatures from one stored
    signer, owner setSigner. Dormant: public phase 3, owner can reschedule. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode allowlist phases compare recovery with stored signer, owner setSigner; state stated: phases ended, owner can reschedule (dormant)"
  claims: "2ed6a011253362606320316e5457647578b633335a6c3c74dfe345f5db58218e"
related: []
---

## What happens

Zamkuro's allowlist mint phases accept an ECDSA signature from one stored signer key, which the owner can replace. If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. Both phases ended; the public mint needs no signature, but the owner can reopen them.

## Evidence

- The [contract code](https://etherscan.io/address/0x29b25cfa03d87bf77a85dc57d57cd0fc700dfa92#code) recovers a signature over the contract, chain, minter and phase, and reverts unless it is the stored signer.
- [A phase-one mint](https://etherscan.io/tx/0x11409de940c3f2d78a9ce3183dcda1f2087b0ef6bc6de0246302bad5242e69f6) carried the signer's signature; the same signature from another wallet reverts.
- The [owner](https://etherscan.io/address/0xa5f4101a75addd5ad622118604aaa09c5743e024) can replace the signer and set a new mint schedule; both calls succeed from it.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation. mint(uint256,bytes) (selector 0xdb7fd408) works out the phase from the schedule in slot 11. At offset 0x1b11 it jumps past the signature block when the phase is 3 (public). Otherwise it hashes address(this), chainid, caller and the phase, recovers the 65-byte signature through OpenZeppelin's ECDSA (staticcall to precompile 1 with all gas, 0x2f31), and at 0x1c1f compares the result with slot 14, reverting NotAllowlisted (0x06fb10a9) on an error, a mismatch or a zero address. Slot 14 holds 0xe1c0602d1d450064229c3e1903fe88ee790e9300, an account without code and with nonce 0. setSigner (0x6c19e783, body 0x14c7) runs the owner check at 0x1f9e (slot 8 == caller) and writes slot 14; setSchedule (0x8e8431a2, body 0x164d) runs the same owner check and rewrites slot 11 with no other guard, so the owner can put the sale back into phases 1 and 2. At the block phase() is 3, paused() is false and 9 of 2,222 tokens are minted; schedule() shows phases 1 and 2 lasted 180 seconds each and phase 3 has no end. Offline, the signatures of the phase-one and phase-two mints recover 0xe1c0... over keccak(abi.encode(contract, chainid, minter, phase)) with the EIP-191 prefix.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount: the ecrecover staticcall forwards all remaining gas (GAS before STATICCALL at 0x2f30), so nothing breaks with nobody migrating.
- Ruled out: A closed path: phases 1 and 2 are over, but setSchedule (owner-only, no other guard) can reopen them, and an eth_call of it from the owner succeeds at the block.
- Ruled out: Public-phase mints: they skip the signature (the latest traced mints recovered nothing, and tx 0x973ac2a0... minted with an empty signature).
- Ruled out: Copies and proxies: the dossier lists no copies, proxies or dependents; the address is called directly (21 transactions in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
