---
id: contract-05ec67a7-7702-own-key-only
format: 2
title: Account logic accepts signed requests only from the account's own key
status: confirmed
severity: INFORMATIONAL
justification: 'Notice: signed requests run only when signed by the account''s own key.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  code: bytecode
  code_url: https://etherscan.io/address/0x05ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad#code
  copies: 2
  family: a40b5a8b1e7f5d31a8651cb1cb650d34
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Sign requests for an account on this logic only with that account's own key.
evidence_level: bytecode
checks:
- id: code
  code: '0x05ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  is: contract
  bytes: 4269
  says: the address holds 4,269 bytes of real code
  for:
  - evidence-1
- id: isvown
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0x1626ba7e'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010005ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  says: an account given the delegation to this code answers yes to a signature made by its own key
  for:
  - what
- id: isvother
  call: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0xffffffff'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0xef010005ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  says: the same hash and signature, at another account given the same delegation, are refused
  for:
  - what
- id: execown
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xbd9b0ffe00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041654c2baa82355dc2119c332b47eee8751e11ab261cb155ff974e115491a925aa33edc6922c43fb3f3461d672266fc11f6212e21d3137e8dbd82188943d7568e61b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010005ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  says: a signed request signed by the account's own key runs at an account given the delegation
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execbad
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xbd9b0ffe00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041446287a213fb514a75b1b7bd3338bdeb6298d55dfa11278907ac7453bfc95976661fcd4b561c8e6b8ec343e1b8fdb866904b6bb7302b24361949cf3d163b1f1b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010005ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  says: the same request signed by another key reverts
  for:
  - action
  - justification
  - what
- id: dirown
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010005ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  says: a direct call from the account itself runs
  for:
  - what
- id: dirother
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  reverts_with: '0x8e4a23d6'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010005ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad'
  says: the same direct call from another address reverts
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
- who: r-0x05ec67a7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Differential calls on delegated throwaway accounts: own-key signature runs and validates (isvown, execown); other key, other account, other caller are refused (execbad, isvother, dirother)."
  claims: "b6df51b02a5eceb88a977a66b8e525d93355eabb385b3c88b501ab653737fea5"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Bytecode of 4,269 bytes, run as the delegate of throwaway accounts. All 7 checks re-ran ok on the node at block 26,438,999."
  claims: "35cddc73e1b5b9251e695a695092c78e8ff53966ae1c4815e6391110f6ad63ba"
related: []
---

## What happens

Given an EIP-7702 delegation to this contract, an account runs a signed request only if its own key signed it. A direct call from another address is refused.

## Evidence

- [Bytecode](https://etherscan.io/address/0x05ec67a7fcbe50e41a0aacb54e5dc28e4b1431ad#code) of 4,269 bytes, run as the delegate of throwaway accounts.

## Reviewer notes

### Mechanism

execown and execbad differ only in the signing key; isvown and isvother differ only in the account; dirown and dirother differ only in the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Whether signers that hold code are asked through ERC-1271 is not shown by any check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
