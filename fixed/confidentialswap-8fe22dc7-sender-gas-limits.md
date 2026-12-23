---
id: confidentialswap-8fe22dc7-sender-gas-limits
format: 2
title: ConfidentialSwap calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fe22dc7e624c02b1805d41e09741490e1018c01'
  project: zama
  name: ConfidentialSwap
  code: verified
  code_url: https://etherscan.io/address/0xf675538991bc8dacd4cea94eff33e38a164ddf10#code
  proxy_of: '0xf675538991bc8dacd4cea94eff33e38a164ddf10'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 9,300 more gas yet failed at
  its 1,938,533 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x5eadea38332e270281926e2cc598721594e79c5dce5601a31f0e94d5b545b9f7'
  to: '0x8fe22dc7e624c02b1805d41e09741490e1018c01'
  ok: true
  says: a real transaction from 0x2d089e4111e7c05676d01227c3db377fa05aa107 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x5eadea38332e270281926e2cc598721594e79c5dce5601a31f0e94d5b545b9f7'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x5eadea38332e270281926e2cc598721594e79c5dce5601a31f0e94d5b545b9f7'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x5eadea38332e270281926e2cc598721594e79c5dce5601a31f0e94d5b545b9f7'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0xf675538991bc8dacd4cea94eff33e38a164ddf10'
  file: contracts/ConfidentialSwap.sol
  line: 23
  has: '@custom:security-contact security@zama.ai'
  says: the contract's security contact is at Zama
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fe22dc7, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: ConfidentialSwap calls sent with tight gas limits fail under EIP-8151. A real transaction to
    ConfidentialSwap succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts
    at its sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what
    fails, not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 9,300 more
    gas yet failed at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "d3e9d57b172cbf1141ab7e83223ea43d2615535dbde7bbd45ac95da52f5ab1ad"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zama: ConfidentialSwap.sol:23 reads \"@custom:security-contact security@zama.ai\"; 2 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "d352e271625ee20663346c248351231ac0232fb8020206b73f2e615ea2ca1eb7"
related: []
---

## What happens

A real transaction to ConfidentialSwap succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x5eadea38332e270281926e2cc598721594e79c5dce5601a31f0e94d5b545b9f7) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x5eadea38 from 0x2d089e41 (gas limit 1,938,533) used 1,877,907 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 1,887,207, 9,300 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Team: line 23 of ConfidentialSwap.sol in the verified source reads "@custom:security-contact security@zama.ai".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
