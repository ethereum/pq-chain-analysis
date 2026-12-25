---
id: contract-c367348b-7702-own-key-only
format: 2
title: Account logic accepts a signature only from the account's own key
status: confirmed
severity: INFORMATIONAL
justification: An account given this logic accepts only its own key's signature; a notice, nothing breaks by itself.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc367348b7028070cc2926da650b7d9d50004335e'
  code: bytecode
  code_url: https://etherscan.io/address/0xc367348b7028070cc2926da650b7d9d50004335e#code
  copies: 2
  family: '0xd109529c5c4fcdd2a500eb4f355b98b066413a5b3bc8d083304e828bc02175a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc367348b7028070cc2926da650b7d9d50004335e'
  is: delegation
  bytes: 23
  target: '0x8b149fc430bcfc221c1e26ce98c105042c00f512'
  says: this address holds a delegation to the logic
  for:
  - what
- id: sel
  selector: '0x8b149fc430bcfc221c1e26ce98c105042c00f512'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate's code carries this function's selector
  for:
  - evidence-1
- id: own1
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d'
  is: '0x1626ba7e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01008b149fc430bcfc221c1e26ce98c105042c00f512'
  says: a throwaway account given the delegation accepts its own key's signature
  for:
  - justification
  - what
- id: other1
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x4914b8597861af031d71076096d005030c92d651b3295add8a2e94cb70c8b69418072cb5e3c695d1a0f58ac4d760c76dc45746e04e284f5544d0a72b72871d79'
  is: '0xffffffff'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01008b149fc430bcfc221c1e26ce98c105042c00f512'
  says: the same account refuses the other key's signature
  for:
  - justification
  - what
- id: own2
  call: '0x1563915e194d8cfba1943570603f7606a3115508'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x4914b8597861af031d71076096d005030c92d651b3295add8a2e94cb70c8b69418072cb5e3c695d1a0f58ac4d760c76dc45746e04e284f5544d0a72b72871d79'
  is: '0x1626ba7e'
  override:
    '0x1563915e194d8cfba1943570603f7606a3115508':
      code: '0xef01008b149fc430bcfc221c1e26ce98c105042c00f512'
  says: a second account given the delegation accepts its own key's signature
  for:
  - justification
  - what
- id: other2
  call: '0x1563915e194d8cfba1943570603f7606a3115508'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d'
  is: '0xffffffff'
  override:
    '0x1563915e194d8cfba1943570603f7606a3115508':
      code: '0xef01008b149fc430bcfc221c1e26ce98c105042c00f512'
  says: the second account refuses the first key's signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc367348b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: an EIP-7702 delegation to unverified code that accepts only its own key''s
    signature (differentials on a throwaway account given the delegation; nothing about this account''s use); a
    candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg/sel/own1/own2/other1/other2 settle it: delegate carries 0x1626ba7e; each throwaway account returns the magic value for its own key and 0xffffffff for the other's, same hash"
  claims: "6b1128f47d87992503e4fff4c7980b630f8d23d374d533056d278511db0f2a07"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: two accounts given the delegation each accept only their own key's signature and refuse the other's, proving the logic compares recovery with its own address."
  claims: "61a2c48b027e00876eb531c241c0a1c7dd61503b4215cc1d8f5008204a843fdc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "4b2201b489977067ed46e0b399447f5290c857d5a744905d0988a2663bd8b9b0"
related: []
---

## What happens

This address holds an EIP-7702 delegation to unverified account logic. An account given that logic answers the ERC-1271 magic value for a signature by its own key, and refuses another key's signature.

## Evidence

- [Delegate code](https://etherscan.io/address/0x8b149fc430bcfc221c1e26ce98c105042c00f512#code) answers isValidSignature; the code is unverified.

## Reviewer notes

### Mechanism

Checks own1 and own2 show the logic returns the magic value when the signature is by the account's own key; other1 and other2 show it returns the refusal value for the other key's signature, with the same hash and code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: Source: none verified, so the card stays a candidate at bytecode level.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
