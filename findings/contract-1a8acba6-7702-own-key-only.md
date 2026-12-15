---
id: contract-1a8acba6-7702-own-key-only
format: 2
title: Account logic that accepts its own key's signature may stop at real code
status: candidate
severity: INFORMATIONAL
justification: Breaks if an account running it takes it as real code; its holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58#code
  copies: 4
  family: d5457898ee063131062cb410a665151f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before taking real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x1a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58'
  is: '0'
  says: the address's ETH balance reads 0
  for:
  - notes
- id: own
  call: '0x2d2fbc85f2edd04602d89a64fee0208c9440d7ef'
  data: '0x3bc2936600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c47af3defd7d8078cd43e56b292c143f9dd8cfaab2b4a9e282b1d1ef0546ebf430bd759a7e5f62dac85d860d90f95c0817ed8c8691b39a5acccefb4424814b861b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2d2fbc85f2edd04602d89a64fee0208c9440d7ef':
      code: '0xef01001a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58'
  is: 0x
  says: an account given the delegation to this code accepts a call signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x2d2fbc85f2edd04602d89a64fee0208c9440d7ef'
  data: '0x3bc29366000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f3ee0a2cf3c416da344d19cdf253def93e1f12a96ccf4a8079e96010d2b0c542ff4df3863b08e71635a82327910f164bcbea478be97b5849f815711885aa2dd1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2d2fbc85f2edd04602d89a64fee0208c9440d7ef':
      code: '0xef01001a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58'
  reverts_with: bad signer
  says: the same call signed by another key reverts with bad signer
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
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
- who: r-0x1a8acba6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Breaks if an account running it takes it as real code; its holder can keep
    the delegation. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own (returns 0x) and other (reverts 'bad signer') on a throwaway account given the 0xef0100||delegate code differ only in the signature; eip ref backs the real-code sentence"
  claims: "693953f6775d5f5b7644c584732403c30692b1e4d4f71147803a98d706c2e930"
related: []
---

## What happens

An account given an EIP-7702 delegation to this code accepts a call signed by its own key and reverts for one signed by another key. Real code at that account would make its own signature stop recovering; a delegation keeps working.

## Evidence

- [Code](https://etherscan.io/address/0x1a8acba6efd5bc2bbacaf039b2a8cf62f0b29f58#code) of the logic; a throwaway account given the delegation accepts its own key's call.

## Reviewer notes

### Mechanism

own and other differ only in the signing key.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
