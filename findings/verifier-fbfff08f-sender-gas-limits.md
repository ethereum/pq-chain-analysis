---
id: verifier-fbfff08f-sender-gas-limits
format: 2
title: Report verifications sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The sender sets each transaction's gas limit; one real report with 2,205 gas to spare fails under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  name: Verifier
  code: verified
  code_url: https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c4785fdb3252a6fa2a05873c80af23ee0996aac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24342
impact: liveness
action: Re-estimate the gas limit of transactions that verify reports here after EIP-8151 activates, or pad tight
  limits.
evidence_level: executed
checks:
- id: rec-src
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 231
  has: signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each oracle signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  lines:
  - 232
  - 233
  has: if (o.role != Role.Signer) revert BadVerification();
  says: the recovered address must be a signer of the report's config
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  has: 604051602081039080840390855afa
  says: the recovery is a STATICCALL given GAS, not a constant
  for:
  - action
  - justification
  - what
- id: tx-7969
  tx: '0x7969d8ddfa255d2298dbfb2217aa5693b69548ea8ffcc1478c0e7e13b2713484'
  to: '0xdf4ab20fa7752be52e41e42f1fd667f37964d6a3'
  ok: true
  says: the report update, limit 133,017, gasUsed 130,812, succeeded on chain
  for:
  - evidence-2
  - what
- id: log-7969
  logs: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  topic: '0x58ca9502e98a536e06e72d680fcc251e5d10b72291a281665a2c2dc0ac30fcc5'
  from: 26408014
  to: 26408014
  count: 1
  has: df4ab20fa7752be52e41e42f1fd667f37964d6a3
  says: 'this Verifier emitted ReportVerified in that block, for the caller 0xdf4a: the transaction verified a report
    here'
  for:
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xf0a5baebf749562fae5f3d9d2928357ae6cd73cd'
  is: empty
  says: 'the sender has no code: it sets its own gas limits'
  for:
  - action
  - justification
- id: sender-nonce
  nonce: '0xf0a5baebf749562fae5f3d9d2928357ae6cd73cd'
  is: 31859
  says: the sender has sent 31,859 transactions by the block
  for:
  - notes
- id: r-today-7969
  replay: '0x7969d8ddfa255d2298dbfb2217aa5693b69548ea8ffcc1478c0e7e13b2713484'
  run: today
  ok: true
  says: replayed as sent it succeeds, 130,812 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151-7969
  replay: '0x7969d8ddfa255d2298dbfb2217aa5693b69548ea8ffcc1478c0e7e13b2713484'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it reverts with the limit its sender set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151-67cc
  replay: '0x67cc9a8ee12f20276752f6c36d631887ec3355045770140bed39de63e7e32ba8'
  run: eip8151
  ok: true
  says: another real verification passes under EIP-8151
  for:
  - notes
- id: r-8151-1496
  replay: '0x149610e252ca89be3da378a0f4b884069d399ddee8b70132616e059b81161d17'
  run: eip8151
  ok: true
  says: a third real verification passes under EIP-8151
  for:
  - notes
- id: r-code-67cc
  replay: '0x67cc9a8ee12f20276752f6c36d631887ec3355045770140bed39de63e7e32ba8'
  run: eip8151_signer_code
  ok: false
  says: with an oracle signer given real code the verification reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbfff08fg2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Read the card and the refuter''s attempts. This Verifier recovers each oracle signature with ecrecover
    and all remaining gas; real report 0x7969d8dd, sent by a codeless account through 0xdf4a and the VerifierProxy
    (both pass on all gas), used 130,812 of its 133,017 limit and reverts under EIP-8151 with nobody migrating,
    so the sender''s own gas limit decides it: LOW under PQ-18, as the old rating. The first author proposed removal;
    a refuter showed this failure, so I sent the row back with feedback and a fresh author wrote this card. It stays
    a candidate: no higher-gas replay of 0x7969 is on record. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: ecrecover per oracle with no fixed gas (Verifier.sol:231, GAS-forwarded STATICCALL) and recorded replays: tx 0x7969d8dd passes as sent, reverts under EIP-8151 at the sender's 133,017 limit"
  claims: "b2dc74a5e5f0061f62d4e0184dc0b791701711befcc3a5feb935ee8e5e27c1ff"
related: []
---

## What happens

This Verifier accepts a price report only when enough oracle signers sign it, each recovered with ecrecover; the code fixes no gas amount for the recovery. A real report sent with a tight gas limit succeeds today and fails under EIP-8151.

## Evidence

- [verify](https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code) recovers each oracle signature with ecrecover and reverts unless the signer is in the stored set.
- [A report update](https://etherscan.io/tx/0x7969d8ddfa255d2298dbfb2217aa5693b69548ea8ffcc1478c0e7e13b2713484) verified here used 130,812 of its 133,017 limit; replayed under EIP-8151 it reverts.

## Reviewer notes

### Mechanism

verify (Verifier.sol, lines 158-187) is callable only by the VerifierProxy 0x5a16...c85f (line 162, immutable in the code). It decodes the report, checks the config is active and the signature count is f+1 (lines 194-205), then _verifySignatures (215-240) recovers each signature with ecrecover (line 231), looks the address up in the config's oracle map and reverts unless it is a Signer (232-233). Each recovery is a STATICCALL to address 1 given GAS: no fixed amount. Tx 0x7969d8dd (block 26,408,014) was sent by EOA 0xf0a5baebf749562fae5f3d9d2928357ae6cd73cd (no code, nonce 31,859 at the block) to 0xdf4ab20f...d6a3 (an EIP-1967 proxy to 0xbc6023cb...d937), which reached this Verifier through the VerifierProxy: this address emitted ReportVerified in that block, naming 0xdf4a as the sender. Limit 133,017, gasUsed 130,812 (2,205 spare). The replay as sent succeeds (130,812); under EIP-8151 alone it reverts (131,540 used).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in this code: the recovery is a STATICCALL given GAS (bytes 604051602081039080840390855afa).
- Ruled out: a claim about every report: two other real verifications of this address (0x67cc9a8e, 0x149610e2) pass under EIP-8151; only the tight one fails.
- Ruled out: a bundled signature of another kind in 0x7969d8dd: the recoveries the study saw on this address recover oracle signers, never the sender (scan: recovered_is_sender 0).
- Ruled out: a separate migration notice: with an oracle signer given real code, replay 0x67cc9a8e reverts (eip8151_signer_code). That is another root issue (a key-rotation notice), not folded here.
- Ruled out: the caller 0xdf4a...d6a3 as the card's home: the recoveries that cost more run here, and the failing replay is listed under this code.

### Questions

- Replay 0x7969d8ddfa255d2298dbfb2217aa5693b69548ea8ffcc1478c0e7e13b2713484 with run eip8151_more_gas: the dossier has only today and eip8151, so that more gas makes it pass, and how much more it needs, is not measured; it rests on the code forwarding all gas to the recovery.
- Which team holds the sender key 0xf0a5baebf749562fae5f3d9d2928357ae6cd73cd that sets these limits, and which project runs this Verifier: no verified line or on-chain read here names either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
