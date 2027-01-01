---
id: contract-c3dace2f-okx-wallet-link-groth16
format: 2
title: Quantum attacker can forge proofs adding owners to OKX CEX Wallet users' wallets
status: confirmed
severity: LOW
justification: 'Forged with the trapdoor and the clone''s ECDSA key; LOW: the owner timelock can move the pauser
  role to a safe account.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88'
  project: okx
  code: bytecode
  code_url: https://etherscan.io/address/0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88#code
  copies: 2
  family: '0xd40fa1b6b61a9066689423308e927b53801f2721bea2b4218104b7b5fce21d26'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12112
impact: funds-loss
action: Have the registry's owner move the pauser role to an account a quantum computer cannot sign for, ready to
  pause; retire the mail-proof link.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88'
  fn: verifyProof(uint256[2],uint256[2][2],uint256[2],uint256[37])
  says: the verifier exposes verifyProof with 37 public inputs
  for:
  - evidence-1
  - what
- id: b1
  bytecode: '0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88'
  has: 60076107d05a03fa
  says: the code calls the BN254 multiplication precompile
  for:
  - evidence-1
  - what
- id: b2
  bytecode: '0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88'
  has: 60066107d05a03fa
  says: the code calls the BN254 addition precompile
  for:
  - evidence-1
  - what
- id: b3
  bytecode: '0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88'
  has: 60086107d05a03fa
  says: the code calls the BN254 pairing precompile
  for:
  - evidence-1
  - justification
  - what
- id: vproj
  call: '0xea93c8d93b053ba360dd720986147559f5550b38'
  fn: project()(string)
  is: OKX CEX Wallet
  says: the validator names its project OKX CEX Wallet
  for:
  - evidence-2
  - project
  - what
- id: vver
  call: '0xea93c8d93b053ba360dd720986147559f5550b38'
  fn: verifier()(address)
  is: '0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88'
  says: the validator's verifier is this contract
  for:
  - evidence-2
  - what
- id: vreg
  call: '0xea93c8d93b053ba360dd720986147559f5550b38'
  fn: registry()(address)
  is: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  says: the validator's key-hash registry
  for:
  - evidence-2
  - what
- id: vkh
  bytecode: '0xea93c8d93b053ba360dd720986147559f5550b38'
  has: 7fdee3d60000000000000000000000000000000000000000000000000000000000815273ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000003175dd6cf68f98837eaff53ae8e30fd877679baa169263dee3d600
  says: the validator calls isKeyHashValid on its registry
  for:
  - action
  - evidence-2
  - what
- id: vfalse
  bytecode: '0xea93c8d93b053ba360dd720986147559f5550b38'
  has: 61025a575f91505061034856
  says: the validator returns false when the registry does not approve the key hash
  for:
  - evidence-2
  - what
- id: vcall
  bytecode: '0xea93c8d93b053ba360dd720986147559f5550b38'
  has: 7f7685257100000000000000000000000000000000000000000000000000000000815290915073ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000c3dace2faf78f7bd7eb4c837f73ed81ed5135b881690637685257190
  says: the validator then calls verifyProof on this verifier
  for:
  - evidence-2
  - what
- id: rgate
  bytecode: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  has: 5f805474010000000000000000000000000000000000000000900460ff161561042e57505f61044c56
  says: isKeyHashValid returns false while the registry is paused
  for:
  - what
- id: paused
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  fn: paused()(bool)
  is: false
  says: the registry is not paused at the block
  for:
  - what
- id: pausednow
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  fn: paused()(bool)
  is: false
  at: 26538999
  says: the registry is still not paused at block 26,538,999
  for:
  - what
- id: pauser
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  fn: pauser()(address)
  is: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  says: the registry's pauser
  for:
  - action
  - what
- id: pacode
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  says: the pauser is an account without code
  for:
  - what
- id: panonce
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 60
  says: 'the pauser has nonce 60: a live key'
  for:
  - what
- id: pauseok
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  data: '0x8456cb59'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 0x
  says: pause() succeeds when the pauser calls it
  for:
  - action
  - what
- id: keyok
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  data: '0xdee3d600e7d8334e15ed000a6d45f568155fa9dcbc296064239bb5f9e987709c910e9662181ab950d973ee53838532ecb1b8b11528f6ea7ab08e2868fb3218464052f953'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the registry approves the qq.com key hash used in that transaction
  for:
  - action
