---
id: contract-3b0558af-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: A stored signer with ERC-1271 code is still refused; the owner can replace the stored signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b0558af0d44d3d32830aec5acf5812c4d18458a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x038c66bda2e892559295599c32d2c5831a448385'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the stored signer with the owner's setPriceSigner call before the signer account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: priceSigner()(address)
  is: '0x038c66bda2e892559295599c32d2c5831a448385'
  says: the stored price signer is the owner's account
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: owner()(address)
  is: '0x038c66bda2e892559295599c32d2c5831a448385'
  says: the owner is the same account as the stored signer
  for:
  - evidence-2
- id: ownercode
  code: '0x038c66bda2e892559295599c32d2c5831a448385'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x038c66bda2e892559295599c32d2c5831a448385'
  min: 379
  says: the signer and owner account has sent 379 transactions or more
  for:
  - evidence-2
- id: factory
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: factory()(address)
  is: '0x0a9c856551d3f6845cad7520cf3e448574c5c542'
  says: the stored factory address
  for:
  - what
- id: no1271
  selector: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: setter-guard
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: setPriceSigner(address)()
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setPriceSigner from a caller that is not the owner reverts
  for:
  - action
  - evidence-3
- id: setter-owner
  call: '0x4444444444444444444444444444444444444444'
  data: '0x00000000'
  override:
    '0x4444444444444444444444444444444444444444':
      code: '0x6363323ddd60e01b5f527355555555555555555555555555555555555555556004525f5f60245f5f733b0558af0d44d3d32830aec5acf5812c4d18458a5af15063006f4daa60e01b5f5260205f60045f733b0558af0d44d3d32830aec5acf5812c4d18458a5afa5060205ff3'
    '0x3b0558af0d44d3d32830aec5acf5812c4d18458a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000004444444444444444444444444444444444444444'
  is: '0x0000000000000000000000005555555555555555555555555555555555555555'
  says: with the owner slot set to a test contract that calls setPriceSigner then priceSigner, the stored signer
    becomes the new address
  for:
  - action
  - evidence-3
  - justification
- id: setter-other
  call: '0x4444444444444444444444444444444444444444'
  data: '0x00000000'
  override:
    '0x4444444444444444444444444444444444444444':
      code: '0x6363323ddd60e01b5f527355555555555555555555555555555555555555556004525f5f60245f5f733b0558af0d44d3d32830aec5acf5812c4d18458a5af15063006f4daa60e01b5f5260205f60045f733b0558af0d44d3d32830aec5acf5812c4d18458a5afa5060205ff3'
  is: '0x000000000000000000000000038c66bda2e892559295599c32d2c5831a448385'
  says: 'the same test contract, not the owner: the stored signer stays the owner''s account'
  for:
  - action
  - evidence-3
- id: slot5
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: priceSigner()(address)
  is: '0x374889160Eae952B1ccA47E20f2708470fc20B1c'
  override:
    '0x3b0558af0d44d3d32830aec5acf5812c4d18458a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000374889160eae952b1cca47e20f2708470fc20b1c'
  says: 'with slot 5 set to a test key, priceSigner returns that key: slot 5 holds the stored signer'
  for:
  - evidence-1
- id: nopause
  selector: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  fn: paused()
  absent: true
  says: the code has no paused() selector
  for:
  - notes
- id: nonfactory
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  data: '0x7f2c0812000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000271000000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041dd1afaac401f3600bc7588e5f9e0682cba0c52345b6b4e1da60cc5aec35b598e12c765de614092da06a7c3f725c9e6b2a82be2ce9ac2c88d5795b6c86d05c0c21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x3b0558af0d44d3d32830aec5acf5812c4d18458a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000374889160eae952b1cca47e20f2708470fc20b1c'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  says: the same signed call from another address is refused
  reverts_with: '0x0c6d42ae'
  for:
  - what
