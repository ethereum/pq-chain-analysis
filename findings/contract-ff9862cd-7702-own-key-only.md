---
id: contract-ff9862cd-7702-own-key-only
format: 2
title: On a fresh delegated account, the signature call passes its own key
status: candidate
severity: INFORMATIONAL
justification: On a fresh account given the delegation, its own key's signature passes and another key's signature
  fails.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  code: bytecode
  code_url: https://etherscan.io/address/0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183#code
  copies: 2
  family: 79e2906b4224652fdf38ff5c2d2c36b1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Check which key the delegated account relies on before moving it to a post-quantum scheme.
evidence_level: bytecode
checks:
- id: code
  code: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  is: contract
  bytes: 10569
  says: the address holds 10,569 bytes of contract code
  for:
  - evidence-1
  - what
- id: a-own
  call: '0xcc22834c534f0a42a342ed53495cc8157646d7e9'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410b92cce14936360bbc04a5693f75efe638bf9fdc618a965f77b78463f81658e91883aac614ca49201119fc5fe3a61548d385e7733d48abd1838a6c881891afee1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: on a throwaway account given the delegation to this address, the call with the account's own key's signature
    returns 0x1626ba7e
  override:
    '0xcc22834c534f0a42a342ed53495cc8157646d7e9':
      code: '0xef0100ff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  for:
  - action
  - justification
  - what
- id: a-other
  call: '0xcc22834c534f0a42a342ed53495cc8157646d7e9'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041dd4e255b2d09ff5fce3a3728bef35aca30b9f2504b55c426db6a348e9e1fd756724fa1f577682bc7016c5d9a8f623738626641864d7da6f840f061b2c0ff468a1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same call with another key's signature returns 0xffffffff
  override:
    '0xcc22834c534f0a42a342ed53495cc8157646d7e9':
      code: '0xef0100ff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  for:
  - action
  - justification
  - what
- id: b-own
  call: '0xa71a206b99d5cf1054225f44f1dbe55801015330'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041dd4e255b2d09ff5fce3a3728bef35aca30b9f2504b55c426db6a348e9e1fd756724fa1f577682bc7016c5d9a8f623738626641864d7da6f840f061b2c0ff468a1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: on a second delegated account, the call with that account's own key's signature returns 0x1626ba7e
  override:
    '0xa71a206b99d5cf1054225f44f1dbe55801015330':
      code: '0xef0100ff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  for:
  - action
  - justification
  - what
- id: b-other
  call: '0xa71a206b99d5cf1054225f44f1dbe55801015330'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410b92cce14936360bbc04a5693f75efe638bf9fdc618a965f77b78463f81658e91883aac614ca49201119fc5fe3a61548d385e7733d48abd1838a6c881891afee1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: on the second account, the first account's key's signature returns 0xffffffff
  override:
    '0xa71a206b99d5cf1054225f44f1dbe55801015330':
      code: '0xef0100ff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  for:
  - action
  - justification
  - what
- id: bare
  call: '0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410b92cce14936360bbc04a5693f75efe638bf9fdc618a965f77b78463f81658e91883aac614ca49201119fc5fe3a61548d385e7733d48abd1838a6c881891afee1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: at this address itself, with no delegation, the first key's signature returns 0xffffffff
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xff9862cd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: On a fresh account given the delegation, its own key''s signature passes
    and another key''s signature fails. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim is backed: a-own/b-own return the magic value and a-other/b-other/bare return 0xffffffff, with keys swapped between two accounts, so the result follows the delegating account."
  claims: "c0f60f7fcb80a152f2a705627de021fd227133e3438237350eba3b688aab6bd2"
related: []
---

## What happens

On an account running this code by EIP-7702 delegation, a call with selector 0x1626ba7e returns 0x1626ba7e for a signature by that account's own key. On a fresh delegated account the same call returns 0xffffffff for another key's signature; a second such account swaps the keys.

## Evidence

- [Bytecode at the address](https://etherscan.io/address/0xff9862cd28ab544e5ceb39c5db6b2f39dc5bd183#code), 10,569 bytes.

## Reviewer notes

### Mechanism

a-own and a-other differ in the signature alone; b-own and b-other repeat them on a second account with the keys swapped, so the result follows the account running the code. bare shows the address itself returns 0xffffffff for the first key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### Questions

- Selectors 0x1fe436f5, 0x23663007, 0x264c12c9, 0x550507b0 and 0xcce58e15 are in the code; the recovery and comparison on their paths were not read, nor whether any path asks a stored key or ERC-1271.
- No call was run from an account with real code of its own; the code is unverified, so this is a bytecode-level reading of one selector.
- Accounts with stored state were not tested, and the code has about 29 selectors and 23 SLOAD instructions; whether other signer paths accept a different key was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
