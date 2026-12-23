---
id: pythreportbank-a7e5337f-sender-gas-limits
format: 2
title: Calls sent here with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e5337ffc8a2d08175ff3a5c99d6b043a944355'
  name: PythReportBank
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xa7e5337ffc8a2d08175ff3a5c99d6b043a944355#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42f2a41a0d0e65a440813190880c8a65124895fa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 3,100 more gas and went 2,252 above
  its 67,686 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x1c71e7e10be7e4b669b308a5a348693dd2625532ceae1b6700b522a5233a8076'
  to: '0xa7e5337ffc8a2d08175ff3a5c99d6b043a944355'
  ok: true
  says: a real transaction from 0x73241e98090042a718f7eb1af07fad27ff09a3f3 to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x1c71e7e10be7e4b669b308a5a348693dd2625532ceae1b6700b522a5233a8076'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x1c71e7e10be7e4b669b308a5a348693dd2625532ceae1b6700b522a5233a8076'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x1c71e7e10be7e4b669b308a5a348693dd2625532ceae1b6700b522a5233a8076'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0xa7e5337ffc8a2d08175ff3a5c99d6b043a944355'
  file: 'contracts/PythReportBank.vy'
  line: 30
  has: '@author curve.fi'
  says: 'the contract''s author line names curve.fi'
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
- who: r-a7e5337f, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: PythReportBank (verified): a real transaction sent here fails under EIP-8151 at its sender''s
    gas limit and passes with more gas: LOW PQ-18. The reader refreshed the dossier''s name and verification (the
    tool now finds verified source) and resubmitted the author''s unchanged draft so the header shows them; the
    refuter had agreed with the card.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team curve: PythReportBank.vy line 30 of the verified source reads \"@author curve.fi\"; the card's other checks still hold on the node."
  claims: "1918dd41a34d00bd3597bfa93f5df45b72d7e0ab2fe1dec97e5e864211f08890"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: curve: PythReportBank.vy:30 reads \"@author curve.fi\"; 2 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "9009a7b6fe47a609aa8545e03010ca674b126a2af2da844ea9894917fb5d312a"
related: []
---

## What happens

A real transaction to this contract succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x1c71e7e10be7e4b669b308a5a348693dd2625532ceae1b6700b522a5233a8076) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x1c71e7e1 from 0x73241e98 (gas limit 67,686) used 66,838 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 69,938, 3,100 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Team: line 30 of contracts/PythReportBank.vy in the verified source reads "@author curve.fi".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
