---
id: withdrawalqueueerc721-889edc2e-sender-gas-limits
format: 2
title: Lido withdrawal queue calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x889edc2edab5f40e902b864ad4d7ade8e412f9b1'
  name: WithdrawalQueueERC721
  project: lido
  code: verified
  code_url: https://etherscan.io/address/0xe42c659dc09109566720ea8b2de186c2be7d94d9#code
  proxy_of: '0xe42c659dc09109566720ea8b2de186c2be7d94d9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
value:
  usd: 128395062
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 200 more gas yet failed at its
  267,905 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x64b70e9a0cb5332dd9a5409f06ee5b2886221c103573f43ab702bdf34c1f677c'
  to: '0x889edc2edab5f40e902b864ad4d7ade8e412f9b1'
  ok: true
  says: a real transaction from 0x23c6259769401b33a67213d1004551bfac3a9b3f to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x64b70e9a0cb5332dd9a5409f06ee5b2886221c103573f43ab702bdf34c1f677c'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x64b70e9a0cb5332dd9a5409f06ee5b2886221c103573f43ab702bdf34c1f677c'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x64b70e9a0cb5332dd9a5409f06ee5b2886221c103573f43ab702bdf34c1f677c'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0xe42c659dc09109566720ea8b2de186c2be7d94d9'
  file: 'contracts/0.8.9/WithdrawalQueueERC721.sol'
  line: 1
  has: 'SPDX-FileCopyrightText: 2023 Lido <info@lido.fi>'
  says: 'the contract''s file is copyright Lido'
  for:
  - notes
  - project
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x889edc2edab5f40e902b864ad4d7ade8e412f9b1'
  is: '21788557957350423322821'
  says: the withdrawal queue holds this ETH at the block, the stETH its requesters' withdrawals pay out
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-889edc2e, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Lido withdrawal queue calls sent with tight gas limits fail under EIP-8151. A real transaction
    to Lido withdrawal queue succeeded today; replayed under EIP-8151, where each signature recovery costs more,
    it reverts at its sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s
    limit is what fails, not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used only
    200 more gas yet failed at its LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team lido: WithdrawalQueueERC721.sol line 1 of the verified source reads \"SPDX-FileCopyrightText: 2023 Lido <info@lido.fi>\"; the card's other checks still hold on the node."
  claims: "2198d5e67b58a457447f3d260cef0c49432b3618354b48a442931817b6d1a588"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lido: WithdrawalQueueERC721.sol:1 reads \"SPDX-FileCopyrightText: 2023 Lido <info@lido.fi>\"; 2 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "4118594fb9284a64c64c4495377dfe13d9a42b51bdd6421d22ad8a20412aed84"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the withdrawal queue holds this ETH at the block, the stETH its requesters' withdrawals pay out, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "7cc02272fee9c5bc0d21fb0f978303748e5a36957fc98204f8f1e04b52a15d4f"
related: []
---

## What happens

A real transaction to Lido withdrawal queue succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x64b70e9a0cb5332dd9a5409f06ee5b2886221c103573f43ab702bdf34c1f677c) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x64b70e9a from 0x23c62597 (gas limit 267,905) used 259,408 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 259,608, 200 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Team: line 1 of contracts/0.8.9/WithdrawalQueueERC721.sol in the verified source reads "SPDX-FileCopyrightText: 2023 Lido <info@lido.fi>".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
