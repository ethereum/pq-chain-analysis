---
id: contract-c92281bf-7702-own-key-only
format: 2
title: Account logic that accepts its own key's signature may stop at real code
status: candidate
severity: INFORMATIONAL
justification: Accepts its own account's key; EIP-8151 makes ecrecover return nothing for an account with real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  code: bytecode
  code_url: https://etherscan.io/address/0xc92281bf741eeaabf8e521f875a7025aec40e58c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  is: '0'
  says: the address's ETH balance reads 0
  for:
  - notes
- id: own
  call: '0xd5932e9b0ae3918017c8bd678866028373f0cf5d'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004141072b6e4186ccdf471a7d5ef3d3138940bf36c4c892f2f969bf04c642677ada64e49ec0d6be922dc5f5a37b16548153d3a1bb6c7358574dd8939d2fd6f22d6e1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd5932e9b0ae3918017c8bd678866028373f0cf5d':
      code: '0xef0100c92281bf741eeaabf8e521f875a7025aec40e58c'
  says: an account given the delegation to this code accepts a call signed by its own key
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xd5932e9b0ae3918017c8bd678866028373f0cf5d'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041713d6ef8d02b92c0a2e42ae4425206f090ff217d1ece3762a883c250e1ebaec92bf5b6d18f65c6b7c8466fd4a7a964c4aefd5478fa1da6cf603458747c627f5b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd5932e9b0ae3918017c8bd678866028373f0cf5d':
      code: '0xef0100c92281bf741eeaabf8e521f875a7025aec40e58c'
  says: 'the same call signed by another key reverts with EIP7702: invalid signature'
  reverts_with: 'EIP7702: invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xd5932e9b0ae3918017c8bd678866028373f0cf5d'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041713d6ef8d02b92c0a2e42ae4425206f090ff217d1ece3762a883c250e1ebaec92bf5b6d18f65c6b7c8466fd4a7a964c4aefd5478fa1da6cf603458747c627f5b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd5932e9b0ae3918017c8bd678866028373f0cf5d':
      code: '0xef0100c92281bf741eeaabf8e521f875a7025aec40e58c'
    '0x44304c05342224996e0e0d7a14722d569cb891d5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the call signed by the other key still reverts when that key's address holds code that answers the ERC-1271
    magic value
  reverts_with: 'EIP7702: invalid signature'
  for:
  - what
- id: own2
  call: '0x44304c05342224996e0e0d7a14722d569cb891d5'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004196fc14b4326c42cf7addd790a247c60d70302a63d9e5a10c2be5e9ea17e31d6321e096f5952106fb8d974e5e4c862270d95f95dc0a49df9bf684ae1f00b848f11b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x44304c05342224996e0e0d7a14722d569cb891d5':
      code: '0xef0100c92281bf741eeaabf8e521f875a7025aec40e58c'
  says: a second throwaway account given the delegation accepts a call signed by its own key, so no key is fixed
    in the code
  is: 0x
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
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
- who: r-0xc92281bf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Accepts its own account''s key; EIP-8151 makes ecrecover return nothing
    for an account with real code. (candidate); the refuter was agree, with no objections. The wording the refuter
    or reviewer remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new
    refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: own and own2 accept the own-key call under the delegation, other and stub revert with EIP7702: invalid signature, and the EIP-8151 sentence rests on the pinned ref."
  claims: "7a3eb24663401f5a0ba1dbb7ab4e06cf1b63e1e97478d6fe0be1c25f4e378949"
related: []
---

## What happens

An account given an EIP-7702 delegation to this code accepts a call signed by its own key and reverts for one signed by another key. Under EIP-8151, ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Evidence

- [Code](https://etherscan.io/address/0xc92281bf741eeaabf8e521f875a7025aec40e58c#code) of the logic; throwaway accounts given the delegation accept their own key's call.

## Reviewer notes

### Mechanism

own, other and stub differ only in the signing key (and, for stub, code at that key's address); own2 repeats own at a second account.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
