---
id: contract-64898822-signed-shortcut-lost
format: 2
title: Gwei Pepe holders with real-code accounts lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses both signed paths only; direct approve and delegate
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  code: bytecode
  code_url: https://etherscan.io/address/0x64898822bbac317b96a791f0cdafc544dc8c923b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Approve and delegate by direct call instead of by signature before moving an account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: name()(string)
  is: Gwei Pepe
  says: the contract names itself Gwei Pepe
  for:
  - what
- id: supply
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: totalSupply()(uint256)
  is: '999999999999999999999987939'
  says: the supply is not zero, so holders exist
  for:
  - what
  - whose
- id: permitok
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x33C6deF2ca027d4B1f6A625beAE02F8E3553a959'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 28
  - '0xa1d4ed969f774fff8f33d3382203ae7c4cbcdf7c7b1cbf50fe52c386d2cfa278'
  - '0x6b48c2a503b02a3c98ab995a5fcb606f477b00af5df298231f5f683441dde1ab'
  says: permit accepts a signature made by the owner's own key
  is: ''
  for:
  - evidence-1
  - what
- id: permitwrong
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xE000000000000000000000000000000000000001'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 28
  - '0xa1d4ed969f774fff8f33d3382203ae7c4cbcdf7c7b1cbf50fe52c386d2cfa278'
  - '0x6b48c2a503b02a3c98ab995a5fcb606f477b00af5df298231f5f683441dde1ab'
  reverts_with: '0x4b800e46'
  says: 'the same signature is refused for another owner: the owner must be the key the signature recovers to'
  for:
  - evidence-1
- id: permitstub
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xE000000000000000000000000000000000000001'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 28
  - '0xa1d4ed969f774fff8f33d3382203ae7c4cbcdf7c7b1cbf50fe52c386d2cfa278'
  - '0x6b48c2a503b02a3c98ab995a5fcb606f477b00af5df298231f5f683441dde1ab'
  override:
    '0xe000000000000000000000000000000000000001':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: an owner whose account holds code that answers the ERC-1271 magic value for any signature is still refused
  for:
  - evidence-1
  - justification
  - what
- id: permitexpired
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x33C6deF2ca027d4B1f6A625beAE02F8E3553a959'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1
  - 28
  - '0xa1d4ed969f774fff8f33d3382203ae7c4cbcdf7c7b1cbf50fe52c386d2cfa278'
  - '0x6b48c2a503b02a3c98ab995a5fcb606f477b00af5df298231f5f683441dde1ab'
  reverts_with: '0x62791302'
  says: a deadline in the past is refused
  for:
  - notes
- id: delegateok
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 4102444800
  - 27
  - '0xee237dc6d36385cc39dc8c5c70199f6e7da061eb525d4e687e985f27e2434ebb'
  - '0x5023e7119b1d4ec0168c79558df86485f8d78589cb12e0a10f216e268448a77d'
  says: delegateBySig accepts a signature made by a throwaway key
  is: ''
  for:
  - evidence-2
  - what
- id: delegatenonce
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 27
  - '0xee237dc6d36385cc39dc8c5c70199f6e7da061eb525d4e687e985f27e2434ebb'
  - '0x5023e7119b1d4ec0168c79558df86485f8d78589cb12e0a10f216e268448a77d'
  reverts_with: '0x752d88c0'
  says: a wrong nonce is refused
  for:
  - notes
- id: approvedirect
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x33C6deF2ca027d4B1f6A625beAE02F8E3553a959'
  is: true
  says: a holder approves a spender by calling approve itself
  for:
  - action
  - justification
  - what
- id: delegatedirect
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: delegate(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x33C6deF2ca027d4B1f6A625beAE02F8E3553a959'
  says: a holder picks a delegate by calling delegate itself
  is: ''
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc1271
  bytecode: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the code
  for:
  - what
- id: nopaused
  selector: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - notes
- id: noowner
  selector: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - notes
- id: nonceof
  call: '0x64898822bbac317b96a791f0cdafc544dc8c923b'
  fn: nonces(address)(uint256)
  args:
  - '0x33C6deF2ca027d4B1f6A625beAE02F8E3553a959'
  is: 0
  says: the throwaway key has used no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64898822, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Gwei Pepe holders with real-code accounts lose permit and signed
    delegation. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic
    value is refused; the holder''s direct call still works); path state as the card states it from the guards read:
    Both signed paths run now: valid signatures pass. Evidence: bytecode evidence (unverified code), a candidate.
    No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok/delegateok pass, permitstub refused with ERC-1271 stub, noerc1271 absent, approvedirect/delegatedirect work: PQ-19 shortcut, live paths stated"
  claims: "32e2e435f63a59d1ece6e31a51b0c606ab7d4507f02fc0a371cc6bc3bc4ba9a1"
related: []
---

## What happens

Gwei Pepe lets a holder approve or delegate by signature or by direct call. The signed paths use plain ECDSA and never ask the holder's account through ERC-1271. A holder whose account takes real code loses them; the direct calls keep working. Both signed paths run now: valid signatures pass.

## Evidence

- [Code page](https://etherscan.io/address/0x64898822bbac317b96a791f0cdafc544dc8c923b#code): permit accepts a valid signature, and refuses an owner with an ERC-1271 stub.
- [Code page](https://etherscan.io/address/0x64898822bbac317b96a791f0cdafc544dc8c923b#code): delegateBySig accepts a valid signature; the holder's own delegate call works.

## Reviewer notes

### Mechanism

Unverified code, judged from calls. permitok and delegateok: a signature made by a throwaway key is accepted for the address of that key. permitwrong: naming another owner is refused, so the owner must equal the recovered key. permitstub: an owner whose account holds code answering the ERC-1271 magic value is still refused. delegatenonce: the delegation nonce is read for the recovered address. noerc1271: the ERC-1271 selector is absent from the code. permitexpired: the deadline guard. nonceof: no earlier use of the throwaway key. The decompiler was not used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: noerc1271 (selector absent) and permitstub (a stub answering the magic value is refused).
- Ruled out: a pause switch: nopaused (paused() absent from the code) and noowner (owner() absent).
- Ruled out: a closed path: supply is not zero and permitok, delegateok pass, so the signed paths run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
