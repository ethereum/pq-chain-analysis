---
id: contract-dee98db9-7702-own-key-only
format: 2
title: Account logic that accepts its own key may stop at real code
status: candidate
severity: INFORMATIONAL
justification: Breaks if an account running it takes it as real code; its holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdee98db9076d775b3fa2235df1e392cf36b60821'
  code: bytecode
  code_url: https://etherscan.io/address/0xdee98db9076d775b3fa2235df1e392cf36b60821#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before taking real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xdee98db9076d775b3fa2235df1e392cf36b60821'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdee98db9076d775b3fa2235df1e392cf36b60821'
  is: '0'
  says: the address ETH balance reads 0
  for:
  - notes
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x2f37da7400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a79c743d73048af81b42e153dddb19198083c6b4f5999d4d85adaed37f1ae4a02dc630605e556b81ded2e39523248f1ef7cdb0cdf15ae1be0d01020ab258ea661c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100dee98db9076d775b3fa2235df1e392cf36b60821'
  is: 0x
  says: an account given the delegation to this code accepts a call signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x2f37da7400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fa7acac87181df16ffd1364bf37fb627d082375084e35210db02ba400ab4830009ab9d7ca7f6e115ef350bddcd439d56995fb713659fd74289132d0c49363ed01b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100dee98db9076d775b3fa2235df1e392cf36b60821'
  reverts_with: 'SafeSweep: unauthorized signer'
  says: the same call signed by another key reverts with unauthorized signer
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
- who: r-0xdee98db9, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: own call (delegated throwaway account) returns ok and other-key call reverts SafeSweep: unauthorized signer; EIP-8151 ref backs real-code vs delegation"
  claims: "9306b883600e07572ddcf694aeb96866df4fbb50d79bbeed32595c372eea9489"
related: []
---

## What happens

An account given an EIP-7702 delegation to this code accepts a call signed by its own key and reverts for one signed by another key. Real code at that account would make its own signature stop recovering; a delegation keeps working.

## Evidence

- [Code](https://etherscan.io/address/0xdee98db9076d775b3fa2235df1e392cf36b60821#code) of the logic; a throwaway account given the delegation accepts its own key and refuses another.

## Reviewer notes

### Mechanism

own and other differ only in the signing key.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
