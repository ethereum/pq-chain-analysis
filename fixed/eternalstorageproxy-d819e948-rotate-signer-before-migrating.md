---
id: eternalstorageproxy-d819e948-rotate-signer-before-migrating
format: 2
title: Signature check trusts callers listed by a separate validator contract
status: candidate
severity: INFORMATIONAL
justification: The path asks a separate contract who is listed and compares the signature with the caller.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0xd819e948b14ca6aad2b7ffd333ccdf732b129eed#code
  copies: 1
  admin: '0x68445b9e334374435b26ff75f4236b8a152ab9a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl
  call: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  fn: implementation()(address)
  is: '0x46d811fa0a435ea9bce8cae11ebf9fbd0a60256d'
  says: the contract's implementation() reads this address
  for:
  - notes
- id: valc
  call: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  fn: validatorContract()(address)
  is: '0x94631d8482d5c581f22fa7913e62df30546d08fe'
  says: validatorContract() reads another contract
  for:
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0x46d811fa0a435ea9bce8cae11ebf9fbd0a60256d'
  fn: submitSignature(bytes,bytes)
  says: the implementation's code carries the submitSignature selector
  for:
  - what
- id: accept
  call: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004127b11f043a6f58c6ff7aa62342a0925b0fe150ee39d47fbb653f6a1533b44b822bccca79b18dc32e4a6d295df30a4a7fa567e574eb10d0d1360215e450fceb2c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000'
  from: '0x252dae0a4b9d9b80f504f6418acd2d364c0c59cd'
  override:
    '0x94631d8482d5c581f22fa7913e62df30546d08fe':
      code: '0x600160005260206000f3'
  is: 0x
  says: with a stub validator contract answering 1 to every call, a call from the key's own account does not revert
  for:
  - justification
  - what
- id: refuse-list
  call: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004127b11f043a6f58c6ff7aa62342a0925b0fe150ee39d47fbb653f6a1533b44b822bccca79b18dc32e4a6d295df30a4a7fa567e574eb10d0d1360215e450fceb2c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000'
  from: '0x252dae0a4b9d9b80f504f6418acd2d364c0c59cd'
  reverts: true
  says: 'the same call without the stub reverts: the throwaway caller is not accepted by the real validator contract'
  for:
  - justification
  - what
- id: refuse-sig
  call: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041af4a9cc1ed22de0403a275fe939d24a23731e2244a73a21e356aa5ed666028803e956c7e27f2d94e81af3695a604d0ae27a4f726b411c87916bf660f596f0a401b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000'
  from: '0x252dae0a4b9d9b80f504f6418acd2d364c0c59cd'
  override:
    '0x94631d8482d5c581f22fa7913e62df30546d08fe':
      code: '0x600160005260206000f3'
  reverts: true
  says: with the stub, a signature by another key reverts
  for:
  - justification
  - what
- id: refuse-sig-code
  call: '0xd819e948b14ca6aad2b7ffd333ccdf732b129eed'
  data: '0x630cea8e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041af4a9cc1ed22de0403a275fe939d24a23731e2244a73a21e356aa5ed666028803e956c7e27f2d94e81af3695a604d0ae27a4f726b411c87916bf660f596f0a401b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000741111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000'
  from: '0x252dae0a4b9d9b80f504f6418acd2d364c0c59cd'
  override:
    '0x94631d8482d5c581f22fa7913e62df30546d08fe':
      code: '0x600160005260206000f3'
    '0x252dae0a4b9d9b80f504f6418acd2d364c0c59cd':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call, with the caller's account also given code that answers the ERC-1271 magic value, still reverts
  for:
  - what
- id: nreq
  call: '0x94631d8482d5c581f22fa7913e62df30546d08fe'
  fn: requiredSignatures()(uint256)
  is: 2
  says: the validator contract's requiredSignatures() reads 2
  for:
  - notes
- id: ncount
  call: '0x94631d8482d5c581f22fa7913e62df30546d08fe'
  fn: validatorCount()(uint256)
  is: 3
  says: the validator contract's validatorCount() reads 3
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd819e948, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The path asks a separate contract who is listed and compares the signature
    with the caller. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: valc reads the validator address (differs from the proxy); accept, refuse-list and refuse-sig vary one variable each (stub validator code, then signature), refuse-sig-code adds caller code and still reverts. Card states what it reads and leaves who is listed/who can replace validators as an open question of a candidate (rule 6)."
  claims: "687275aa0c859d744a866043c1d6704e0e17d19f17d72f7b820a5fc471356ad1"
related: []
---

## What happens

A signature submission passes when the validator contract lists the caller and the signature recovers to that caller. A caller account with code that answers the ERC-1271 magic value does not make another key's signature pass.

## Evidence

- [The contract](https://etherscan.io/address/0xd819e948b14ca6aad2b7ffd333ccdf732b129eed#code) reads its validator contract's address, which differs from its own.

## Reviewer notes

### Mechanism

accept, refuse-list and refuse-sig change one variable each: the validator contract's code, then the signature. refuse-sig-code adds code at the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Who is listed as a validator was not read: validatorCount reads 3 and requiredSignatures reads 2 (ncount, nreq).

### Questions

- Who can replace a listed validator, and which accounts are listed, is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
