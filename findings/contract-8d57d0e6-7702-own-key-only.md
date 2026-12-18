---
id: contract-8d57d0e6-7702-own-key-only
format: 2
title: Account logic that accepts a signature by the account's own key
status: confirmed
severity: INFORMATIONAL
justification: An account given the delegation accepts its own key's signature and refuses one other key's; a notice
  for holders.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes this logic as
  real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x8d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  is: contract
  bytes: 6942
  says: the address holds 6,942 bytes of runtime code that no explorer shows as verified source
  for:
  - evidence-1
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  is: '0'
  says: the address's ETH balance reads 0
  for:
  - notes
- id: sel
  selector: '0x8d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  says: the code has the ERC-1271 check selector
  for:
  - what
- id: a1own
  call: '0x8c029e6c2d804ac2710e11b19039a746892a93bf'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418ad330aea5f8fc55ae1c934616a20d33653f0b5fd6424886deb7216a0414fa5c6961e2adfa8172259c1d4ab37d480c3ecd6508583f689d203759eaa2e995fb3c1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x8c029e6c2d804ac2710e11b19039a746892a93bf':
      code: '0xef01008d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  says: an account given the delegation to this code, asked about a hash and a signature by its own key, answers
    0x1626ba7e
  for:
  - action
  - evidence-1
  - justification
  - what
- id: a1other
  call: '0x8c029e6c2d804ac2710e11b19039a746892a93bf'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418ae46aafb4fd474e4bcfac26a1446b82f70d5832cf8cf4d658a2ff8f575132fb25e7caa02819bdec4c1126d3ad331865479bef1e22b85a66665de6661e92b2741b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x8c029e6c2d804ac2710e11b19039a746892a93bf':
      code: '0xef01008d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  says: 'the same account and hash with a signature by one other key: the answer is 0xffffffff'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: a2own
  call: '0x6a827f6668c1dc319bb9c01cd6e1e238049c2457'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418ae46aafb4fd474e4bcfac26a1446b82f70d5832cf8cf4d658a2ff8f575132fb25e7caa02819bdec4c1126d3ad331865479bef1e22b85a66665de6661e92b2741b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x6a827f6668c1dc319bb9c01cd6e1e238049c2457':
      code: '0xef01008d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  says: a second account given the delegation accepts the signature by its own key, the one the first refused
  for:
  - action
  - what
- id: a2other
  call: '0x6a827f6668c1dc319bb9c01cd6e1e238049c2457'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418ad330aea5f8fc55ae1c934616a20d33653f0b5fd6424886deb7216a0414fa5c6961e2adfa8172259c1d4ab37d480c3ecd6508583f689d203759eaa2e995fb3c1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x6a827f6668c1dc319bb9c01cd6e1e238049c2457':
      code: '0xef01008d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d'
  says: the second account refuses the signature by the first account's key
  for:
  - action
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
- who: r-0x8d57d0e6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: An account given the delegation accepts its own key''s signature and refuses
    one other key''s; a notice for holders. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a1own/a1other and the swapped a2own/a2other (same hash, one variable: signer) show each delegated account accepts only its own key's signature of the two tried, as the card states."
  claims: "91978efdfd070077a498bbab98f7601ba94d431e3a80e3a533097ccf8d851504"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The code is unverified; the delegated account answers 0x1626ba7e to its own key's signature and 0xffffffff to another key's. All 7 checks re-ran ok on the node at block 26,438,999."
  claims: "bfe2549c553ce145883d7d72b09af42048eece26177c3b1f8ca308a7560849b5"
related: []
---

## What happens

An account given the delegation to this code accepts a signature by its own key and answers 0xffffffff for one other key.

## Evidence

- [The code](https://etherscan.io/address/0x8d57d0e6f0f1faa26e1772ac74f84e1f6ec8056d#code) is unverified; the delegated account answers 0x1626ba7e to its own key's signature and 0xffffffff to another key's.

## Reviewer notes

### Mechanism

Checks a1own and a1other differ only in the signing key; a2own and a2other repeat them on a second account, with the keys swapped. Each account is given the delegation by a code override of 0xef0100 followed by this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a1other and a2other: a signature by one other key is refused, so no key besides the account's own was seen accepted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
