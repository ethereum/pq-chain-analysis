---
id: ethereumcontrollertoken-39b8b638-sender-gas-limits
format: 2
title: EthereumControllerToken calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  project: monerium
  name: EthereumControllerToken
  code: verified
  code_url: https://etherscan.io/address/0x6f916c6eaa99073dfafeb7f210235acb6028f437#code
  proxy_of: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used 3,100 more gas and went 2,285 above
  its 59,407 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0x39b2c0c32a1b8a013bcfdd244f73f8f9346597574c073e20f5eac7730d415ece'
  to: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  ok: true
  says: a real transaction from 0x882145b1f9764372125861727d7be616c84010ef to this address succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x39b2c0c32a1b8a013bcfdd244f73f8f9346597574c073e20f5eac7730d415ece'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0x39b2c0c32a1b8a013bcfdd244f73f8f9346597574c073e20f5eac7730d415ece'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x39b2c0c32a1b8a013bcfdd244f73f8f9346597574c073e20f5eac7730d415ece'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  line: 59
  has: 'require(validator.CONTRACT_ID() == keccak256("monerium.validator"), "Not Monerium Validator Contract");'
  says: the token requires a Monerium validator contract
  for:
  - notes
  - project
- id: whose
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39b8b6385416f4ca36a20319f70d28621895279d'
  is: '1000000'
  says: the contract holds this USDC at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39b8b638, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: EthereumControllerToken calls sent with tight gas limits fail under EIP-8151. A real transaction
    to EthereumControllerToken succeeded today; replayed under EIP-8151, where each signature recovery costs more,
    it reverts at its sender''s gas limit. The same transaction with 300,000 more gas succeeds, so the sender''s
    limit is what fails, not the code. ''Re-estimate gas limits for these calls under EIP-8151: this call used 3,100
    more gas and went 2,285 above LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "a89456dc2b38c824d0e595127dbd3f96842856a6a23b895af78dffea2a18ec75"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: monerium: Token.sol:59 reads \"require(validator.CONTRACT_ID() == keccak256(\"monerium.validator\"), \"Not Monerium V...\"; 2 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "952fc0095600ef4e11bdd626bd23be7f0d9cbea47599d056df8e92c12d9cd7ed"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this USDC at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "235f99a15bd4123fa057d367c087610fa1aff234084ce0409f130ddd5d071db1"
related: []
---

## What happens

A real transaction to EthereumControllerToken succeeded today; replayed under EIP-8151, where each signature recovery costs more, it reverts at its sender's gas limit. The same transaction with 300,000 more gas succeeds, so the sender's limit is what fails, not the code.

## Evidence

- [This transaction](https://etherscan.io/tx/0x39b2c0c32a1b8a013bcfdd244f73f8f9346597574c073e20f5eac7730d415ece) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.

## Reviewer notes

### Mechanism

Transaction 0x39b2c0c3 from 0x882145b1 (gas limit 59,407) used 58,592 gas. On the fork engine under EIP-8151 it reverts at that limit; with 300,000 more gas it succeeds using 61,692, 3,100 more than today. The signature recovery runs in its call path; no gas amount fixed in code stops it, since more gas alone fixes it.

### Checks

- Team: line 59 of Token.sol in the verified source reads "require(validator.CONTRACT_ID() == keccak256("monerium.validator"), "Not Monerium Validator Contract");".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the replay with 300,000 more gas succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
