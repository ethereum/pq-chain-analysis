---
id: contract-41ecd970-7702-own-key-only
format: 2
title: Account logic accepts a signed request only from the account's own key
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; the holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41ecd970e5a3db68f5072b6db686b71888316ef4'
  code: bytecode
  code_url: https://etherscan.io/address/0x41ecd970e5a3db68f5072b6db686b71888316ef4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcd7752df5c71385661ea1d38003632ab7b5a999'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation to this logic; do not give the account this logic as real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x41ecd970e5a3db68f5072b6db686b71888316ef4'
  is: contract
  bytes: 2932
  says: the address holds 2,932 bytes of runtime code
  for:
  - notes
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0xa0c4bf5e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef010041ecd970e5a3db68f5072b6db686b71888316ef4'
  is: 0x
  says: on an account given the delegation, a request signed by the account's own key is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0xa0c4bf5e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416ebcaedb1471564920a1c2259ada05fbb17218dc315b65cc67a535cc602c7d6c2fb53e1422d0371f87e36106b78b71a1d6f80064cd0f27d138381636cbce97df1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef010041ecd970e5a3db68f5072b6db686b71888316ef4'
  reverts_with: invalid signer
  says: the same request signed by another key reverts on that account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  call: '0x41ecd970e5a3db68f5072b6db686b71888316ef4'
  data: '0xa0c4bf5e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: invalid signer
  says: the request signed by that first key reverts when sent to this address itself
  for:
  - justification
  - what
- id: noerc1271
  selector: '0x41ecd970e5a3db68f5072b6db686b71888316ef4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x41ecd970, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Breaks only if an account takes this logic as real code; the holder can
    keep the delegation. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Differential calls own/other on a delegated account (only the signer changes) and self on the address itself match the sentences; noerc1271 shows no isValidSignature selector."
  claims: "5d05a2b3af25331803875acb3088348df20c7f30c4cd3c6a61b29f58dbbb1a01"
related: []
---

## What happens

This code accepts a signed request only when the signature recovers to the address the code runs at. An account given it as an EIP-7702 delegation accepts its own key's signature and refuses another key's.

## Evidence

- [Unverified code](https://etherscan.io/address/0x41ecd970e5a3db68f5072b6db686b71888316ef4#code): the same signed call passes for the account's own key and reverts for another key.

## Reviewer notes

### Mechanism

Checks own and other call the same signed function on an account given the delegation; only who signed changes. Check self calls it on this address, where the recovered address is not the running one. Check noerc1271 shows no ERC-1271 entry.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: noerc1271: no isValidSignature(bytes32,bytes) selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
