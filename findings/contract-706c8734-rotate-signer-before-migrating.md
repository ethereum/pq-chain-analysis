---
id: contract-706c8734-rotate-signer-before-migrating
format: 2
title: Pool's quote signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the operator can replace that key with updateSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x706c873411ab426eda10ecbd16f9c6d9fa4f483c'
  code: bytecode
  code_url: https://etherscan.io/address/0x706c873411ab426eda10ecbd16f9c6d9fa4f483c#code
  proxy_of: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  copies: 4
  family: a6e0241a1434490e18477b4cedde7e5a
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call updateSigner with a new key before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  has: 5b60006001868686866040516000815260200160405260405162002fc7949392919062003949565b6020604051602081039080840390855afa
  says: the recovery calls precompile 1 with all remaining gas (GAS before STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  has: 6035546001600160a01b031662002b93838363ffffffff62002d2b16565b6001600160a01b031614
  says: the address returned by the recovery routine is compared with the signer in slot 0x35
  for:
  - evidence-1
  - justification
  - what
- id: router-gate
  bytecode: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  has: 336000908152603a602052604090205460ff16
  says: the signed function first requires the caller to be flagged in the mapping at slot 0x3a
  for:
  - what
- id: update
  bytecode: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  has: 6036546001600160a01b03163314620018595760405162461bcd60e51b8152600401620007f690620039f0565b6035805473ffffffffffffffffffffffffffffffffffffffff19166001600160a01b03831690811790915560005b600a811015620018ab576000818152603c60205260409020829055
  says: updateSigner requires the caller to be the address in slot 0x36, then writes the new signer to slot 0x35
    and to mapping 0x3c entries 0 to 9
  for:
  - action
  - justification
  - what
- id: update-selector
  selector: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  fn: updateSigner(address)
  says: the implementation exposes updateSigner(address)
  for:
  - notes
- id: no-1271
  bytecode: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc985d4f9e2c636551d501bac1c42e41b574e5c16'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: signer
  call: '0x706c873411ab426eda10ecbd16f9c6d9fa4f483c'
  fn: getSigner()(address)
  is: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  says: the pool's signer
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x706c873411ab426eda10ecbd16f9c6d9fa4f483c'
  slot: '0x33d13c149959174817b07214f6faff3d4c1d39ff89c6e7f82e2df5f04c00a0ec'
  is: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  says: mapping 0x3c entry 0 holds the same signer
  for:
  - evidence-2
  - what
- id: operator
  storage: '0x706c873411ab426eda10ecbd16f9c6d9fa4f483c'
  slot: '0x36'
  is: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  says: the operator allowed to call updateSigner is the signer's own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: operator-live
  nonce: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  is: 986
  says: the signer and operator account has sent 986 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-706c8734, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x706c8734 is a 45-byte clone of unverified pool code 0xc985d4f9 whose
    signed function, called by an authorized router, accepts a quote only when ecrecover returns the signer kept
    in storage (slot 0x35 and mapping 0x3c); no ERC-1271 path, recovery forwards all gas, so EIP-8151 breaks nothing
    by itself: a migration notice (PQ-17, INFORMATIONAL, liveness). The operator in slot 0x36, the same live code-less
    account (986 transactions), can replace the key with updateSigner and re-authorize routers, so the path is not
    closed for good. The card stays a candidate on its open question (which router the pool authorizes today). The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with slot 0x35, no ERC-1271, updateSigner gated on slot 0x36; node shows 0x2150dd46 as codeless signer and operator, nonce 986."
  claims: "7a15367d1addfb2022a225ed2b3fe98152051ab851df80d31731e686c959f9c5"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the implementation recovers to the stored signer with no ERC-1271 path (ecrecover, compare, no-1271), and updateSigner, gated to the operator which is the signer's own live account, replaces it (update, operator)"
  claims: "7a15367d1addfb2022a225ed2b3fe98152051ab851df80d31731e686c959f9c5"
related: []
---

## What happens

This pool accepts a signed call from an authorized router only if ecrecover returns the signer key kept in its storage. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The operator, today the same address, can replace the key.

## Evidence

- [Pool code](https://etherscan.io/address/0xc985d4f9e2c636551d501bac1c42e41b574e5c16#code) recovers the signer with ecrecover, compares it with the stored key and has no ERC-1271 path.
- [This pool](https://etherscan.io/address/0x706c873411ab426eda10ecbd16f9c6d9fa4f483c) keeps 0x2150dd462b496bd5e4a37b5411c13319427be83e, an account without code, as both signer and operator.

## Reviewer notes

### Mechanism

Read from the disassembly of the implementation 0xc985d4f9 (unverified); this address is an EIP-1167 clone of it. Selector 0xecc0661a enters at 0x21b4: it requires the caller to be flagged in the mapping at slot 0x3a (authorized routers), that the pause byte in slot 0x38 is clear, then hashes the quote (0x2b19) and checks it at 0x2b5f. For mode 2 the recovered address must equal slot 0x35 (getSigner); otherwise it must equal the low 160 bits of mapping 0x3c[i], whose entries 0..9 also hold the signer. Recovery is OpenZeppelin-style ECDSA (65-byte signature, s and v checks) calling precompile 1 with all remaining gas at 0x2fd8. updateSigner (0xa7ecd37e, body 0x180c) requires caller == slot 0x36 (operations), writes the new signer to slot 0x35 and to mapping 0x3c[0..9]. At block 26,438,999 slot 0x35, slot 0x36 and mapping 0x3c[0] all hold 0x2150dd46, an account with no code and nonce 986. The pause byte of slot 0x38 is zero. initialize sets slot 0x35 signer, 0x36 operations, 0x38 a token, 0x37 the caller, and flags one router in mapping 0x3a; the operator can flag more through a setter gated on slot 0x36 (0x260f).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's bytecode.
- Ruled out: a fixed gas amount to the precompile: the call at 0x2fd8 forwards GAS (all remaining gas).
- Ruled out: a second signed path: 0x2b5f, the only caller of the recovery routine 0x2d2b, is reached only from 0xecc0661a.
- Ruled out: the signer already being a contract: the code at 0x2150dd46 is empty at the block, and it has sent 986 transactions.

### Questions

- Which router does this pool authorize in the mapping at slot 0x3a? Neither its factory 0x2aaa5299258d90478fb3543f72e543c3f66ecc70 (slot 0x37) nor 0xcc3ee865aee5f7760bd1a75e0e10a4b69ea5241d (returned by that factory's selector 0x9df4accd) is flagged at the block; the initialize transaction or the pool's logs would name it, and say whether the signed path is reachable today.
- Which team runs this pool and its factory? The code is unverified, and the pool's on-chain name is 'shitcoinPool'.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
