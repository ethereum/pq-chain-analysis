---
id: contract-69e9c870-signed-shortcut-lost
format: 2
title: Signed transfer entry checks the signature against the token owner
status: candidate
severity: INFORMATIONAL
justification: Owner key's signature passes the signed entry, another key's reverts; the owner's direct transferFrom
  returns.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  code: bytecode
  code_url: https://etherscan.io/address/0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52#code
  copies: 2
  family: 3e67d171d8a6d5e33df87b87ed23c6d3
  upgradeable: 'no'
  admin: '0xcb8f4e71125373a6f22e3104511331e921d880a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: sel
  selector: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  fn: signedTransfer(address,uint256,bytes,bytes)
  says: the code has an entry with this selector (0x38dbaf31)
  for:
  - evidence-1
  - what
- id: owner
  call: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0xbBF7a01141F3c1EB53380219B19e89094f487cDC'
  says: token 1 has this owner
  for:
  - evidence-1
  - what
- id: slot
  storage: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  slot: '0xa15bc60c955c405d20d9149c709e2460f1c2d9a497496a7f46004d1772c3054c'
  is: '0x000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc'
  says: the owner of token 1 sits in this slot
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: plain
  call: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  data: '0x38dbaf3100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417bb155e6156cc09e510631182a715992d08a57bce40da11febbcadaac344a7dc06a3daed9c224038f4b940f5a9901ffead222b4b49cb1a88085acc066b4b6d5a1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: a signature by a throwaway key is rejected while the owner is the real owner
  for:
  - what
- id: own
  call: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  data: '0x38dbaf3100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417bb155e6156cc09e510631182a715992d08a57bce40da11febbcadaac344a7dc06a3daed9c224038f4b940f5a9901ffead222b4b49cb1a88085acc066b4b6d5a1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52':
      stateDiff:
        '0xa15bc60c955c405d20d9149c709e2460f1c2d9a497496a7f46004d1772c3054c': '0x000000000000000000000000b47aeece96be19566b888bc2b6a4ee4dd2084fe6'
        '0xe28e0512f39fdd4b2bea4f3df46d9292a823167492ae96556b1ac8911a30cb74': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same call returns once the owner of token 1 is the throwaway key (its balance set to 1)
  for:
  - justification
  - what
- id: other
  call: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  data: '0x38dbaf3100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417ddd05dfbac14cf9ebb656efc85d055c23a08840b4646399af6d672aeb09f68f0225f8d4f103b0f185457fdf309113e52ac1f7db6c5818eb38079744dfbf0b801c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52':
      stateDiff:
        '0xa15bc60c955c405d20d9149c709e2460f1c2d9a497496a7f46004d1772c3054c': '0x000000000000000000000000b47aeece96be19566b888bc2b6a4ee4dd2084fe6'
        '0xe28e0512f39fdd4b2bea4f3df46d9292a823167492ae96556b1ac8911a30cb74': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: invalid signature
  says: with that owner, a signature by another key is rejected
  for:
  - justification
  - what
- id: direct
  call: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  data: '0x23b872dd000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xbBF7a01141F3c1EB53380219B19e89094f487cDC'
  is: 0x
  says: the owner's direct transferFrom call returns
  for:
  - justification
  - what
- id: stranger
  call: '0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52'
  data: '0x23b872dd000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'ERC721: caller is not token owner nor approved'
  says: another caller's direct call is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x69e9c870, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL, moved from PQ-17: the signed entry compares the recovered address with the
    token owner and the owner''s direct transferFrom does the same act (the card''s checks); the refuter agreed
    with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: sel, owner and slot read the entry and the token 1 owner; own/other (same override, only the signature differs) and plain show the owner comparison; direct and stranger show the direct call."
  claims: "2cfe5a28409f92525cd3ab0492ee3ca312ac90bd6032c03d86e8bdb61819ef8c"
related: []
---

## What happens

The entry with selector 0x38dbaf31 compares the recovered address with the owner of token 1: the owner key's signature passes, another key's reverts. The owner's direct transferFrom call returns; a stranger's reverts.

## Evidence

- [The code at this address](https://etherscan.io/address/0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52#code) has the entry with selector 0x38dbaf31 and the owner of token 1 in a storage slot.

## Reviewer notes

### Mechanism

Checks own, plain and other change one variable of the same call: the owner of token 1 or the signature. own returns; plain and other revert with invalid signature. Checks direct and stranger show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no1271 reads the final ERC-1271 selector absent from the code.

### Questions

- Whether every guard on the entry (pause, windows, other states) is open for every token is not read; the differential only shows it returns for token 1 with the owner set.
- The code is unverified: other signed entries beyond the one with selector 0x38dbaf31 are not judged.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
