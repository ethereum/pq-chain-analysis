---
id: contract-cb39d988-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against an account stored per entry
status: candidate
severity: INFORMATIONAL
justification: The signed call needs the stored account to recover; the direct call from that account passes the
  same comparison.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb39d9884e23f89137a867345af63c45724d02f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28193f959ade8d9f183d3c4b88178bdbe00c8f69'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use the direct call from the stored account before moving that account to real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  has: 633b832ff4
  says: the runtime code dispatches the selector 0x3b832ff4
  for:
  - evidence-1
  - what
- id: entry-direct
  bytecode: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  has: 63c4d252f5
  says: the runtime code dispatches the selector 0xc4d252f5
  for:
  - what
- id: recover
  bytecode: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  has: 60015afa
  says: the runtime code holds a static call pattern to address 1 (a recovery call pattern)
  for:
  - evidence-1
  - what
- id: no-entry
  call: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  data: '0x3b832ff40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xb838de96'
  says: with no stored entry for the hash, the 0x3b832ff4 call reverts with 0xb838de96
  for:
  - notes
- id: unset
  call: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  data: '0x3b832ff40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e8b2eb6f51f9b844409937a38979d335cca394396b0758bf1dfebb43ead260642f59b9e40dd523e91b1fe541fa0b0734508516a3c5e30b29d515cec2fc6babeb1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xcb39d9884e23f89137a867345af63c45724d02f9':
      stateDiff:
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd810183': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x1435e357'
  says: 'entry marked, its first slot unset: a throwaway key signature reverts with 0x1435e357'
  for:
  - what
- id: own
  call: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  data: '0x3b832ff40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e8b2eb6f51f9b844409937a38979d335cca394396b0758bf1dfebb43ead260642f59b9e40dd523e91b1fe541fa0b0734508516a3c5e30b29d515cec2fc6babeb1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xcb39d9884e23f89137a867345af63c45724d02f9':
      stateDiff:
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd810183': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x000000000000000000000000c7751041f9126dcf7662765f250c6679e04cdf7f'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000012'
  says: 'first slot holds the key address: the same call passes 0x1435e357, reverts later with a division panic'
  for:
  - justification
  - what
- id: other
  call: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  data: '0x3b832ff40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e2193f05e9ad9696bc01f3f4a4c7d534274f955ec0e395d5bf9e9b5d5e582a1e675fae96380c23a588f065a065394c7afeb920adaa73705fe6bd16a8092ee2081b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xcb39d9884e23f89137a867345af63c45724d02f9':
      stateDiff:
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd810183': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x000000000000000000000000c7751041f9126dcf7662765f250c6679e04cdf7f'
  reverts_with: '0x1435e357'
  says: 'same override, another key signs: reverts with 0x1435e357'
  for:
  - justification
  - what
- id: direct-own
  call: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  data: '0xc4d252f50000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc7751041f9126dcf7662765f250c6679e04cdf7f'
  override:
    '0xcb39d9884e23f89137a867345af63c45724d02f9':
      stateDiff:
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd810183': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x000000000000000000000000c7751041f9126dcf7662765f250c6679e04cdf7f'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000012'
  says: '0xc4d252f5 from the stored address, same override: reverts later with the division panic'
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0xcb39d9884e23f89137a867345af63c45724d02f9'
  data: '0xc4d252f50000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xcb39d9884e23f89137a867345af63c45724d02f9':
      stateDiff:
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd810183': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0x1471eb6eb2c5e789fc3de43f8ce62938c7d1836ec861730447e2ada8fd81017b': '0x000000000000000000000000c7751041f9126dcf7662765f250c6679e04cdf7f'
  reverts_with: '0x1435e357'
  says: the same call from another address reverts with 0x1435e357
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
reviews:
- who: r-0xcb39d988, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed call needs the stored account to recover; the direct call from
    that account passes the same comparison. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The own/other and direct-own/direct-other pairs differ in one variable and show 0x1435e357 only for the wrong key or caller; recover and selector bytecode checks back Evidence."
  claims: "d65d5416e771480d71e6df8175dd02e24fa0a856efd882caf4a5801e1d5cd653"
related: []
---

## What happens

A call with selector 0x3b832ff4 takes a signature and passes when it recovers the account stored in an entry; another key's signature reverts. A call with selector 0xc4d252f5 from that stored account passes the same comparison.

## Evidence

- [Contract code](https://etherscan.io/address/0xcb39d9884e23f89137a867345af63c45724d02f9#code) holds a recovery call pattern and the selector 0x3b832ff4.

## Reviewer notes

### Mechanism

entry -> recover; the differential changes one variable, the signature: unset (first slot of the entry unset) and other revert 0x1435e357, own returns past that check and reverts later with a division panic. direct-own and direct-other show the same comparison for the selector in entry-direct.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 branch is claimed: not read.

### Questions

- Who sets the stored account of an entry, and who can replace it, is not read.
- Whether any real entry exists at the block, and so whether the signed path is live, is not read.
- Why the own-key call reverts later with a division panic is not read; the entry was seeded in two slots.
- Whether any other function reaches a signature recovery is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
