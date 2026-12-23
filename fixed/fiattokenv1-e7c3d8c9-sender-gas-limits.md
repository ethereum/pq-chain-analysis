---
id: fiattokenv1-e7c3d8c9-sender-gas-limits
format: 2
title: JPYC signed transfers with tight gas limits can run out under EIP-8151
status: candidate
severity: LOW
justification: A real signed transfer left at most 905 gas; EIP-8151 adds 3,100. The sender sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7c3d8c9a439fede00d2600032d5db0be71c3c29'
  name: FiatTokenV1
  code: verified
  code_url: https://etherscan.io/address/0xafac17fc3936a29ca2d2787ced3c5d1c52007d2e#code
  proxy_of: '0xafac17fc3936a29ca2d2787ced3c5d1c52007d2e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8e4cddc4712646ea5222b4f2e959acecefe763c9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Senders of JPYC signed transfers should re-estimate their gas limits after EIP-8151 activates.
evidence_level: source
checks:
- id: tx
  tx: '0x13c1de6d8b0b25253230772f2faef4c313473b16e34f50b643e8803b699b4f54'
  to: '0xe7c3d8c9a439fede00d2600032d5db0be71c3c29'
  ok: true
  says: the cited transaction calls this proxy directly and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: plain
  source: '0xafac17fc3936a29ca2d2787ced3c5d1c52007d2e'
  file: contracts/util/ECRecover.sol
  line: 75
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is a plain ecrecover that forwards all gas, with no fixed amount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: from
  source: '0xafac17fc3936a29ca2d2787ced3c5d1c52007d2e'
  file: contracts/v1/EIP3009.sol
  line: 123
  has: EIP712.recover(_domainSeparatorV4(), v, r, s, data) == from,
  says: transferWithAuthorization compares the recovered address with from
  for:
  - evidence-2
  - what
- id: impl
  storage: '0xe7c3d8c9a439fede00d2600032d5db0be71c3c29'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000afac17fc3936a29ca2d2787ced3c5d1c52007d2e'
  says: the proxy runs FiatTokenV1 implementation 0xafac17fc
  for:
  - what
- id: signer
  code: '0xc7cc5554425abf4ee7600f7df5b5841e65e48f0a'
  is: empty
  at: 26424752
  says: the authorisation's signer had no code before the transaction, so EIP-8151 recovers it and charges the code
    check
  for:
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0x3ace50464926070b20de98410dc2f8ae836ef04b'
  is: empty
  says: the transaction's sender is a plain account that sets its own gas limit
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e7c3d8c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: This JPYC token runs FiatTokenV1 0xafac17fc, whose transferWithAuthorization recovers the signer
    with a plain ecrecover forwarding all gas. Real transaction 0x13c1de6d, sent directly by a codeless account,
    used 81,234 of its 82,139 limit, 905 spare, while EIP-8151 adds 3,100 to recover its untouched signer: the sender''s
    limit runs out and a higher limit fixes it, LOW under PQ-18 as before. The author left it a question for want
    of a replay; I wrote the card as the filed AUDIO card was, from the transaction, the signer''s empty code and
    the EIP''s cost, with the replay as an open question, so it stays a candidate. The refuter agreed and confirmed
    the empty access list. The row was added when this failure was removed from the other JPYC token 0x431d5dff.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: tx 0x13c1de6d used 81,234 of 82,139 gas (905 spare) and ECRecover.sol:75 recovers via plain all-gas ecrecover, so EIP-8151's +3,100 cold exceeds the margin"
  claims: "c1e98ba47a3ca0e5a296815adf370228645f693634bee421c52b5a0974a62714"
related: []
---

## What happens

This JPYC token checks signed transfers by recovering the signer with all remaining gas. A real signed transfer used 81,234 gas of its 82,139 limit. Under EIP-8151 recovering its untouched signer costs 3,100 more, so a limit set this tight before activation runs out.

## Evidence

- A [real transferWithAuthorization](https://etherscan.io/tx/0x13c1de6d8b0b25253230772f2faef4c313473b16e34f50b643e8803b699b4f54) succeeded with at most 905 gas to spare, below the 3,100 EIP-8151 adds for an untouched signer.
- [FiatTokenV1](https://etherscan.io/address/0xafac17fc3936a29ca2d2787ced3c5d1c52007d2e#code) recovers the signer with a plain ecrecover; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

The proxy runs FiatTokenV1 0xafac17fc. transferWithAuthorization (EIP3009.sol line 123) requires EIP712.recover(...) == from, and the recovery is a plain Solidity ecrecover (ECRecover.sol line 75) that forwards all remaining gas. Transaction 0x13c1de6d (block 26,424,753), sent by a codeless account straight to this proxy, had gas limit 82,139 and used 81,234, leaving at most 905. Its signer 0xc7cc5554 had no code and nothing in the transaction touches it before the recovery, so under EIP-8151 the recovery costs 3,100 more and the same transaction would run out of gas; a higher limit fixes it, since no contract on the path fixes a gas amount. This row was added when the same issue was removed from the other JPYC token 0x431d5dff, whose cited failure belonged here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code (PQ-14): the recovery is a plain ecrecover forwarding all gas, and the transaction calls this proxy directly.
- Ruled out: the family replay 0x6fbfa4f5: it passes under EIP-8151 alone and is not evidence of a failure.

### Questions

- No replay of 0x13c1de6d8b0b25253230772f2faef4c313473b16e34f50b643e8803b699b4f54 is in the study's record. If its today, eip8151 and eip8151_more_gas runs are added, they settle that it fails at its sender's limit and that more gas fixes it; until then this rests on at most 905 spare against 3,100 more.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
