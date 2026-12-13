---
id: debridgegate-43de2d77-sender-gas-limits
format: 2
title: deBridge gate calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43de2d77bf8027e25dbd179b491e8d64f38398aa'
  project: debridge
  name: DeBridgeGate
  code: verified
  code_url: https://etherscan.io/address/0x797161bcc625155d2302251404ccb93c2632658e#code
  proxy_of: '0x797161bcc625155d2302251404ccb93c2632658e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe4427af3555cd9303d728c491364fadfdd7494fe'
value:
  usd: 136574
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 24,800 more gas and went 18,696 above
  its 243,511 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x9ce132fa918ef407db1953e3d9f19ba7fc45f6de0c848fc457cb4a8ce38ffcf2'
  to: '0x43de2d77bf8027e25dbd179b491e8d64f38398aa'
  ok: true
  says: a real transaction from 0xa5f47eb2ca7043e491bf63ef883ae7fe13b17f58 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x9ce132fa918ef407db1953e3d9f19ba7fc45f6de0c848fc457cb4a8ce38ffcf2'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x9ce132fa918ef407db1953e3d9f19ba7fc45f6de0c848fc457cb4a8ce38ffcf2'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x9ce132fa918ef407db1953e3d9f19ba7fc45f6de0c848fc457cb4a8ce38ffcf2'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x797161bcc625155d2302251404ccb93c2632658e'
  file: contracts/interfaces/IDeBridgeGate.sol
  line: 149
  has: 'https://docs.debridge.finance/the-core-protocol/transfers'
  says: the gate's own interface links deBridge's documentation
  for:
  - notes
  - project
- id: whose
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x43de2d77bf8027e25dbd179b491e8d64f38398aa'
  is: '85564902854'
  says: the gate holds this USDC at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-43de2d77, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: deBridge gate calls sent with tight gas limits fail under EIP-8151. A real transaction to deBridge
    gate succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender''s
    gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s limit is what fails, not the
    code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 24,800 more gas and went 18,696
    above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "58dbc4706d3ebfeaa14fb9448dd64fd3414962149c6000f09609ecfc0cd344c3"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: debridge: IDeBridgeGate.sol:149 reads \"https://docs.debridge.finance/the-core-protocol/transfers\"; 2 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "2152a772b1cda76b50b86e81ac4d264b89be157ae4ed83e2cce4f6e1c96e7fee"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the gate holds this USDC at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "cdc5b6a00771120a8e5b8cb294a1295bb206c8c3d09a82d368a7a25c15c32683"
related: []
---

## What happens

A real transaction to deBridge gate succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x9ce132fa918ef407db1953e3d9f19ba7fc45f6de0c848fc457cb4a8ce38ffcf2) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x9ce132fa from 0xa5f47eb2 (gas limit 243,511) used 237,407 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 262,207, 24,800 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Team: line 149 of IDeBridgeGate.sol in the verified source links "https://docs.debridge.finance/the-core-protocol/transfers".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
