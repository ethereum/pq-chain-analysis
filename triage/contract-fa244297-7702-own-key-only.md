---
id: contract-fa244297-7702-own-key-only
format: 2
title: Account's funds lock if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0xfa24429701409995aaf9e75138bac9a768c01bc0'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xfa24429701409995aaf9e75138bac9a768c01bc0#code
  proxy_of: null
  copies: 8
  family: '0x7fe2bd62055a1bc01c12da30f217942a96fd1e3170d7712fe7770840b13ef307'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-e32c9621-7702-own-key-only
checks:
- id: logiccode
  code: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  is: contract
  says: the address holds contract code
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
  - evidence-1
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
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: deleg
  code: '0xfa24429701409995aaf9e75138bac9a768c01bc0'
  is: delegation
  target: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  says: the account's code is an EIP-7702 delegation to the logic at 0xc922…e58c
  for:
  - what
  - justification
  - action
  - name
- id: nonce
  nonce: '0xfa24429701409995aaf9e75138bac9a768c01bc0'
  is: 24
  says: the account has a nonce of 24
  for:
  - notes
---
## What happens

This account delegates to unverified account logic at 0xc92281bf through EIP-7702, which keeps working. Its signed execution accepts only the account's own key, with no ERC-1271 fallback. As real code the account's own key recovers nothing, and it cannot send transactions, so its funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0xc92281bf741eeaabf8e521f875a7025aec40e58c#code) accepts a call signed by the account's own key and refuses another key's signature, even one answered by ERC-1271.

## Reviewer notes

### Mechanism

The same code family as 0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447 (the same code), whose reviewed card (contract-e32c9621-7702-own-key-only) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,650,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check usdc and what rests on it (evidence-2), because it gives FAIL: 0.
- Left out with those parts: check bal.

### History

- 2026-12-18: Written by script from the reviewed card of the same code (contract-e32c9621-7702-own-key-only), by tools/copies.py; no reader has read this address.