- id: sigok
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  data: '0x7f2c0812000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000271000000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041dd1afaac401f3600bc7588e5f9e0682cba0c52345b6b4e1da60cc5aec35b598e12c765de614092da06a7c3f725c9e6b2a82be2ce9ac2c88d5795b6c86d05c0c21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0a9c856551d3f6845cad7520cf3e448574c5c542'
  override:
    '0x3b0558af0d44d3d32830aec5acf5812c4d18458a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000374889160eae952b1cca47e20f2708470fc20b1c'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  says: 'signer set to the signing key: passes the signature step, later reverts with text M0'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024d30000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-1
  - what
- id: signo
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  data: '0x7f2c0812000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000271000000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041dd1afaac401f3600bc7588e5f9e0682cba0c52345b6b4e1da60cc5aec35b598e12c765de614092da06a7c3f725c9e6b2a82be2ce9ac2c88d5795b6c86d05c0c21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0a9c856551d3f6845cad7520cf3e448574c5c542'
  override:
    '0x3b0558af0d44d3d32830aec5acf5812c4d18458a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  says: 'same call, signer set to another address with no code: refused with 0xb5cbb5a2'
  reverts_with: '0xb5cbb5a2'
  for:
  - evidence-1
  - what
- id: sigstub
  call: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  data: '0x7f2c0812000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000271000000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041dd1afaac401f3600bc7588e5f9e0682cba0c52345b6b4e1da60cc5aec35b598e12c765de614092da06a7c3f725c9e6b2a82be2ce9ac2c88d5795b6c86d05c0c21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0a9c856551d3f6845cad7520cf3e448574c5c542'
  override:
    '0x3b0558af0d44d3d32830aec5acf5812c4d18458a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'same call, that address given ERC-1271 code answering the magic value: refused'
  reverts_with: '0xb5cbb5a2'
  for:
  - justification
  - what
- id: owner-slot
  storage: '0x3b0558af0d44d3d32830aec5acf5812c4d18458a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000038c66bda2e892559295599c32d2c5831a448385'
  says: slot 0 holds the owner account
  for:
  - action
  - evidence-3
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3b0558af, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored signer with ERC-1271 code is still refused; the owner can replace
    the stored signer. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: priceSigner/owner/ownercode/ownernonce read the signer as a codeless owner with 379+ txs; sigok/signo/sigstub/nonfactory show the factory-only call passes the signature step only with slot 5 set to the signing key and is refused for another address even with ERC-1271 stub code; setter-owner/setter-other/setter-guard/owner-slot back the owner replacing the signer. Live/closed state of the factory entry is stated as an open question of a candidate (rule 6)."
  claims: "451e6e2a216e5776a9ef92783a6115aa8db323af61955a2cc71c65edaf4e55bd"
related: []
---

## What happens

The stored factory's signed call needs a price signature from the stored signer, an account with no code. A stored signer given ERC-1271 code is still refused. The same call reverts when the stored signer is another address.

## Evidence

- [Bytecode page](https://etherscan.io/address/0x3b0558af0d44d3d32830aec5acf5812c4d18458a#code): with slot 5 set to the signing key the factory's call passes the signature step; another signer is refused.
- [The signer account](https://etherscan.io/address/0x038c66bda2e892559295599c32d2c5831a448385) has no code, has sent transactions, and is also the owner.
- [Bytecode page](https://etherscan.io/address/0x3b0558af0d44d3d32830aec5acf5812c4d18458a#code): the owner can replace the stored signer; a caller that is not the owner is refused.

## Reviewer notes

### Mechanism

slot5: slot 5 holds the stored signer. sigok, signo, sigstub: the same factory call with slot 5 set to the signing key passes the signature step and reverts later with text M0; set to another address, with or without ERC-1271 code, it reverts with 0xb5cbb5a2. nonfactory: a caller other than the factory reverts with 0x0c6d42ae. nopause: no paused() selector in the code. setter-owner, setter-other, setter-guard: the owner slot set to a test contract changes the signer; a stranger's call reverts. owner-slot: slot 0 holds the owner account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a stored signer with code: sigstub and no1271 show none.

### Questions

- Whether the factory's own entry that makes this call can be used now is not read here (the factory is a separate contract).
- Other signed entries of this contract, and any guard on the signed call beyond the reads above, are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
