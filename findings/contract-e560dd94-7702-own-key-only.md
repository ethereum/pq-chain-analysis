---
id: contract-e560dd94-7702-own-key-only
format: 2
title: Account logic checks a signed call against the account's own key
status: candidate
severity: INFORMATIONAL
justification: With the delegation, a call signed by the account's own key is accepted and one signed by another
  key is refused.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe560dd94fb2d4341656b4ba8a74aa4b622a6de47'
  code: bytecode
  code_url: https://etherscan.io/address/0xe560dd94fb2d4341656b4ba8a74aa4b622a6de47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the account on its EIP-7702 delegation to this logic instead of moving it to real code.
evidence_level: bytecode
checks:
- id: own
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x1d189b5700000000000000000000000000000000000000000000000000000000000d0d0100000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000c0de100000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000414bccbae6b4fb5d4f5e642df5605d7b31b8cb595e3b525fbc7553ca298d88a1e77a24cf5e33e21f39c6e30b7646b9d07885c8daeef28bb70c71771b97e788707d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000c0de1'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100e560dd94fb2d4341656b4ba8a74aa4b622a6de47'
    '0x00000000000000000000000000000000000d0d01':
      code: '0x00'
  says: with the delegation given to a throwaway account, a signed call made by that account's own key is accepted
  is: 0x
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x1d189b5700000000000000000000000000000000000000000000000000000000000d0d0100000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000c0de10000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041a237f49bd1f53dc5eaa7e8cebe605b1b0cd8c4b59ccd95334ddf562ab00f4b0d63d62e1cb9199bb69e14c9e9e5835672b975adad75ba75d1272b13d530b67dee1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000c0de1'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100e560dd94fb2d4341656b4ba8a74aa4b622a6de47'
    '0x00000000000000000000000000000000000d0d01':
      code: '0x00'
  says: the same call signed by one other key reverts with the logic's own error
  reverts_with: '0x8baa579f'
  for:
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe560dd94fb2d4341656b4ba8a74aa4b622a6de47'
  is: '0'
  says: the address's ETH balance reads 0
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
- who: r-0xe560dd94, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: With the delegation, a call signed by the account''s own key is accepted
    and one signed by another key is refused. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Differential own/other differs only in the signature bytes: own key accepted, one other key reverts; unverified bytecode candidate states no names or source claims."
  claims: "6aba6b991b9c689178a79e0db9b375e229c378d3646cf5603891102c56ba498b"
related: []
---

## What happens

Unverified account logic. An account given an EIP-7702 delegation to it accepts a signed call made by the account's own key. The same call signed by one other key reverts.

## Evidence

- [Code](https://etherscan.io/address/0xe560dd94fb2d4341656b4ba8a74aa4b622a6de47#code) has no verified source; the checks give a throwaway account this delegation and call the signed entry.

## Reviewer notes

### Mechanism

Check own: an account given the delegation accepts the signed call with a signature of its own key. Check other: the same call with a signature of one other key reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check bal: the address's own ETH balance reads 0; no source, owner or proxy was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