- id: cbind
  call: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  data: '0xb8fdeadf'
  is: '0x801263bf0ba5a6f606286d91dd77e7fed243ec5453f2398cf6b2ccc628984d21'
  says: the clone stores one hash of its credential ids and validators
  for:
  - evidence-3
  - what
  - whose
- id: cfn
  call: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  data: '0xb0c4e825000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000021dee83d19ceafc039323f4034780f567bad3d4bb508e86ffcfc62777cd00cf39ac03cb8108eeaa623c69e0fc5e590d7ad0aed4856346aaeaf871a8d2db7b63f40000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ea93c8d93b053ba360dd720986147559f5550b3800000000000000000000000098ab855dac8dcc24e47f1f5dbf68561ce412dc40'
  is: '0x801263bf0ba5a6f606286d91dd77e7fed243ec5453f2398cf6b2ccc628984d21'
  says: that hash is of this validator and the ECDSA validator with their credential ids
  for:
  - evidence-3
  - what
- id: e98
  bytecode: '0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40'
  has: 60019060a0016020604051602081039080840390855afa
  says: the second validator recovers a signer with the ecrecover precompile
  for:
  - justification
  - what
- id: tx
  tx: '0xe094d82dfa6fa65a0f44937cd59a62ae1feb5fb737aeaa984a485ffa33f86043'
  to: '0x6f714629052538051c41d5965369bec0eea594e3'
  ok: true
  says: the transaction through the clone's router succeeded
  for:
  - evidence-3
  - what
- id: clog
  logs: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  topic: '0x1ad8b24daef6c33df3a29fcd46cd891854b54c1270ff1432a18798f65a16b37a'
  from: 26438885
  to: 26438885
  count: 1
  says: the clone logged one execution in that block
  for:
  - evidence-3
  - what
- id: olog
  logs: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  topic: '0xa4715788e87597f0794c5c3d35a25a5357d7ed7eb7f09f1ca1270964a44b6e36'
  from: 26438885
  to: 26438885
  count: 1
  has: 18af4391ed1ad7a784a7f4c8f01f7cd72e4da69c1591e2c0fe4791007ef118bf
  says: the smart wallet logged OwnerAdded for the new owner in that block
  for:
  - evidence-3
  - what
  - whose
- id: cimpl
  bytecode: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  has: d8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1
  says: the clone runs the clone implementation 0xd8f8b2eb...b8b1
  for:
  - what
- id: cloop
  bytecode: '0xd8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1'
  has: 80610551576040517f8baa579f00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b50600101610395
  says: the clone reverts InvalidSignature unless each bound validator returns true
  for:
  - justification
  - what
- id: cadd
  bytecode: '0xd8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1'
  has: 7f7935e145
  says: the clone builds an addOwner call for the wallet
  for:
  - evidence-3
  - what
  - whose
- id: cexec
  bytecode: '0xd8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1'
  has: 633f707e6b
  says: the clone sends it through the wallet's execute
  for:
  - what
- id: owner
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  fn: owner()(address)
  is: '0xca9b5728cb353afcf6e41afd8b71f7ceb0aa703b'
  says: the registry's owner is the timelock contract 0xca9b5728...703b
  for:
  - action
  - justification
- id: delay
  call: '0xca9b5728cb353afcf6e41afd8b71f7ceb0aa703b'
  fn: getMinDelay()(uint256)
  is: '43200'
  says: the owner timelock's minimum delay is 12 hours
  for:
  - justification
- id: tpok
  call: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  data: '0x4421ea21000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xca9b5728cb353afcf6e41afd8b71f7ceb0aa703b'
  is: 0x
  says: transferPauser succeeds when the owner calls it
  for:
  - action
  - justification
- id: udisp
  bytecode: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  has: 633f4ba83a146100de57
  says: unpause() (0x3f4ba83a) is dispatched to its handler at 0x00de
  for:
  - what
- id: upgate
  bytecode: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  has: 5b6102096104f7565b61021161054a56
  says: unpause() runs the pauser check at 0x04f7, then lifts the pause
  for:
  - what
- id: pgate
  bytecode: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  has: 5b6103286104f7565b61021161083e56
  says: pause() runs the same pauser check at 0x04f7, then pauses
  for:
  - what
- id: pcheck
  bytecode: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  has: 5b60015473ffffffffffffffffffffffffffffffffffffffff16331461021157
  says: the check at 0x04f7 requires the caller to be the pauser stored in slot 1
  for:
  - what
