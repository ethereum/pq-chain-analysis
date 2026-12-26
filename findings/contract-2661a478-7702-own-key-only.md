---
id: contract-2661a478-7702-own-key-only
format: 2
title: Account logic accepts a signed batch only from the account's own key
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2661a4786ea12b7edfd3f5c08ff617702360a993'
  code: bytecode
  code_url: https://etherscan.io/address/0x2661a4786ea12b7edfd3f5c08ff617702360a993#code
  copies: 11
  family: '0x87535f24735f4779b21d90feb93b05686114c177f2011acc47307131294e3803'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation before this account takes real code that runs this logic.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2661a4786ea12b7edfd3f5c08ff617702360a993'
  is: delegation
  target: '0x285002f5846615453053a5074ae7d743ea38201c'
  says: the account's code is an EIP-7702 delegation to unverified logic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sent
  nonce: '0x2661a4786ea12b7edfd3f5c08ff617702360a993'
  min: 3
  says: the account has sent transactions with its own key
  for:
  - notes
- id: signed-ok
  call: '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  is: 0x
  override:
    '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a':
      code: '0xef0100285002f5846615453053a5074ae7d743ea38201c'
    '0x00000000000000000000000000000000000000bb':
      code: '0xef0100285002f5846615453053a5074ae7d743ea38201c'
  says: given the delegation, a signed batch with this signature runs when the account is the address that signature
    recovers to
  for:
  - evidence-1
  - justification
  - what
- id: signed-other
  call: '0x00000000000000000000000000000000000000bb'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid signature
  override:
    '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a':
      code: '0xef0100285002f5846615453053a5074ae7d743ea38201c'
    '0x00000000000000000000000000000000000000bb':
      code: '0xef0100285002f5846615453053a5074ae7d743ea38201c'
  says: the same call, the same signature and the same delegation at another account reverts 'Invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: self-ok
  call: '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a'
  is: 0x
  override:
    '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a':
      code: '0xef0100285002f5846615453053a5074ae7d743ea38201c'
  says: given the delegation, the unsigned batch runs when the account calls itself
  for:
  - what
- id: self-other
  call: '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid authority
  override:
    '0x3a3a38de8b8b332b1aef5f1eaa6eb3945616d93a':
      code: '0xef0100285002f5846615453053a5074ae7d743ea38201c'
  says: the same unsigned call from another caller reverts 'Invalid authority'
  for:
  - what
- id: cmp-signer
  bytecode: '0x285002f5846615453053a5074ae7d743ea38201c'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146105c157
  says: a comparison of a value with the address the code runs at (ADDRESS EQ) sits on the signed path
  for:
  - evidence-1
- id: cmp-caller
  bytecode: '0x285002f5846615453053a5074ae7d743ea38201c'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461031957
  says: the caller is compared with the address the code runs at (ADDRESS CALLER EQ)
  for:
  - notes
- id: no1271
  selector: '0x285002f5846615453053a5074ae7d743ea38201c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x2661a478, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Works as an EIP-7702 delegation; breaks only if the account itself moves
    to real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-ok/signed-other differ only in the running account (Invalid signature elsewhere); self-ok/self-other only in caller (Invalid authority); cmp-signer/cmp-caller and no1271 back the rest"
  claims: "5457356ebc59da71fe2f768769c583cb9f3eaa6ab39191691bc9bffb356c7a22"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed with the delegation in place: signed batch runs only for the account own-key signature, unsigned batch only from itself, 1271 absent; no duplicate."
  claims: "f9656715511e1aaccfc9cf07ee9477c83a8afb902f2e2a89186275e9f8a3bc81"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 11, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "368405b9d0cce61d45705ee86b03ccc8d3a811ac2969ed763115df3b64d176a3"
related: []
---

## What happens

This account delegates to unverified logic that runs a signed batch only if the signature is the account's own, and an unsigned batch only from the account itself. Real code at the account would stop its own signatures counting and stop it sending.

## Evidence

- The account [delegates](https://etherscan.io/address/0x2661a4786ea12b7edfd3f5c08ff617702360a993) to [this logic](https://etherscan.io/address/0x285002f5846615453053a5074ae7d743ea38201c#code), which compares the signer with the address it runs at.

## Reviewer notes

### Mechanism

signed-ok and signed-other differ only in the account running the delegated logic; cmp-signer and cmp-caller show the two comparisons with the running address; self-ok and self-other differ only in the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 accounts delegate to this code.
- Ruled out: a second key or ERC-1271 path: no1271 shows no isValidSignature selector; the compare checks show only the running address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 12 -> 11, every account on the delegate at block 26,438,999 (#3670).
