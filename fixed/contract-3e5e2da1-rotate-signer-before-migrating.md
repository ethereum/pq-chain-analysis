---
id: contract-3e5e2da1-rotate-signer-before-migrating
format: 2
title: Fixed-hash signature check ends if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer takes real code; the owner, the same key, can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  code: bytecode
  code_url: https://etherscan.io/address/0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6575c60c20f7925429b04161f12f2dd01108f356'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the stored signer with the owner-only setter before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  storage: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  slot: '0x2'
  is: '0x0000000000000000000000006575c60c20f7925429b04161f12f2dd01108f356'
  says: slot 2, the signer the recovered address is compared with, is the key 0x6575
  for:
  - justification
  - what
- id: owner
  storage: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  slot: '0x0'
  is: '0x0000000000000000000000006575c60c20f7925429b04161f12f2dd01108f356'
  says: the owner is the same key
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x6575c60c20f7925429b04161f12f2dd01108f356'
  is: empty
  says: that key is a plain account today, with no code
  for:
  - what
- id: selector1271
  selector: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  fn: isValidSignature(bytes32,bytes)
  says: the contract has the ERC-1271 selector
  for:
  - what
- id: sigok
  call: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x5065d5f09f309e96c3cccba04d0e3e12452c3854441fdf12a05faf7696835d39'
  - '0x652542b596d3b71063bd053b71c85104937ce192c30c69054034368aa7d71d220c4205e6a930c75da1ada7a5517e4a3ecc18bdcafb6db9dbaf6d3d40723497ad1c'
  is: '0x1626ba7e'
  says: the stored signature for the fixed hash is accepted
  for:
  - evidence-1
  - justification
  - what
- id: sigother
  call: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x5065d5f09f309e96c3cccba04d0e3e12452c3854441fdf12a05faf7696835d39'
  - '0x652542b596d3b71063bd053b71c85104937ce192c30c69054034368aa7d71d220c4205e6a930c75da1ada7a5517e4a3ecc18bdcafb6db9dbaf6d3d40723497ad1c'
  is: '0xffffffff'
  override:
    '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000001111111111111111111111111111111111111111'
  says: with the signer slot set to another address the same call is refused
  for:
  - evidence-1
  - justification
  - what
- id: setter
  says: a function with selector 0x9cadca40 exists (writes slot 2, per the decompiled code)
  bytecode: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  has: 639cadca40
  for:
  - action
  - justification
- id: setterhit
  call: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  data: '0x9cadca400000000000000000000000001111111111111111111111111111111111111111'
  from: '0x6575c60c20f7925429b04161f12f2dd01108f356'
  is: 0x
  says: the owner can call it
  for:
  - action
  - justification
- id: setterno
  call: '0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da'
  data: '0x9cadca400000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller is refused
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e5e2da1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: What happens names only isValidSignature, while the traced swap function e1dbe7e3 also recovers
    the signer (twice); it does not make the card wrong (the card was edited after this answer)'
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract whose isValidSignature accepts one fixed hash when the signature recovers
    to the signer in storage (owner-replaceable): PQ-17 INFORMATIONAL, was LOW (candidate). Corrected after the
    reviewer''s first rejection (the title''s ''swap executor'' had no check). Refuter agreed (its minor point:
    a swap function also recovers the signer).'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: isValidSignature accepts only the signer in slot 2 (sigok/sigother), signer has no code today, owner-only setter 0x9cadca40 exists (setterhit/setterno); title is descriptive."
  claims: "852cfcf8acdfa4ba94600293588790d59dc357e5fd6cc2c207c5359d633dc48a"
related: []
---

## What happens

The contract answers ERC-1271 isValidSignature for one fixed hash when the signature recovers to the signer kept in storage. The signer is an ordinary key, also the owner. Once it takes real code, its signatures stop recovering; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x3e5e2da10e364b926d4ac6d03c4ef0c16e1e99da#code) is unverified; a simulated call returns the ERC-1271 magic value only for the stored signer.

## Reviewer notes

### Mechanism

Unverified bytecode (decompiled by tool, a lead). isValidSignature(bytes32,bytes) (0x1626ba7e) accepts the fixed hash 0x5065d5f0...5d39 when OpenZeppelin-style ECDSA recovery of the signature equals storage slot 2. Simulation: with slot 2 set to another address the same call returns 0xffffffff. The selector 0x9cadca40 writes slot 2 and is owner-only (call from owner passes, from others reverts). Owner = slot 0 = signer, an EOA (nonce 55, no code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Funds held or owner sweeps were not read, so the card says nothing about what the contract holds (it has rescueToken and rescueNative selectors).
- Ruled out: No replay of EIP-8151 exists in the dossier; evidence is the simulated call and the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