- id: ujump
  bytecode: '0x3175dd6cf68f98837eaff53ae8e30fd877679baa'
  has: 5b6100e661020156
  says: the handler at 0x00de jumps to unpause() at 0x0201
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-c3dace2f-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Requeued first-study row, fully reviewed: OKX CEX wallet-link Groth16 verifier (unverified). Wallet
    clones bound to it and to the ECDSA validator 0x98ab...dc40 add an owner to a user''s OKX wallet only if every
    bound validator passes; a quantum attacker who forges the proof (setup trapdoor) and recovers the clone''s ECDSA
    key adds itself as owner. The registry''s pauser can pause, but its exposed key can also unpause; the owner
    timelock (12 h) can move the pauser. LOW PQ-7, funds-loss, users, candidate (unverified). Refuter objected to
    the pause wording, the missing second check, the action and the title; the author reworked the card; the same
    refuter agreed. The new card replaces contract-c3dace2f-wallet-link-groth16. Row added: the ECDSA validator
    0x98ab...dc40.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team okx rests on `vproj`: OKX CEX Wallet"
  claims: "e735e5d64426bce0da9ff7c9e7a1ca7741757da091717390d9d348fef32b8582"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the validator needs its registry's approval and this BN254 verifier; the clone also needs its ECDSA validator; the timelocked owner can move the pauser role; the path is live."
  claims: "07b035b15f04b63ca1fcf93905be5cacc28c0f5fe6b5dbf497600a1da3d32b4a"
related: []
---

## What happens

It checks Groth16 proofs for the OKX CEX Wallet validator, gated by a key registry. A user's clone adds an owner to that user's wallet once this and an ECDSA validator pass. A quantum attacker with the trapdoor and that key adds itself; a registry pause stops it, but the pauser's key can unpause.

## Evidence

- [The code](https://etherscan.io/address/0xc3dace2faf78f7bd7eb4c837f73ed81ed5135b88#code) folds 37 public inputs with BN254 multiplication and addition and ends with a pairing check.
- [The OKX CEX Wallet validator](https://etherscan.io/address/0xea93c8d93b053ba360dd720986147559f5550b38#code) returns false unless its registry approves the key hash, then calls this verifier.
- [A transaction](https://etherscan.io/tx/0xe094d82dfa6fa65a0f44937cd59a62ae1feb5fb737aeaa984a485ffa33f86043) through a clone bound to that validator added an owner to [a smart wallet](https://etherscan.io/address/0x73026d7c59bc54cfb00c878ae9d8ab895048b67e).

## Reviewer notes

### Mechanism

verifyProof (0x76852571) folds 37 public inputs with BN254 precompiles 0x07 and 0x06 and ends with a 0x08 pairing check; no storage, owner or proxy. Validator 0xea93c8d93b053ba360dd720986147559f5550b38 (project() 'OKX CEX Wallet') holds this verifier and registry 0x3175dd6cf68f98837eaff53ae8e30fd877679baa as immutables; it returns false unless isKeyHashValid(keccak(domain), keyHash), else returns verifyProof. The registry answers false while paused. pause() and unpause() check the pauser 0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb, an EOA with nonce 60; only the owner, timelock 0xca9b5728cb353afcf6e41afd8b71f7ceb0aa703b (12-hour delay), can move the pauser role. Each user's clone (implementation 0xd8f8b2eb...b8b1) stores keccak(credential ids, validators); execute calls every bound validator and reverts unless each returns true, then calls addOwner through the wallet's execute. Clone 0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f binds this validator and ECDSA validator 0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40. Transaction 0xe094d82d... (block 26,438,885) through 0x6f714629052538051c41d5965369bec0eea594e3 carried a qq.com proof and a 65-byte signature; wallet 0x73026d7c59bc54cfb00c878ae9d8ab895048b67e logged OwnerAdded. A quantum attacker with the Groth16 trapdoor and the ECDSA key behind the clone's credential can add itself as owner; the same attacker can recover the pauser's key and unpause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unused: the dossier counts 12,112 transactions calling this verifier in 90 days, the last at block 26,438,885, when the transaction above ran.
- Ruled out: path closed: the registry is not paused at blocks 26,438,999 and 26,538,999 and approves the qq.com key hash used then.
- Ruled out: a forged proof alone: the clone also requires the ECDSA validator, so the attacker needs that key too.
- Ruled out: the pause as a fix on its own: the pauser's exposed key can unpause; LOW rests on the owner timelock moving the role (transferPauser succeeds from it).
- Ruled out: an admin on the verifier: none (no storage, owner or proxy).
- Ruled out: filed card contract-c3dace2f-wallet-link-groth16: same verdict and rating; this one adds the registry gate, the pauser's state and the added owner.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
