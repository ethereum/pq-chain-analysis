---
id: contract-4f8770f3-7702-own-key-only
format: 2
title: Account given this delegation accepts its own key and refuses another
status: candidate
severity: INFORMATIONAL
justification: With the delegation given, its own key's signature is accepted and the one other key tried is refused.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f8770f3e9b6a80b26dc313e08e3241020427aee'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f8770f3e9b6a80b26dc313e08e3241020427aee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep accounts that run this code on their EIP-7702 delegation instead of giving them real code.
evidence_level: bytecode
checks:
- id: ok
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x5fe6506b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419894688bdbdbee2a0e449ce454b23126b8f59e4a1b55f83d315c7ecf129057d1172416d91c85268aac313408dec93a9870eb59cf4e8e9002ea7bd67c82d87c2f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01004f8770f3e9b6a80b26dc313e08e3241020427aee'
  says: an account given the delegation to this code runs a signed call, returning an empty result, when the signature
    was made by its own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x5fe6506b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ae7d37044d0394a6744fe8eaebd6d636cfbbca823b91a51fea7ed55195af96724bafa1f7a52600d42de15f638acee35157dcc02a159b17300d582a3f141b272e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: invalid signature
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01004f8770f3e9b6a80b26dc313e08e3241020427aee'
  says: the same call with a signature made by another key reverts with invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x5fe6506b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ae7d37044d0394a6744fe8eaebd6d636cfbbca823b91a51fea7ed55195af96724bafa1f7a52600d42de15f638acee35157dcc02a159b17300d582a3f141b272e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: invalid signature
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01004f8770f3e9b6a80b26dc313e08e3241020427aee'
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same refused call stays refused when the other key's address holds code that answers the ERC-1271 magic
    value
  for:
  - justification
  - what
- id: v-ok
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01004f8770f3e9b6a80b26dc313e08e3241020427aee'
  says: an account given the delegation to this code answers the ERC-1271 magic value for a signature made by its
    own key
  for:
  - action
  - evidence-1
  - what
- id: v-bad
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01004f8770f3e9b6a80b26dc313e08e3241020427aee'
  says: the same call with a signature made by another key does not answer the magic value
  for:
  - evidence-1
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
- who: r-0x4f8770f3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: With the delegation given, its own key''s signature is accepted and the
    one other key tried is refused. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok/v-ok (own key: call runs, ERC-1271 magic returned) and bad/v-bad/stub (other key reverts 'invalid signature', even with ERC-1271 code at its address) back every sentence."
  claims: "a1aa66de27994598261f6d84b7ac762be22408330268e98d9317fda9f8589cf1"
related: []
---

## What happens

An account given the delegation to this code runs a call, and answers the ERC-1271 magic value, for a signature made by its own key, and refuses the one other key tried. Giving that other key's address code that answers ERC-1271 does not change the refusal.

## Evidence

- [Code page](https://etherscan.io/address/0x4f8770f3e9b6a80b26dc313e08e3241020427aee#code): the same calls pass for the account's own key and are refused for the other key tried.

## Reviewer notes

### Mechanism

ok, bad, v-ok and v-bad give a throwaway account the delegation to this code and repeat each call with two keys: its own key passes and the other key tried is refused. stub repeats bad with ERC-1271-answering code at the other key's address: still refused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the other key tried: stub changes only that key's code and the call stays refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
