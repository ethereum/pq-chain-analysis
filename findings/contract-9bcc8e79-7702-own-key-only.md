---
id: contract-9bcc8e79-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: Given this delegation, the account's answer follows whether the signature was made by its own key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x9bcc8e79e5d3ce1572187a1d393a6adcf81b94ac#code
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
- id: own1
  call: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xc71697d9ba0ea8c8c1966fdda2ac05003e481ba257a215edef1fd41c57c492227c72f3eddb12608ebae361168bf02790e90513b9e67c805b8e42bc259407ae491b'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0xef01009bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  is: '0x1626ba7e'
  says: account 1, given only this delegation, answers the ERC-1271 magic value to a signature made by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other1
  call: '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xcfa4e411a976011c7d2034861eb31599d44f85190bcc3ba7f8c571acd13207016eeeb7b0cdf504e576a5b605935e3274be5b09628d6338284bdac09b473735571b'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0xef01009bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  is: '0xffffffff'
  says: account 1, same delegation, refuses a signature made by another key
  for:
  - evidence-1
  - justification
  - what
- id: own2
  call: '0x009cfebab1cc20d08e23eb7ea89dcefab3349e45'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xcfa4e411a976011c7d2034861eb31599d44f85190bcc3ba7f8c571acd13207016eeeb7b0cdf504e576a5b605935e3274be5b09628d6338284bdac09b473735571b'
  override:
    '0x009cfebab1cc20d08e23eb7ea89dcefab3349e45':
      code: '0xef01009bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  is: '0x1626ba7e'
  says: account 2, same delegation, answers the magic value to a signature made by its own key
  for:
  - evidence-1
  - what
- id: other2
  call: '0x009cfebab1cc20d08e23eb7ea89dcefab3349e45'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xc71697d9ba0ea8c8c1966fdda2ac05003e481ba257a215edef1fd41c57c492227c72f3eddb12608ebae361168bf02790e90513b9e67c805b8e42bc259407ae491b'
  override:
    '0x009cfebab1cc20d08e23eb7ea89dcefab3349e45':
      code: '0xef01009bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  is: '0xffffffff'
  says: account 2, same delegation, refuses account 1's key signature
  for:
  - evidence-1
  - what
- id: unver
  code: '0x9bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  is: contract
  says: the address holds runtime code, which has no verified source
  for:
  - evidence-1
- id: ownv28
  call: '0x89fd7c610ac4aa2e17c3b15a2c386a4b215f96d9'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x91802f1ce67827fb8497348c806d6fe1ebfed422116d6e2f24fd6e5c942891cc58b2beb18e0b803914fecac3af5a24aa6649d9f861c1b8e40eb6db97bc1d5af01c'
  override:
    '0x89fd7c610ac4aa2e17c3b15a2c386a4b215f96d9':
      code: '0xef01009bcc8e79e5d3ce1572187a1d393a6adcf81b94ac'
  is: '0xffffffff'
  says: account 3, given only this delegation, refuses a signature made by its own key whose v is 28
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x9bcc8e79, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own1/other1/own2/other2 show the ERC-1271 magic value follows the account's own key (v 27) on two accounts with swapped keys; ownv28 and unver back the notes."
  claims: "b053fd8c450f262227c7c6e08aede112182e5ee52ac4d1ae4582686f94605e42"
related: []
---

## What happens

Given this delegation alone, an account answers the ERC-1271 magic value to a signature of its own key with v 27 and refuses another key's. The same signatures give the opposite result on a second account, so the compare is against the account itself.

## Evidence

- [Code page](https://etherscan.io/address/0x9bcc8e79e5d3ce1572187a1d393a6adcf81b94ac#code) of the unverified delegate; in the test, two accounts given its delegation each accept their own key's v 27 signature and refuse the other's.

## Reviewer notes

### Mechanism

own1 and other1 differ only in the signing key on account 1; own2 and other2 repeat it on account 2 with the keys swapped. Each result follows the account's own address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Accounts with real code were not tested.
- Ruled out: An own-key signature with v 28 is also refused (ownv28).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
