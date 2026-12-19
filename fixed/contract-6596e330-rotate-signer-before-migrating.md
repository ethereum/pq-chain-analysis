---
id: contract-6596e330-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Payouts need three owner ECDSA signatures; the admin can replace an owner whose account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  code: bytecode
  code_url: https://etherscan.io/address/0x6596e330566ad25284684ae6e2d6006f215fd315#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3290
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner with the admin's owner functions before that owner moves its account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: the code carries OpenZeppelin's ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: sigs
  bytecode: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  has: 696e76616c6964207369676e617475726573
  says: signatures that do not come from owners are refused
  for:
  - notes
- id: no1271
  selector: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  absent: true
  says: no ERC-1271 path
  fn: isValidSignature(bytes32,bytes)
  for:
  - what
- id: required
  call: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  fn: getRequired()(uint256)
  is: '3'
  says: three signatures are required
  for:
  - justification
  - what
- id: owners
  call: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  fn: getOwners()(address[])
  is:
  - '0x92f003be2457143c6909d33bc1698f087660c88d'
  - '0xe9e6c151fe5d606a6d2bd07eff853eb0d787794f'
  - '0x0721d3814d0d89ef65a3a1793f3a83f500a27de1'
  - '0xfbfd50797833504b0661c58fae79a73c2f1df23d'
  - '0x081115240be096c54b5b4e2d729537e5d6044d3f'
  says: five owners at the block
  for:
  - what
- id: add
  selector: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  fn: addOwner(address)
  says: an addOwner function exists
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  selector: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  fn: removeOwner(address)
  says: a removeOwner function exists
  for:
  - action
  - evidence-1
  - justification
  - what
- id: adminstr
  bytecode: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  has: 63616c6c6572206973206e6f74207468652061646d696e6572
  says: owner changes are gated on the adminer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  fn: adminer()(address)
  is: '0x5085DB9fA11BdC21266353cb9345A796F5510bd7'
  says: the admin is this address
  for:
  - action
  - what
- id: adminnonce
  code: '0x5085db9fa11bdc21266353cb9345a796f5510bd7'
  is: empty
  says: the admin is a plain account, presumed live
  for:
  - action
- id: paysel
  bytecode: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  has: 633d4c09c6
  says: the signed function 0x3d4c09c6 is in the code
  for:
  - evidence-2
- id: paytx
  tx: '0x61de10fe6af54964b801f3f4ba491c3aa0247c90c2bff34406cda982820d73ec'
  to: '0x6596e330566ad25284684ae6e2d6006f215fd315'
  ok: true
  says: a signed call to this contract succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6596e330, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 5-owner multisig: payouts need ECDSA signatures from 3 of 5 owners (no ERC-1271, all
    gas); the caller must be an owner but only signatures count toward the threshold; the admin (live key account)
    can replace owners with admin-only addOwner and removeOwner. Re-rated from LOW to INFORMATIONAL PQ-17; holds
    about $3.29k of its own USDT (whose open). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks pass on the node: ECDSA recovery, no ERC-1271, 3 of 5 stored owners, owner functions gated by an EOA admin, and the cited transaction calls 0x3d4c09c6 and moves USDT out of the contract. PQ-17 INFORMATIONAL migration notice with a replaceable signer set is rated by the rules, and the card stays a candidate with its open question."
  claims: "6b9bd5d4d254a2f195e44837fd851d74f43106b45c5937d4e0de00ce1071496c"
related: []
---

## What happens

This multisig pays out when three of its five owners sign with ECDSA, and it asks no signer through ERC-1271. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. The admin can add and remove owners.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x6596e330566ad25284684ae6e2d6006f215fd315#code) checks owner signatures with ECDSA and lets only its admin add or remove owners.
- A [signed payout](https://etherscan.io/tx/0x61de10fe6af54964b801f3f4ba491c3aa0247c90c2bff34406cda982820d73ec) succeeded through the signed function.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. Function 0x3d4c09c6 (six arguments) checks a nonce ('nonce already exists'), recovers signatures with OpenZeppelin ECDSA (staticcall to the precompile with all gas) and requires them to come from stored owners ('invalid signatures', 'number of illegal signers'). getRequired is 3 and getOwners lists five EOAs at the block. addOwner (0x7065cb48), removeOwner (0x173825d9) and replaceOwner (0xe20056e6) are gated by 'caller is not the adminer'; adminer() is an EOA with nonce 0, presumed live. pause/unpause also belong to the admin; paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the selector 0x1626ba7e is absent from the code.
- Ruled out: fixed gas: the staticcall to the precompile passes GAS (all remaining gas).
- Ruled out: proxy: no proxy slots and no delegatecall; the code runs at this address.

### Questions

- Whose money the USDT held here is (users' or the operator's) is not shown by the code; and whether the decompiled reading of 0x3d4c09c6 as a token payout is exact needs verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
